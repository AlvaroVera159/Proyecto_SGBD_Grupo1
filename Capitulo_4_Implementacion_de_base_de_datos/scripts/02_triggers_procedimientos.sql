-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- MOTOR:    Microsoft SQL Server (T-SQL)
-- ARCHIVO:  02_triggers_procedimientos.sql
-- DESCRIPCIÓN: Lógica automática de la base de datos:
--   A. Funciones de apoyo
--   B. Triggers de control (validan reglas de negocio que un CHECK no puede
--      validar porque involucran otras tablas) y de procesamiento automático
--   C. Trigger histórico (Historial_Animal)
--   D. Procedimientos almacenados de alertas programadas y reporte diario
-- PRERREQUISITO: 01_creacion_esquema_agritech.sql
-- CÓDIGOS DE ERROR: 50001-50099 (triggers), 50100-50199 (procedimientos)
-- =============================================================================

USE AgriTechDB;
GO

-- =============================================================================
-- A. FUNCIONES DE APOYO
-- =============================================================================

-- Stock actual de un insumo: ENTRADAS menos SALIDAS y MERMAS del Kardex
CREATE FUNCTION dbo.fn_Stock_Insumo (@id_insumo INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN (
        SELECT ISNULL(SUM(CASE WHEN tipo_movimiento = 'ENTRADA' THEN cantidad ELSE -cantidad END), 0)
        FROM dbo.Kardex_Inventario
        WHERE id_insumo = @id_insumo
    );
END;
GO

-- Cantidad ya utilizada de una salida de almacén (aplicaciones + consumos de alimento).
-- Los consumos registrados en gramos se convierten a kilogramos.
CREATE FUNCTION dbo.fn_Cantidad_Usada_Kardex (@id_kardex INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN
        ISNULL((SELECT SUM(dosis_aplicada)
                FROM dbo.Aplicacion_Insumo
                WHERE id_kardex = @id_kardex), 0)
      + ISNULL((SELECT SUM(CASE WHEN unidad_medida = 'g' THEN cantidad_asignada / 1000 ELSE cantidad_asignada END)
                FROM dbo.Consumo_Alimentacion
                WHERE id_kardex = @id_kardex), 0);
END;
GO

-- Ocupación de un corral: animales individuales vivos + animales en lotes activos
CREATE FUNCTION dbo.fn_Ocupacion_Corral (@id_corral INT)
RETURNS INT
AS
BEGIN
    RETURN
        ISNULL((SELECT COUNT(*)
                FROM dbo.Animal
                WHERE id_corral = @id_corral AND estado_vital = 'Vivo'), 0)
      + ISNULL((SELECT SUM(cantidad_actual)
                FROM dbo.Lote_Animal
                WHERE id_corral = @id_corral AND estado = 'Activo'), 0);
END;
GO

-- =============================================================================
-- B. TRIGGERS DE CONTROL Y PROCESAMIENTO AUTOMÁTICO
-- =============================================================================

-- -----------------------------------------------------------------------------
-- MÓDULO LABORAL
-- -----------------------------------------------------------------------------

-- Control: el trabajador y el tipo de labor deben ser de la misma empresa,
-- y no se registran labores anteriores a la fecha de ingreso del trabajador.
CREATE TRIGGER dbo.trg_RegistroLabor_Validar
ON dbo.Registro_Labor
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Trabajador t ON t.id_trabajador = i.id_trabajador
        JOIN dbo.Tipo_Labor tl ON tl.id_tipo_labor = i.id_tipo_labor
        WHERE t.id_empresa <> tl.id_empresa
    )
        THROW 50001, 'Registro de labor: el trabajador y el tipo de labor deben pertenecer a la misma empresa.', 1;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Trabajador t ON t.id_trabajador = i.id_trabajador
        WHERE i.fecha_labor < t.fecha_ingreso
    )
        THROW 50002, 'Registro de labor: la fecha de la labor no puede ser anterior al ingreso del trabajador.', 1;
END;
GO

-- -----------------------------------------------------------------------------
-- MÓDULO AGRÍCOLA
-- -----------------------------------------------------------------------------

-- Control: la suma de áreas de los ciclos en curso no puede superar el tamaño
-- de la parcela. Procesamiento: actualiza el estado de la parcela.
CREATE TRIGGER dbo.trg_CicloSiembra_Validar
ON dbo.Ciclo_Siembra
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Parcela p ON p.id_parcela = i.id_parcela
        WHERE i.area_sembrada > p.tamano_hectareas
    )
        THROW 50010, 'Ciclo de siembra: el área sembrada no puede superar el tamaño de la parcela.', 1;

    IF EXISTS (
        SELECT 1
        FROM dbo.Parcela p
        WHERE p.id_parcela IN (SELECT id_parcela FROM inserted)
          AND (SELECT SUM(cs.area_sembrada)
               FROM dbo.Ciclo_Siembra cs
               WHERE cs.id_parcela = p.id_parcela AND cs.estado = 'En curso') > p.tamano_hectareas
    )
        THROW 50011, 'Ciclo de siembra: la suma de áreas de los ciclos en curso supera el tamaño de la parcela.', 1;

    -- La parcela queda "En uso" si tiene algún ciclo en curso; si no, "Disponible"
    UPDATE p
    SET estado = CASE
                    WHEN EXISTS (SELECT 1 FROM dbo.Ciclo_Siembra cs
                                 WHERE cs.id_parcela = p.id_parcela AND cs.estado = 'En curso')
                        THEN 'En uso'
                    ELSE 'Disponible'
                 END
    FROM dbo.Parcela p
    WHERE p.estado <> 'Inactiva'
      AND p.id_parcela IN (SELECT id_parcela FROM inserted UNION SELECT id_parcela FROM deleted);
END;
GO

-- -----------------------------------------------------------------------------
-- MÓDULO GANADERO
-- -----------------------------------------------------------------------------

-- Control: reglas genealógicas (padre macho, madre hembra, misma especie,
-- nacidos antes que la cría). Procesamiento: alerta si el corral supera su capacidad.
CREATE TRIGGER dbo.trg_Animal_Validar
ON dbo.Animal
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(id_padre) OR UPDATE(id_madre) OR UPDATE(id_raza) OR UPDATE(fecha_nacimiento)
    BEGIN
        IF EXISTS (
            SELECT 1 FROM inserted i
            JOIN dbo.Animal p ON p.id_animal = i.id_padre
            WHERE p.sexo <> 'M'
        )
            THROW 50020, 'Animal: el padre registrado debe ser macho.', 1;

        IF EXISTS (
            SELECT 1 FROM inserted i
            JOIN dbo.Animal m ON m.id_animal = i.id_madre
            WHERE m.sexo <> 'F'
        )
            THROW 50021, 'Animal: la madre registrada debe ser hembra.', 1;

        IF EXISTS (
            SELECT 1
            FROM inserted i
            JOIN dbo.Raza ri ON ri.id_raza = i.id_raza
            JOIN dbo.Animal pr ON pr.id_animal IN (i.id_padre, i.id_madre)
            JOIN dbo.Raza rp ON rp.id_raza = pr.id_raza
            WHERE rp.id_especie_animal <> ri.id_especie_animal
        )
            THROW 50022, 'Animal: el padre y la madre deben ser de la misma especie que la cría.', 1;

        IF EXISTS (
            SELECT 1 FROM inserted i
            JOIN dbo.Animal pr ON pr.id_animal IN (i.id_padre, i.id_madre)
            WHERE pr.fecha_nacimiento >= i.fecha_nacimiento
        )
            THROW 50023, 'Animal: el padre y la madre deben haber nacido antes que la cría.', 1;

        IF EXISTS (
            SELECT 1
            FROM inserted i
            JOIN dbo.Raza ri ON ri.id_raza = i.id_raza
            JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_origen
            JOIN dbo.Raza rl ON rl.id_raza = l.id_raza
            WHERE rl.id_especie_animal <> ri.id_especie_animal
        )
            THROW 50024, 'Animal: el lote de origen debe ser de la misma especie que el animal.', 1;
    END;

    IF UPDATE(id_corral) OR UPDATE(estado_vital)
    BEGIN
        INSERT INTO dbo.Alerta (id_empresa, tipo_alerta, nivel, mensaje, tabla_origen, id_origen)
        SELECT c.id_empresa, 'Capacidad', 'Advertencia',
               CONCAT('El corral "', c.nombre_corral, '" supera su capacidad: ',
                      o.ocupacion, ' animales para un máximo de ', c.capacidad_maxima, '.'),
               'Corral', c.id_corral
        FROM (SELECT DISTINCT id_corral FROM inserted) x
        JOIN dbo.Corral c ON c.id_corral = x.id_corral
        CROSS APPLY (SELECT dbo.fn_Ocupacion_Corral(c.id_corral) AS ocupacion) o
        WHERE o.ocupacion > c.capacidad_maxima
          AND NOT EXISTS (SELECT 1 FROM dbo.Alerta a
                          WHERE a.tabla_origen = 'Corral' AND a.id_origen = c.id_corral
                            AND a.tipo_alerta = 'Capacidad' AND a.atendida = 0);
    END;
END;
GO

-- Control: al crear un lote, cantidad_actual = cantidad_inicial; después,
-- cantidad_actual solo cambia mediante Movimiento_Lote (desnormalización
-- controlada). Procesamiento: alerta de capacidad del corral.
CREATE TRIGGER dbo.trg_LoteAnimal_Validar
ON dbo.Lote_Animal
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM deleted)
    BEGIN
        IF EXISTS (SELECT 1 FROM inserted WHERE cantidad_actual <> cantidad_inicial)
            THROW 50030, 'Lote: al crear un lote, la cantidad actual debe ser igual a la cantidad inicial.', 1;
    END
    ELSE IF UPDATE(cantidad_actual) AND TRIGGER_NESTLEVEL() = 1
        THROW 50031, 'Lote: la cantidad actual solo se modifica registrando un movimiento en Movimiento_Lote.', 1;

    IF UPDATE(id_corral)
    BEGIN
        INSERT INTO dbo.Alerta (id_empresa, tipo_alerta, nivel, mensaje, tabla_origen, id_origen)
        SELECT c.id_empresa, 'Capacidad', 'Advertencia',
               CONCAT('El corral "', c.nombre_corral, '" supera su capacidad: ',
                      o.ocupacion, ' animales para un máximo de ', c.capacidad_maxima, '.'),
               'Corral', c.id_corral
        FROM (SELECT DISTINCT id_corral FROM inserted) x
        JOIN dbo.Corral c ON c.id_corral = x.id_corral
        CROSS APPLY (SELECT dbo.fn_Ocupacion_Corral(c.id_corral) AS ocupacion) o
        WHERE o.ocupacion > c.capacidad_maxima
          AND NOT EXISTS (SELECT 1 FROM dbo.Alerta a
                          WHERE a.tabla_origen = 'Corral' AND a.id_origen = c.id_corral
                            AND a.tipo_alerta = 'Capacidad' AND a.atendida = 0);
    END;
END;
GO

-- Procesamiento: aplica cada movimiento al lote (resta animales, cambia de
-- corral en un traslado y cierra el lote cuando llega a cero).
CREATE TRIGGER dbo.trg_MovimientoLote_Aplicar
ON dbo.Movimiento_Lote
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        WHERE l.estado <> 'Activo'
    )
        THROW 50040, 'Movimiento de lote: no se registran movimientos en un lote cerrado.', 1;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        WHERE i.fecha_movimiento < l.fecha_creacion
    )
        THROW 50041, 'Movimiento de lote: la fecha del movimiento no puede ser anterior a la creación del lote.', 1;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        JOIN dbo.Trabajador t ON t.id_trabajador = i.id_trabajador
        WHERE t.id_empresa <> l.id_empresa
    )
        THROW 50042, 'Movimiento de lote: el trabajador debe pertenecer a la misma empresa que el lote.', 1;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        JOIN dbo.Corral c ON c.id_corral = i.id_corral_destino
        WHERE c.id_empresa <> l.id_empresa
    )
        THROW 50043, 'Movimiento de lote: el corral de destino debe pertenecer a la misma empresa que el lote.', 1;

    -- Salidas (muerte, venta, saca a reproductor, descarte)
    DECLARE @salidas TABLE (id_lote_animal INT PRIMARY KEY, total INT, ultima_fecha DATE);

    INSERT INTO @salidas (id_lote_animal, total, ultima_fecha)
    SELECT id_lote_animal, SUM(cantidad), MAX(fecha_movimiento)
    FROM inserted
    WHERE tipo_movimiento <> 'Traslado'
    GROUP BY id_lote_animal;

    IF EXISTS (
        SELECT 1 FROM @salidas s
        JOIN dbo.Lote_Animal l ON l.id_lote_animal = s.id_lote_animal
        WHERE l.cantidad_actual - s.total < 0
    )
    BEGIN
        DECLARE @msg NVARCHAR(400);
        SELECT TOP (1) @msg = CONCAT('Movimiento de lote: el lote "', l.codigo_lote, '" solo tiene ',
                                     l.cantidad_actual, ' animales y se intentan retirar ', s.total, '.')
        FROM @salidas s
        JOIN dbo.Lote_Animal l ON l.id_lote_animal = s.id_lote_animal
        WHERE l.cantidad_actual - s.total < 0;
        THROW 50044, @msg, 1;
    END;

    UPDATE l
    SET cantidad_actual = l.cantidad_actual - s.total,
        estado          = CASE WHEN l.cantidad_actual - s.total = 0 THEN 'Cerrado' ELSE l.estado END,
        fecha_cierre    = CASE WHEN l.cantidad_actual - s.total = 0 THEN s.ultima_fecha ELSE l.fecha_cierre END
    FROM dbo.Lote_Animal l
    JOIN @salidas s ON s.id_lote_animal = l.id_lote_animal;

    -- Traslados: el lote pasa al corral de destino del último traslado registrado
    UPDATE l
    SET id_corral = t.id_corral_destino
    FROM dbo.Lote_Animal l
    JOIN (
        SELECT id_lote_animal, id_corral_destino,
               ROW_NUMBER() OVER (PARTITION BY id_lote_animal
                                  ORDER BY fecha_movimiento DESC, id_movimiento_lote DESC) AS rn
        FROM inserted
        WHERE tipo_movimiento = 'Traslado'
    ) t ON t.id_lote_animal = l.id_lote_animal AND t.rn = 1;
END;
GO

-- Control: los movimientos de lote son un registro histórico inmutable.
CREATE TRIGGER dbo.trg_MovimientoLote_Inmutable
ON dbo.Movimiento_Lote
AFTER UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM deleted)
        THROW 50045, 'Movimiento de lote: los movimientos no se modifican ni se eliminan; registre un movimiento nuevo.', 1;
END;
GO

-- Control: validaciones biológicas y multiempresa del empadre.
-- Procesamiento: calcula la fecha esperada de parto y genera una alerta de
-- consanguinidad si el macho y la hembra comparten ancestros (RF-05).
CREATE TRIGGER dbo.trg_Empadre_Procesar
ON dbo.Empadre
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(id_padre) OR UPDATE(id_madre) OR UPDATE(id_trabajador) OR UPDATE(fecha_empadre)
    BEGIN
        IF EXISTS (SELECT 1 FROM inserted i JOIN dbo.Animal p ON p.id_animal = i.id_padre WHERE p.sexo <> 'M')
            THROW 50050, 'Empadre: el reproductor (padre) debe ser macho.', 1;

        IF EXISTS (SELECT 1 FROM inserted i JOIN dbo.Animal m ON m.id_animal = i.id_madre WHERE m.sexo <> 'F')
            THROW 50051, 'Empadre: la reproductora (madre) debe ser hembra.', 1;

        IF EXISTS (
            SELECT 1
            FROM inserted i
            JOIN dbo.Animal p ON p.id_animal = i.id_padre
            JOIN dbo.Animal m ON m.id_animal = i.id_madre
            JOIN dbo.Raza rp ON rp.id_raza = p.id_raza
            JOIN dbo.Raza rm ON rm.id_raza = m.id_raza
            WHERE rp.id_especie_animal <> rm.id_especie_animal
        )
            THROW 50052, 'Empadre: el macho y la hembra deben ser de la misma especie.', 1;

        IF EXISTS (
            SELECT 1
            FROM inserted i
            JOIN dbo.Animal p ON p.id_animal = i.id_padre
            JOIN dbo.Animal m ON m.id_animal = i.id_madre
            JOIN dbo.Trabajador t ON t.id_trabajador = i.id_trabajador
            WHERE p.id_empresa <> m.id_empresa OR t.id_empresa <> m.id_empresa
        )
            THROW 50053, 'Empadre: el macho, la hembra y el trabajador deben pertenecer a la misma empresa.', 1;

        IF EXISTS (
            SELECT 1
            FROM inserted i
            JOIN dbo.Animal a ON a.id_animal IN (i.id_padre, i.id_madre)
            WHERE a.estado_vital <> 'Vivo' OR a.fecha_nacimiento >= i.fecha_empadre
        )
            THROW 50054, 'Empadre: ambos reproductores deben estar vivos y haber nacido antes de la fecha del empadre.', 1;
    END;

    -- Fecha esperada de parto = fecha de empadre + días de gestación de la especie
    UPDATE e
    SET fecha_parto_esperada = DATEADD(DAY, ea.dias_gestacion, e.fecha_empadre)
    FROM dbo.Empadre e
    JOIN inserted i ON i.id_empadre = e.id_empadre
    JOIN dbo.Animal m ON m.id_animal = e.id_madre
    JOIN dbo.Raza r ON r.id_raza = m.id_raza
    JOIN dbo.Especie_Animal ea ON ea.id_especie_animal = r.id_especie_animal
    WHERE e.fecha_parto_esperada IS NULL
       OR e.fecha_parto_esperada <> DATEADD(DAY, ea.dias_gestacion, e.fecha_empadre);

    -- Detección de consanguinidad: ancestros comunes hasta 3 generaciones
    -- (incluye el caso en que un reproductor es ancestro del otro).
    IF UPDATE(id_padre) OR UPDATE(id_madre)
    BEGIN
        DECLARE @conflictos TABLE (id_empadre INT, id_ancestro INT, PRIMARY KEY (id_empadre, id_ancestro));

        WITH Ancestros AS (
            SELECT i.id_empadre, CAST('P' AS CHAR(1)) AS lado, i.id_padre AS id_animal, 0 AS generacion
            FROM inserted i
            UNION ALL
            SELECT i.id_empadre, CAST('M' AS CHAR(1)), i.id_madre, 0
            FROM inserted i
            UNION ALL
            SELECT an.id_empadre, an.lado, pr.id_animal, an.generacion + 1
            FROM Ancestros an
            JOIN dbo.Animal hijo ON hijo.id_animal = an.id_animal
            JOIN dbo.Animal pr ON pr.id_animal IN (hijo.id_padre, hijo.id_madre)
            WHERE an.generacion < 3
        )
        INSERT INTO @conflictos (id_empadre, id_ancestro)
        SELECT DISTINCT ap.id_empadre, ap.id_animal
        FROM Ancestros ap
        JOIN Ancestros am
          ON am.id_empadre = ap.id_empadre
         AND am.id_animal = ap.id_animal
        WHERE ap.lado = 'P' AND am.lado = 'M';

        INSERT INTO dbo.Alerta (id_empresa, tipo_alerta, nivel, mensaje, tabla_origen, id_origen)
        SELECT m.id_empresa, 'Consanguinidad', 'Crítica',
               CONCAT('Riesgo de consanguinidad en el empadre ', p.codigo_arete, ' x ', m.codigo_arete,
                      ': comparten parentesco con ', c.ancestros, '.'),
               'Empadre', c.id_empadre
        FROM (
            SELECT cf.id_empadre, STRING_AGG(a.codigo_arete, ', ') AS ancestros
            FROM @conflictos cf
            JOIN dbo.Animal a ON a.id_animal = cf.id_ancestro
            GROUP BY cf.id_empadre
        ) c
        JOIN dbo.Empadre e ON e.id_empadre = c.id_empadre
        JOIN dbo.Animal p ON p.id_animal = e.id_padre
        JOIN dbo.Animal m ON m.id_animal = e.id_madre
        WHERE NOT EXISTS (SELECT 1 FROM dbo.Alerta al
                          WHERE al.tabla_origen = 'Empadre' AND al.id_origen = c.id_empadre
                            AND al.tipo_alerta = 'Consanguinidad' AND al.atendida = 0);
    END;
END;
GO

-- Control: coherencia del parto con su empadre y con el lote de destino.
-- Procesamiento: confirma la gestación del empadre.
CREATE TRIGGER dbo.trg_Parto_Procesar
ON dbo.Parto
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Empadre e ON e.id_empadre = i.id_empadre
        WHERE i.fecha_parto_real <= e.fecha_empadre
    )
        THROW 50060, 'Parto: la fecha del parto debe ser posterior a la fecha del empadre.', 1;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Empadre e ON e.id_empadre = i.id_empadre
        WHERE e.estado_gestacion = 'Fallida'
    )
        THROW 50061, 'Parto: no se puede registrar un parto para un empadre marcado como fallido.', 1;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Empadre e ON e.id_empadre = i.id_empadre
        JOIN dbo.Animal m ON m.id_animal = e.id_madre
        JOIN dbo.Raza rm ON rm.id_raza = m.id_raza
        JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_destino
        JOIN dbo.Raza rl ON rl.id_raza = l.id_raza
        WHERE l.id_empresa <> m.id_empresa
           OR rl.id_especie_animal <> rm.id_especie_animal
           OR l.estado <> 'Activo'
    )
        THROW 50062, 'Parto: el lote de destino debe estar activo y ser de la misma empresa y especie que la madre.', 1;

    UPDATE e
    SET estado_gestacion = 'Confirmada'
    FROM dbo.Empadre e
    JOIN inserted i ON i.id_empadre = e.id_empadre
    WHERE e.estado_gestacion = 'Pendiente';
END;
GO

-- -----------------------------------------------------------------------------
-- MÓDULO DE SANIDAD Y ALIMENTACIÓN
-- -----------------------------------------------------------------------------

-- Control: enfermedad de la misma especie, veterinario de la misma empresa y
-- afectados no mayores al tamaño del lote. Procesamiento: alertas sanitarias.
CREATE TRIGGER dbo.trg_Diagnostico_Procesar
ON dbo.Diagnostico
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Enfermedad en ON en.id_enfermedad = i.id_enfermedad
        LEFT JOIN dbo.Animal a ON a.id_animal = i.id_animal
        LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        JOIN dbo.Raza r ON r.id_raza = COALESCE(a.id_raza, l.id_raza)
        WHERE r.id_especie_animal <> en.id_especie_animal
    )
        THROW 50070, 'Diagnóstico: la enfermedad no corresponde a la especie del animal o lote.', 1;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Trabajador t ON t.id_trabajador = i.id_trabajador
        LEFT JOIN dbo.Animal a ON a.id_animal = i.id_animal
        LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        WHERE t.id_empresa <> ISNULL(COALESCE(a.id_empresa, l.id_empresa), -1)
    )
        THROW 50071, 'Diagnóstico: el trabajador debe pertenecer a la misma empresa que el animal o lote.', 1;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        WHERE i.cantidad_afectada > l.cantidad_actual
    )
        THROW 50072, 'Diagnóstico: la cantidad de animales afectados supera la cantidad actual del lote.', 1;

    -- Alerta crítica si la enfermedad es grave; advertencia si es un brote en un lote
    INSERT INTO dbo.Alerta (id_empresa, tipo_alerta, nivel, mensaje, tabla_origen, id_origen)
    SELECT COALESCE(a.id_empresa, l.id_empresa), 'Sanitaria',
           CASE WHEN en.gravedad = 'Grave' THEN 'Crítica' ELSE 'Advertencia' END,
           CASE
               WHEN i.id_lote_animal IS NOT NULL
                   THEN CONCAT('Brote de ', en.nombre_enfermedad, ' (', en.gravedad, ') en el lote ',
                               l.codigo_lote, ': ', i.cantidad_afectada, ' animales afectados.')
               ELSE CONCAT('Diagnóstico positivo de ', en.nombre_enfermedad, ' (', en.gravedad,
                           ') en el animal ', a.codigo_arete, '.')
           END,
           'Diagnostico', i.id_diagnostico
    FROM inserted i
    JOIN dbo.Enfermedad en ON en.id_enfermedad = i.id_enfermedad
    LEFT JOIN dbo.Animal a ON a.id_animal = i.id_animal
    LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
    WHERE i.resultado = 'Positivo'
      AND (en.gravedad = 'Grave' OR i.id_lote_animal IS NOT NULL)
      AND NOT EXISTS (SELECT 1 FROM dbo.Alerta al
                      WHERE al.tabla_origen = 'Diagnostico' AND al.id_origen = i.id_diagnostico);
END;
GO

-- Control: el tratamiento debe coincidir con su diagnóstico (mismo animal o
-- lote y misma enfermedad) y respetar especie, empresa y tamaño del lote.
CREATE TRIGGER dbo.trg_Tratamiento_Validar
ON dbo.Tratamiento_Sanitario
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Diagnostico d ON d.id_diagnostico = i.id_diagnostico
        WHERE ISNULL(d.id_animal, -1) <> ISNULL(i.id_animal, -1)
           OR ISNULL(d.id_lote_animal, -1) <> ISNULL(i.id_lote_animal, -1)
           OR (i.id_enfermedad IS NOT NULL AND i.id_enfermedad <> d.id_enfermedad)
    )
        THROW 50075, 'Tratamiento: debe aplicarse al mismo animal o lote y a la misma enfermedad de su diagnóstico.', 1;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Enfermedad en ON en.id_enfermedad = i.id_enfermedad
        LEFT JOIN dbo.Animal a ON a.id_animal = i.id_animal
        LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        JOIN dbo.Raza r ON r.id_raza = COALESCE(a.id_raza, l.id_raza)
        WHERE r.id_especie_animal <> en.id_especie_animal
    )
        THROW 50076, 'Tratamiento: la enfermedad no corresponde a la especie del animal o lote.', 1;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Trabajador t ON t.id_trabajador = i.id_trabajador
        LEFT JOIN dbo.Animal a ON a.id_animal = i.id_animal
        LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        WHERE t.id_empresa <> ISNULL(COALESCE(a.id_empresa, l.id_empresa), -1)
    )
        THROW 50077, 'Tratamiento: el trabajador debe pertenecer a la misma empresa que el animal o lote.', 1;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        WHERE i.cantidad_tratada > l.cantidad_actual
    )
        THROW 50078, 'Tratamiento: la cantidad de animales tratados supera la cantidad actual del lote.', 1;
END;
GO

-- Control: la ración debe ser de la especie del animal o lote, y si el alimento
-- sale del almacén, la salida debe existir, ser de la misma empresa y alcanzar.
CREATE TRIGGER dbo.trg_Consumo_Validar
ON dbo.Consumo_Alimentacion
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Racion_Dieta rd ON rd.id_racion = i.id_racion
        LEFT JOIN dbo.Animal a ON a.id_animal = i.id_animal
        LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        JOIN dbo.Raza r ON r.id_raza = COALESCE(a.id_raza, l.id_raza)
        WHERE r.id_especie_animal <> rd.id_especie_animal
    )
        THROW 50080, 'Consumo: la ración no corresponde a la especie del animal o lote.', 1;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Kardex_Inventario k ON k.id_kardex = i.id_kardex
        WHERE k.tipo_movimiento <> 'SALIDA'
    )
        THROW 50081, 'Consumo: el movimiento de almacén asociado debe ser una SALIDA.', 1;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Kardex_Inventario k ON k.id_kardex = i.id_kardex
        JOIN dbo.Insumo s ON s.id_insumo = k.id_insumo
        LEFT JOIN dbo.Animal a ON a.id_animal = i.id_animal
        LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        LEFT JOIN dbo.Corral c ON c.id_corral = i.id_corral
        WHERE s.id_empresa <> ISNULL(COALESCE(a.id_empresa, l.id_empresa, c.id_empresa), -1)
    )
        THROW 50082, 'Consumo: el alimento del almacén debe pertenecer a la misma empresa que el destino.', 1;

    IF EXISTS (
        SELECT 1
        FROM (SELECT DISTINCT id_kardex FROM inserted WHERE id_kardex IS NOT NULL) x
        JOIN dbo.Kardex_Inventario k ON k.id_kardex = x.id_kardex
        WHERE dbo.fn_Cantidad_Usada_Kardex(x.id_kardex) > k.cantidad
    )
        THROW 50083, 'Consumo: la cantidad consumida supera la cantidad que salió del almacén.', 1;
END;
GO

-- -----------------------------------------------------------------------------
-- MÓDULO DE INVENTARIO
-- -----------------------------------------------------------------------------

-- Control: no se permite stock negativo y el trabajador debe ser de la misma
-- empresa que el insumo. Procesamiento: alerta cuando el stock llega al mínimo.
CREATE TRIGGER dbo.trg_Kardex_ControlStock
ON dbo.Kardex_Inventario
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Insumo s ON s.id_insumo = i.id_insumo
        JOIN dbo.Trabajador t ON t.id_trabajador = i.id_trabajador
        WHERE s.id_empresa <> t.id_empresa
    )
        THROW 50090, 'Kardex: el trabajador y el insumo deben pertenecer a la misma empresa.', 1;

    DECLARE @afectados TABLE (id_insumo INT PRIMARY KEY);
    INSERT INTO @afectados (id_insumo)
    SELECT id_insumo FROM inserted
    UNION
    SELECT id_insumo FROM deleted;

    IF EXISTS (SELECT 1 FROM @afectados WHERE dbo.fn_Stock_Insumo(id_insumo) < 0)
    BEGIN
        DECLARE @msg NVARCHAR(400);
        SELECT TOP (1) @msg = CONCAT('Kardex: stock insuficiente de "', s.nombre_insumo,
                                     '". El movimiento dejaría el stock en ', dbo.fn_Stock_Insumo(a.id_insumo),
                                     ' ', s.unidad_medida, '.')
        FROM @afectados a
        JOIN dbo.Insumo s ON s.id_insumo = a.id_insumo
        WHERE dbo.fn_Stock_Insumo(a.id_insumo) < 0;
        THROW 50091, @msg, 1;
    END;

    INSERT INTO dbo.Alerta (id_empresa, tipo_alerta, nivel, mensaje, tabla_origen, id_origen)
    SELECT s.id_empresa, 'Stock',
           CASE WHEN st.stock = 0 THEN 'Crítica' ELSE 'Advertencia' END,
           CONCAT('Stock de "', s.nombre_insumo, '" en ', st.stock, ' ', s.unidad_medida,
                  ' (mínimo: ', s.stock_minimo, '). Reponer.'),
           'Insumo', s.id_insumo
    FROM @afectados a
    JOIN dbo.Insumo s ON s.id_insumo = a.id_insumo
    CROSS APPLY (SELECT dbo.fn_Stock_Insumo(a.id_insumo) AS stock) st
    WHERE s.estado = 1
      AND st.stock <= s.stock_minimo
      AND NOT EXISTS (SELECT 1 FROM dbo.Alerta al
                      WHERE al.tabla_origen = 'Insumo' AND al.id_origen = s.id_insumo
                        AND al.tipo_alerta = 'Stock' AND al.atendida = 0);
END;
GO

-- Control: la aplicación debe salir de una SALIDA de almacén de la misma
-- empresa, sin exceder la cantidad que salió.
CREATE TRIGGER dbo.trg_AplicacionInsumo_Validar
ON dbo.Aplicacion_Insumo
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Kardex_Inventario k ON k.id_kardex = i.id_kardex
        WHERE k.tipo_movimiento <> 'SALIDA'
    )
        THROW 50095, 'Aplicación de insumo: el movimiento de almacén asociado debe ser una SALIDA.', 1;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Kardex_Inventario k ON k.id_kardex = i.id_kardex
        WHERE i.fecha_aplicacion < CAST(k.fecha_movimiento AS DATE)
    )
        THROW 50096, 'Aplicación de insumo: la aplicación no puede ser anterior a la salida del almacén.', 1;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Kardex_Inventario k ON k.id_kardex = i.id_kardex
        JOIN dbo.Insumo s ON s.id_insumo = k.id_insumo
        JOIN dbo.Trabajador t ON t.id_trabajador = i.id_trabajador
        LEFT JOIN dbo.Ciclo_Siembra cs ON cs.id_ciclo_siembra = i.id_ciclo_siembra
        LEFT JOIN dbo.Parcela p ON p.id_parcela = cs.id_parcela
        LEFT JOIN dbo.Tratamiento_Sanitario ts ON ts.id_tratamiento = i.id_tratamiento
        LEFT JOIN dbo.Animal a ON a.id_animal = ts.id_animal
        LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = ts.id_lote_animal
        WHERE t.id_empresa <> s.id_empresa
           OR s.id_empresa <> ISNULL(COALESCE(p.id_empresa, a.id_empresa, l.id_empresa), -1)
    )
        THROW 50097, 'Aplicación de insumo: el insumo, el trabajador y el destino deben pertenecer a la misma empresa.', 1;

    IF EXISTS (
        SELECT 1
        FROM (SELECT DISTINCT id_kardex FROM inserted) x
        JOIN dbo.Kardex_Inventario k ON k.id_kardex = x.id_kardex
        WHERE dbo.fn_Cantidad_Usada_Kardex(x.id_kardex) > k.cantidad
    )
        THROW 50098, 'Aplicación de insumo: lo aplicado supera la cantidad que salió del almacén.', 1;
END;
GO

-- -----------------------------------------------------------------------------
-- MÓDULO DE VENTAS
-- -----------------------------------------------------------------------------

-- Control y procesamiento al vender:
--   * animal individual: debe estar vivo; pasa a "Vendido"
--   * lote: se registra un movimiento de venta que descuenta los animales
--   * cosecha: no se vende más de lo cosechado
CREATE TRIGGER dbo.trg_DetalleVenta_Procesar
ON dbo.Detalle_Venta
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Venta v ON v.id_venta = i.id_venta
        WHERE v.estado = 'Anulado'
    )
        THROW 50100, 'Venta: no se agregan productos a una venta anulada.', 1;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Venta v ON v.id_venta = i.id_venta
        LEFT JOIN dbo.Animal a ON a.id_animal = i.id_animal
        LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        LEFT JOIN dbo.Cosecha co ON co.id_cosecha = i.id_cosecha
        LEFT JOIN dbo.Ciclo_Siembra cs ON cs.id_ciclo_siembra = co.id_ciclo_siembra
        LEFT JOIN dbo.Parcela p ON p.id_parcela = cs.id_parcela
        WHERE v.id_empresa <> ISNULL(COALESCE(a.id_empresa, l.id_empresa, p.id_empresa), -1)
    )
        THROW 50101, 'Venta: el producto vendido debe pertenecer a la misma empresa que la venta.', 1;

    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN dbo.Animal a ON a.id_animal = i.id_animal
        WHERE a.estado_vital <> 'Vivo'
    )
        THROW 50102, 'Venta: el animal no está disponible (ya fue vendido o dado de baja).', 1;

    IF EXISTS (
        SELECT id_animal FROM inserted
        WHERE id_animal IS NOT NULL
        GROUP BY id_animal
        HAVING COUNT(*) > 1
    )
        THROW 50103, 'Venta: un mismo animal no puede venderse en más de una línea.', 1;

    IF EXISTS (
        SELECT 1
        FROM dbo.Cosecha co
        WHERE co.id_cosecha IN (SELECT id_cosecha FROM inserted WHERE id_cosecha IS NOT NULL)
          AND (SELECT SUM(dv.cantidad)
               FROM dbo.Detalle_Venta dv
               JOIN dbo.Venta v ON v.id_venta = dv.id_venta
               WHERE dv.id_cosecha = co.id_cosecha AND v.estado <> 'Anulado') > co.cantidad_obtenida
    )
        THROW 50104, 'Venta: la cantidad vendida supera la cantidad cosechada disponible.', 1;

    -- Animales vendidos
    UPDATE a
    SET estado_vital = 'Vendido',
        fecha_baja   = CAST(v.fecha_venta AS DATE),
        causa_baja   = CONCAT('Venta ', v.tipo_comprobante, ' ', v.numero_comprobante)
    FROM dbo.Animal a
    JOIN inserted i ON i.id_animal = a.id_animal
    JOIN dbo.Venta v ON v.id_venta = i.id_venta;

    -- Lotes vendidos: el movimiento descuenta los animales (y valida que alcancen)
    INSERT INTO dbo.Movimiento_Lote (id_lote_animal, tipo_movimiento, cantidad, id_detalle_venta, fecha_movimiento, motivo)
    SELECT i.id_lote_animal, 'Venta', CAST(i.cantidad AS INT), i.id_detalle_venta,
           CAST(v.fecha_venta AS DATE),
           CONCAT('Venta ', v.tipo_comprobante, ' ', v.numero_comprobante)
    FROM inserted i
    JOIN dbo.Venta v ON v.id_venta = i.id_venta
    WHERE i.id_lote_animal IS NOT NULL;
END;
GO

-- Control: las líneas de animales o lotes no se modifican ni eliminan, porque
-- ya actualizaron el estado del animal o la cantidad del lote.
CREATE TRIGGER dbo.trg_DetalleVenta_Bloquear
ON dbo.Detalle_Venta
AFTER UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM deleted WHERE id_animal IS NOT NULL OR id_lote_animal IS NOT NULL)
       OR EXISTS (SELECT 1 FROM inserted WHERE id_animal IS NOT NULL OR id_lote_animal IS NOT NULL)
        THROW 50105, 'Venta: las líneas de venta de animales o lotes no se modifican ni se eliminan.', 1;

    IF EXISTS (
        SELECT 1
        FROM dbo.Cosecha co
        WHERE co.id_cosecha IN (SELECT id_cosecha FROM inserted WHERE id_cosecha IS NOT NULL)
          AND (SELECT SUM(dv.cantidad)
               FROM dbo.Detalle_Venta dv
               JOIN dbo.Venta v ON v.id_venta = dv.id_venta
               WHERE dv.id_cosecha = co.id_cosecha AND v.estado <> 'Anulado') > co.cantidad_obtenida
    )
        THROW 50104, 'Venta: la cantidad vendida supera la cantidad cosechada disponible.', 1;
END;
GO

-- Procesamiento: Venta.monto_total siempre es la suma de los subtotales del
-- detalle (desnormalización controlada).
CREATE TRIGGER dbo.trg_DetalleVenta_RecalcularMonto
ON dbo.Detalle_Venta
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE v
    SET monto_total = ISNULL((SELECT SUM(dv.subtotal)
                              FROM dbo.Detalle_Venta dv
                              WHERE dv.id_venta = v.id_venta), 0)
    FROM dbo.Venta v
    WHERE v.id_venta IN (SELECT id_venta FROM inserted UNION SELECT id_venta FROM deleted);
END;
GO

-- -----------------------------------------------------------------------------
-- MÓDULO DE SINIESTROS E INCIDENCIAS
-- -----------------------------------------------------------------------------

-- Procesamiento: todo siniestro registrado genera una alerta según su severidad.
CREATE TRIGGER dbo.trg_EventoSiniestro_Alerta
ON dbo.Evento_Siniestro
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Alerta (id_empresa, tipo_alerta, nivel, mensaje, tabla_origen, id_origen)
    SELECT i.id_empresa, 'Siniestro',
           CASE i.severidad
               WHEN 'Leve'     THEN 'Info'
               WHEN 'Moderada' THEN 'Advertencia'
               ELSE 'Crítica'
           END,
           CONCAT('Siniestro registrado: ', ts.nombre_siniestro, ' (', i.severidad, ') desde el ',
                  FORMAT(i.fecha_inicio, 'dd/MM/yyyy'), '.'),
           'Evento_Siniestro', i.id_evento_siniestro
    FROM inserted i
    JOIN dbo.Tipo_Siniestro ts ON ts.id_tipo_siniestro = i.id_tipo_siniestro;
END;
GO

-- Control: lo afectado debe ser de la misma empresa que el siniestro.
-- Procesamiento:
--   * ciclo con 100 % de daño -> estado "Siniestrado"
--   * animal con 100 % de daño -> estado "Muerto" con la causa
--   * lote con pérdida de animales -> movimiento de lote de tipo "Muerte"
CREATE TRIGGER dbo.trg_AfectacionSiniestro_Procesar
ON dbo.Afectacion_Siniestro
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Evento_Siniestro ev ON ev.id_evento_siniestro = i.id_evento_siniestro
        LEFT JOIN dbo.Parcela p ON p.id_parcela = i.id_parcela
        LEFT JOIN dbo.Ciclo_Siembra cs ON cs.id_ciclo_siembra = i.id_ciclo_siembra
        LEFT JOIN dbo.Parcela pc ON pc.id_parcela = cs.id_parcela
        LEFT JOIN dbo.Corral c ON c.id_corral = i.id_corral
        LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = i.id_lote_animal
        LEFT JOIN dbo.Animal a ON a.id_animal = i.id_animal
        WHERE ev.id_empresa <> ISNULL(COALESCE(p.id_empresa, pc.id_empresa, c.id_empresa, l.id_empresa, a.id_empresa), -1)
    )
        THROW 50110, 'Siniestro: lo afectado debe pertenecer a la misma empresa que el siniestro.', 1;

    UPDATE cs
    SET estado         = 'Siniestrado',
        fecha_fin_real = CASE WHEN ev.fecha_inicio < cs.fecha_inicio THEN cs.fecha_inicio ELSE ev.fecha_inicio END
    FROM dbo.Ciclo_Siembra cs
    JOIN inserted i ON i.id_ciclo_siembra = cs.id_ciclo_siembra
    JOIN dbo.Evento_Siniestro ev ON ev.id_evento_siniestro = i.id_evento_siniestro
    WHERE i.porcentaje_dano = 100 AND cs.estado = 'En curso';

    UPDATE a
    SET estado_vital = 'Muerto',
        fecha_baja   = ev.fecha_inicio,
        causa_baja   = CONCAT('Siniestro: ', ts.nombre_siniestro)
    FROM dbo.Animal a
    JOIN inserted i ON i.id_animal = a.id_animal
    JOIN dbo.Evento_Siniestro ev ON ev.id_evento_siniestro = i.id_evento_siniestro
    JOIN dbo.Tipo_Siniestro ts ON ts.id_tipo_siniestro = ev.id_tipo_siniestro
    WHERE i.porcentaje_dano = 100 AND a.estado_vital = 'Vivo';

    INSERT INTO dbo.Movimiento_Lote (id_lote_animal, tipo_movimiento, cantidad, id_afectacion, fecha_movimiento, motivo)
    SELECT i.id_lote_animal, 'Muerte', CAST(i.cantidad_perdida AS INT), i.id_afectacion, ev.fecha_inicio,
           CONCAT('Siniestro: ', ts.nombre_siniestro)
    FROM inserted i
    JOIN dbo.Evento_Siniestro ev ON ev.id_evento_siniestro = i.id_evento_siniestro
    JOIN dbo.Tipo_Siniestro ts ON ts.id_tipo_siniestro = ev.id_tipo_siniestro
    WHERE i.id_lote_animal IS NOT NULL AND i.cantidad_perdida > 0;
END;
GO

-- Procesamiento: una incidencia crítica (nueva o escalada) genera una alerta.
CREATE TRIGGER dbo.trg_Incidencia_Alerta
ON dbo.Incidencia
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Alerta (id_empresa, tipo_alerta, nivel, mensaje, tabla_origen, id_origen)
    SELECT i.id_empresa, 'Incidencia', 'Crítica',
           CONCAT('Incidencia crítica: ', ti.nombre_incidencia, '. ', LEFT(i.descripcion, 300)),
           'Incidencia', i.id_incidencia
    FROM inserted i
    JOIN dbo.Tipo_Incidencia ti ON ti.id_tipo_incidencia = i.id_tipo_incidencia
    LEFT JOIN deleted d ON d.id_incidencia = i.id_incidencia
    WHERE i.prioridad = 'Crítica'
      AND i.estado <> 'Cerrada'
      AND (d.id_incidencia IS NULL OR d.prioridad <> 'Crítica')
      AND NOT EXISTS (SELECT 1 FROM dbo.Alerta al
                      WHERE al.tabla_origen = 'Incidencia' AND al.id_origen = i.id_incidencia
                        AND al.atendida = 0);
END;
GO

-- =============================================================================
-- C. TRIGGER HISTÓRICO
-- =============================================================================

-- Registra en Historial_Animal cada cambio de corral y de estado vital,
-- con el valor anterior, el nuevo, la fecha y el usuario de base de datos.
CREATE TRIGGER dbo.trg_Animal_Historial
ON dbo.Animal
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT (UPDATE(id_corral) OR UPDATE(estado_vital))
        RETURN;

    INSERT INTO dbo.Historial_Animal (id_animal, campo_modificado, valor_anterior, valor_nuevo)
    SELECT i.id_animal, 'id_corral',
           CONCAT(cd.nombre_corral, ' (id ', d.id_corral, ')'),
           CONCAT(ci.nombre_corral, ' (id ', i.id_corral, ')')
    FROM inserted i
    JOIN deleted d ON d.id_animal = i.id_animal
    JOIN dbo.Corral cd ON cd.id_corral = d.id_corral
    JOIN dbo.Corral ci ON ci.id_corral = i.id_corral
    WHERE i.id_corral <> d.id_corral

    UNION ALL

    SELECT i.id_animal, 'estado_vital', d.estado_vital, i.estado_vital
    FROM inserted i
    JOIN deleted d ON d.id_animal = i.id_animal
    WHERE i.estado_vital <> d.estado_vital;
END;
GO

-- =============================================================================
-- D. PROCEDIMIENTOS ALMACENADOS (EJECUCIÓN PROGRAMADA DIARIA)
-- =============================================================================

-- -----------------------------------------------------------------------------
-- sp_Generar_Alertas_Programadas
-- Revisa los hechos que dependen del paso del tiempo (no de un INSERT/UPDATE):
--   1. Partos esperados en los próximos 7 días
--   2. Actividades planificadas cuya fecha ya pasó -> estado "Vencida"
--   3. Ciclos de siembra que superaron su fecha de fin esperada
-- -----------------------------------------------------------------------------
CREATE PROCEDURE dbo.sp_Generar_Alertas_Programadas
    @fecha DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF @fecha IS NULL
        SET @fecha = CAST(GETDATE() AS DATE);

    DECLARE @partos INT = 0, @vencidas INT = 0, @ciclos INT = 0;
    DECLARE @planificaciones_vencidas TABLE (id_planificacion INT, id_empresa INT, fecha DATE);

    BEGIN TRY
        BEGIN TRANSACTION;

        -- 1. Partos próximos
        INSERT INTO dbo.Alerta (id_empresa, tipo_alerta, nivel, mensaje, tabla_origen, id_origen)
        SELECT m.id_empresa, 'Reproducción', 'Info',
               CONCAT('Parto esperado de ', m.codigo_arete, ' el ', FORMAT(e.fecha_parto_esperada, 'dd/MM/yyyy'), '.'),
               'Empadre', e.id_empadre
        FROM dbo.Empadre e
        JOIN dbo.Animal m ON m.id_animal = e.id_madre
        WHERE e.estado_gestacion IN ('Pendiente', 'Confirmada')
          AND m.estado_vital = 'Vivo'
          AND e.fecha_parto_esperada BETWEEN @fecha AND DATEADD(DAY, 7, @fecha)
          AND NOT EXISTS (SELECT 1 FROM dbo.Parto p WHERE p.id_empadre = e.id_empadre)
          AND NOT EXISTS (SELECT 1 FROM dbo.Alerta al
                          WHERE al.tabla_origen = 'Empadre' AND al.id_origen = e.id_empadre
                            AND al.tipo_alerta = 'Reproducción');
        SET @partos = @@ROWCOUNT;

        -- 2. Planificaciones vencidas
        UPDATE dbo.Planificacion_Actividad
        SET estado_ejecucion = 'Vencida'
        OUTPUT inserted.id_planificacion, inserted.id_empresa, inserted.fecha_programada
        INTO @planificaciones_vencidas (id_planificacion, id_empresa, fecha)
        WHERE estado_ejecucion IN ('Pendiente', 'En Progreso')
          AND fecha_programada < @fecha;
        SET @vencidas = @@ROWCOUNT;

        INSERT INTO dbo.Alerta (id_empresa, tipo_alerta, nivel, mensaje, tabla_origen, id_origen)
        SELECT pv.id_empresa, 'Planificación', 'Advertencia',
               CONCAT('Actividad "', tl.nombre_labor, '" programada para el ', FORMAT(pv.fecha, 'dd/MM/yyyy'),
                      ' no fue completada (', t.nombres, ' ', t.apellidos, ').'),
               'Planificacion_Actividad', pv.id_planificacion
        FROM @planificaciones_vencidas pv
        JOIN dbo.Planificacion_Actividad pa ON pa.id_planificacion = pv.id_planificacion
        JOIN dbo.Tipo_Labor tl ON tl.id_tipo_labor = pa.id_tipo_labor
        JOIN dbo.Trabajador t ON t.id_trabajador = pa.id_trabajador;

        -- 3. Ciclos de siembra atrasados
        INSERT INTO dbo.Alerta (id_empresa, tipo_alerta, nivel, mensaje, tabla_origen, id_origen)
        SELECT p.id_empresa, 'Agrícola', 'Advertencia',
               CONCAT('El ciclo de ', ec.nombre_cultivo, ' en "', p.nombre_parcela, '" superó su fecha de fin esperada (',
                      FORMAT(cs.fecha_fin_esperada, 'dd/MM/yyyy'), ').'),
               'Ciclo_Siembra', cs.id_ciclo_siembra
        FROM dbo.Ciclo_Siembra cs
        JOIN dbo.Parcela p ON p.id_parcela = cs.id_parcela
        JOIN dbo.Especie_Cultivo ec ON ec.id_especie_cultivo = cs.id_especie_cultivo
        WHERE cs.estado = 'En curso'
          AND cs.fecha_fin_esperada < @fecha
          AND NOT EXISTS (SELECT 1 FROM dbo.Alerta al
                          WHERE al.tabla_origen = 'Ciclo_Siembra' AND al.id_origen = cs.id_ciclo_siembra
                            AND al.atendida = 0);
        SET @ciclos = @@ROWCOUNT;

        COMMIT TRANSACTION;

        SELECT @fecha AS fecha_proceso,
               @partos AS alertas_partos_proximos,
               @vencidas AS actividades_vencidas,
               @ciclos AS ciclos_atrasados;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        DECLARE @msg NVARCHAR(2048) = CONCAT('Error al generar las alertas programadas: ', ERROR_MESSAGE());
        THROW 50150, @msg, 1;
    END CATCH;
END;
GO

-- -----------------------------------------------------------------------------
-- sp_Generar_Reporte_Diario
-- Genera el resumen diario de cada empresa activa para la toma de decisiones.
-- Técnicas: CURSOR (recorre las empresas), IF-ELSE (nivel de riesgo),
--           TRY...CATCH con transacción (manejo de errores).
-- Si el reporte de esa fecha ya existe, se regenera.
-- -----------------------------------------------------------------------------
CREATE PROCEDURE dbo.sp_Generar_Reporte_Diario
    @fecha DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF @fecha IS NULL
        SET @fecha = CAST(GETDATE() AS DATE);

    IF @fecha > CAST(GETDATE() AS DATE)
        THROW 50160, 'Reporte diario: no se puede generar el reporte de una fecha futura.', 1;

    DECLARE @id_empresa INT, @nombre_empresa VARCHAR(150);
    DECLARE @alertas_pendientes INT, @alertas_criticas INT, @insumos_bajo_minimo INT,
            @animales_vivos INT, @animales_en_lotes INT, @bajas_del_dia INT,
            @partos_proximos INT, @ventas_del_dia DECIMAL(12,2), @incidencias_abiertas INT,
            @siniestros_activos INT, @perdidas_mes DECIMAL(12,2), @nivel_riesgo VARCHAR(10);
    DECLARE @inicio_mes DATE = DATEFROMPARTS(YEAR(@fecha), MONTH(@fecha), 1);
    DECLARE @fin_dia DATETIME2(0) = DATEADD(DAY, 1, CAST(@fecha AS DATETIME2(0)));

    DECLARE cur_empresas CURSOR LOCAL FAST_FORWARD FOR
        SELECT id_empresa, nombre
        FROM dbo.Empresa
        WHERE estado = 1
        ORDER BY id_empresa;

    BEGIN TRY
        BEGIN TRANSACTION;

        DELETE FROM dbo.Reporte_Diario WHERE fecha_reporte = @fecha;

        OPEN cur_empresas;
        FETCH NEXT FROM cur_empresas INTO @id_empresa, @nombre_empresa;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @alertas_pendientes = COUNT(*),
                   @alertas_criticas   = ISNULL(SUM(CASE WHEN nivel = 'Crítica' THEN 1 ELSE 0 END), 0)
            FROM dbo.Alerta
            WHERE id_empresa = @id_empresa AND atendida = 0 AND fecha_generacion < @fin_dia;

            SELECT @insumos_bajo_minimo = COUNT(*)
            FROM dbo.Insumo
            WHERE id_empresa = @id_empresa AND estado = 1
              AND dbo.fn_Stock_Insumo(id_insumo) <= stock_minimo;

            SELECT @animales_vivos = COUNT(*)
            FROM dbo.Animal
            WHERE id_empresa = @id_empresa AND estado_vital = 'Vivo';

            SELECT @animales_en_lotes = ISNULL(SUM(cantidad_actual), 0)
            FROM dbo.Lote_Animal
            WHERE id_empresa = @id_empresa AND estado = 'Activo';

            SELECT @bajas_del_dia =
                  (SELECT COUNT(*) FROM dbo.Animal
                   WHERE id_empresa = @id_empresa AND fecha_baja = @fecha
                     AND estado_vital IN ('Muerto', 'Descartado'))
                + (SELECT ISNULL(SUM(ml.cantidad), 0)
                   FROM dbo.Movimiento_Lote ml
                   JOIN dbo.Lote_Animal l ON l.id_lote_animal = ml.id_lote_animal
                   WHERE l.id_empresa = @id_empresa AND ml.fecha_movimiento = @fecha
                     AND ml.tipo_movimiento IN ('Muerte', 'Descarte'));

            SELECT @partos_proximos = COUNT(*)
            FROM dbo.Empadre e
            JOIN dbo.Animal m ON m.id_animal = e.id_madre
            WHERE m.id_empresa = @id_empresa
              AND e.estado_gestacion IN ('Pendiente', 'Confirmada')
              AND e.fecha_parto_esperada BETWEEN @fecha AND DATEADD(DAY, 7, @fecha)
              AND NOT EXISTS (SELECT 1 FROM dbo.Parto p WHERE p.id_empadre = e.id_empadre);

            SELECT @ventas_del_dia = ISNULL(SUM(monto_total), 0)
            FROM dbo.Venta
            WHERE id_empresa = @id_empresa AND estado = 'Pagado'
              AND CAST(fecha_venta AS DATE) = @fecha;

            SELECT @incidencias_abiertas = COUNT(*)
            FROM dbo.Incidencia
            WHERE id_empresa = @id_empresa AND estado <> 'Cerrada' AND fecha_reporte < @fin_dia;

            SELECT @siniestros_activos = COUNT(*)
            FROM dbo.Evento_Siniestro
            WHERE id_empresa = @id_empresa AND estado = 'Activo' AND fecha_inicio <= @fecha;

            SELECT @perdidas_mes = ISNULL(SUM(af.perdida_estimada), 0)
            FROM dbo.Afectacion_Siniestro af
            JOIN dbo.Evento_Siniestro ev ON ev.id_evento_siniestro = af.id_evento_siniestro
            WHERE ev.id_empresa = @id_empresa
              AND ev.fecha_inicio BETWEEN @inicio_mes AND @fecha;

            -- Clasificación del nivel de riesgo del día
            IF @alertas_criticas > 0 OR @siniestros_activos > 0
                SET @nivel_riesgo = 'Alto';
            ELSE IF @alertas_pendientes > 0 OR @insumos_bajo_minimo > 0 OR @incidencias_abiertas > 0
                SET @nivel_riesgo = 'Medio';
            ELSE
                SET @nivel_riesgo = 'Bajo';

            INSERT INTO dbo.Reporte_Diario (
                id_empresa, fecha_reporte, alertas_pendientes, alertas_criticas, insumos_bajo_minimo,
                animales_vivos, animales_en_lotes, bajas_del_dia, partos_proximos_7d, ventas_del_dia,
                incidencias_abiertas, siniestros_activos, perdidas_siniestro_mes, nivel_riesgo)
            VALUES (
                @id_empresa, @fecha, @alertas_pendientes, @alertas_criticas, @insumos_bajo_minimo,
                @animales_vivos, @animales_en_lotes, @bajas_del_dia, @partos_proximos, @ventas_del_dia,
                @incidencias_abiertas, @siniestros_activos, @perdidas_mes, @nivel_riesgo);

            IF @nivel_riesgo = 'Alto'
                PRINT CONCAT('ATENCIÓN: ', @nombre_empresa, ' tiene riesgo ALTO (',
                             @alertas_criticas, ' alertas críticas, ', @siniestros_activos, ' siniestros activos).');

            FETCH NEXT FROM cur_empresas INTO @id_empresa, @nombre_empresa;
        END;

        CLOSE cur_empresas;
        DEALLOCATE cur_empresas;

        COMMIT TRANSACTION;

        SELECT e.nombre AS empresa, r.*
        FROM dbo.Reporte_Diario r
        JOIN dbo.Empresa e ON e.id_empresa = r.id_empresa
        WHERE r.fecha_reporte = @fecha
        ORDER BY CASE r.nivel_riesgo WHEN 'Alto' THEN 1 WHEN 'Medio' THEN 2 ELSE 3 END, e.nombre;
    END TRY
    BEGIN CATCH
        IF CURSOR_STATUS('local', 'cur_empresas') >= 0
            CLOSE cur_empresas;
        IF CURSOR_STATUS('local', 'cur_empresas') >= -1
            DEALLOCATE cur_empresas;

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        DECLARE @msg NVARCHAR(2048) = CONCAT('Error al generar el reporte diario: ', ERROR_MESSAGE());
        THROW 50161, @msg, 1;
    END CATCH;
END;
GO
