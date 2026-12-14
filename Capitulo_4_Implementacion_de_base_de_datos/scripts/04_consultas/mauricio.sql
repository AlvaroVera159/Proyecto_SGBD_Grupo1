-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- ARCHIVO:  04_consultas/mauricio.sql
-- INTEGRANTE: Mauricio
-- ÁREA: Agrícola, inventario, labores y siniestros
-- CONTENIDO:
--   Consulta 2. Control de stock y alertas de reposición (RF-02)
--   Consulta 3. Trazabilidad y costo de insumos por parcela y ciclo (RF-01, RF-02)
--   Consulta 9. Productividad laboral y cumplimiento de planificación (RF-08)
--   Plantillas de las consultas nuevas y de la medición de rendimiento
-- PRERREQUISITO: scripts 01, 02 y 03 ejecutados
-- =============================================================================

USE AgriTechDB;
GO

-- -----------------------------------------------------------------------------
-- Consulta 2: Control de stock actual y alertas de reposición
-- Stock = ENTRADAS - SALIDAS - MERMAS del Kardex.
-- Corrección: un insumo sin movimientos tiene stock 0 (no NULL), por eso
-- se usa COALESCE en ambas expresiones; así aparece como "REPONER STOCK".
-- -----------------------------------------------------------------------------
DECLARE @id_empresa INT = 1;

SELECT e.nombre           AS empresa,
       c.nombre_categoria AS categoria,
       i.nombre_insumo,
       i.unidad_medida,
       COALESCE(SUM(CASE WHEN k.tipo_movimiento = 'ENTRADA' THEN k.cantidad ELSE -k.cantidad END), 0) AS stock_actual,
       i.stock_minimo,
       CASE WHEN COALESCE(SUM(CASE WHEN k.tipo_movimiento = 'ENTRADA' THEN k.cantidad ELSE -k.cantidad END), 0) <= i.stock_minimo
            THEN 'REPONER STOCK'
            ELSE 'STOCK NORMAL'
       END AS estado_alerta
FROM dbo.Insumo i
INNER JOIN dbo.Empresa e           ON i.id_empresa = e.id_empresa
INNER JOIN dbo.Categoria_Insumo c  ON i.id_categoria_insumo = c.id_categoria_insumo
LEFT  JOIN dbo.Kardex_Inventario k ON i.id_insumo = k.id_insumo
WHERE i.id_empresa = @id_empresa AND i.estado = 1
GROUP BY e.nombre, c.nombre_categoria, i.nombre_insumo, i.unidad_medida, i.stock_minimo
ORDER BY estado_alerta, i.nombre_insumo;
GO

-- -----------------------------------------------------------------------------
-- Consulta 3: Trazabilidad y costo de insumos aplicados por parcela y ciclo
-- Une cada ciclo con las aplicaciones de fertilizantes y semillas (que salen
-- del Kardex) y calcula el costo total y por hectárea sembrada.
-- -----------------------------------------------------------------------------
DECLARE @id_empresa INT = 1;

SELECT p.nombre_parcela,
       ec.nombre_cultivo,
       cs.fecha_inicio,
       cs.estado AS estado_ciclo,
       i.nombre_insumo,
       SUM(ai.dosis_aplicada) AS total_dosis_aplicada,
       i.unidad_medida,
       SUM(ai.dosis_aplicada * ISNULL(k.costo_unitario, 0)) AS costo_total_soles,
       CAST(SUM(ai.dosis_aplicada * ISNULL(k.costo_unitario, 0)) / cs.area_sembrada AS DECIMAL(12,2)) AS costo_por_hectarea
FROM dbo.Aplicacion_Insumo ai
INNER JOIN dbo.Kardex_Inventario k ON ai.id_kardex = k.id_kardex
INNER JOIN dbo.Insumo i            ON k.id_insumo = i.id_insumo
INNER JOIN dbo.Ciclo_Siembra cs    ON ai.id_ciclo_siembra = cs.id_ciclo_siembra
INNER JOIN dbo.Parcela p           ON cs.id_parcela = p.id_parcela
INNER JOIN dbo.Especie_Cultivo ec  ON cs.id_especie_cultivo = ec.id_especie_cultivo
WHERE p.id_empresa = @id_empresa
GROUP BY p.nombre_parcela, ec.nombre_cultivo, cs.fecha_inicio, cs.estado,
         i.nombre_insumo, i.unidad_medida, cs.area_sembrada
ORDER BY p.nombre_parcela, costo_total_soles DESC;
GO

-- -----------------------------------------------------------------------------
-- Consulta 9: Productividad laboral y cumplimiento de la planificación
-- Cruza las horas registradas con las tareas programadas y su estado.
-- Las tareas "Vencida" las marca sp_Generar_Alertas_Programadas.
-- -----------------------------------------------------------------------------
DECLARE @id_empresa INT = 1;

SELECT CONCAT(t.nombres, ' ', t.apellidos) AS trabajador,
       t.cargo,
       ISNULL(rl.total_horas, 0)       AS horas_registradas,
       ISNULL(pa.tareas_totales, 0)    AS tareas_programadas,
       ISNULL(pa.tareas_completas, 0)  AS tareas_completadas,
       ISNULL(pa.tareas_vencidas, 0)   AS tareas_vencidas
FROM dbo.Trabajador t
LEFT JOIN (
    SELECT id_trabajador, SUM(horas_invertidas) AS total_horas
    FROM dbo.Registro_Labor
    WHERE estado = 1
    GROUP BY id_trabajador
) rl ON t.id_trabajador = rl.id_trabajador
LEFT JOIN (
    SELECT id_trabajador,
           COUNT(*) AS tareas_totales,
           SUM(CASE WHEN estado_ejecucion = 'Completada' THEN 1 ELSE 0 END) AS tareas_completas,
           SUM(CASE WHEN estado_ejecucion = 'Vencida'    THEN 1 ELSE 0 END) AS tareas_vencidas
    FROM dbo.Planificacion_Actividad
    GROUP BY id_trabajador
) pa ON t.id_trabajador = pa.id_trabajador
WHERE t.id_empresa = @id_empresa AND t.estado = 1
ORDER BY horas_registradas DESC;
GO

-- =============================================================================
-- CONSULTAS NUEVAS (a completar por el integrante)
-- Rango de códigos de error de este archivo: 52000 - 52099
-- =============================================================================

/* -----------------------------------------------------------------------------
-- Consulta nueva 1: Pérdidas por siniestro por cultivo y temporada
-- Plantilla: procedimiento de reporte con HAVING, subconsulta y TRY...CATCH
-- Datos útiles: Evento_Siniestro, Tipo_Siniestro, Afectacion_Siniestro,
--               Ciclo_Siembra, Especie_Cultivo
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Reporte_Perdidas_Siniestro
    @id_empresa   INT,
    @fecha_inicio DATE,
    @fecha_fin    DATE
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @fecha_inicio > @fecha_fin
            THROW 52000, 'La fecha de inicio no puede ser mayor que la fecha de fin.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 52001, 'La empresa indicada no existe.', 1;

        -- SELECT ...
        -- FROM ...
        -- WHERE ...
        -- GROUP BY ...
        -- HAVING ... (por ejemplo, pérdida mayor que el promedio, con una subconsulta)
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
GO
----------------------------------------------------------------------------- */

/* -----------------------------------------------------------------------------
-- Consulta nueva 2: Costo por hectárea recorriendo parcelas
-- Plantilla: procedimiento con CURSOR, IF-ELSE y TRY...CATCH
-- Datos útiles: Parcela, Ciclo_Siembra, Aplicacion_Insumo, Kardex_Inventario
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Costo_Hectarea_Parcelas
    @id_empresa INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @id_parcela INT, @nombre VARCHAR(100);

    DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
        SELECT id_parcela, nombre_parcela
        FROM dbo.Parcela
        WHERE id_empresa = @id_empresa;

    BEGIN TRY
        OPEN cur;
        FETCH NEXT FROM cur INTO @id_parcela, @nombre;
        WHILE @@FETCH_STATUS = 0
        BEGIN
            -- Calcular el costo de la parcela
            -- IF ... ELSE ... (clasificar el costo)
            FETCH NEXT FROM cur INTO @id_parcela, @nombre;
        END;
        CLOSE cur;
        DEALLOCATE cur;
    END TRY
    BEGIN CATCH
        IF CURSOR_STATUS('local', 'cur') >= 0 CLOSE cur;
        IF CURSOR_STATUS('local', 'cur') >= -1 DEALLOCATE cur;
        THROW;
    END CATCH;
END;
GO
----------------------------------------------------------------------------- */

-- Consultas nuevas 3 a 5: agregar aquí siguiendo el mismo formato.

-- =============================================================================
-- MEDICIÓN Y OPTIMIZACIÓN (plantilla)
-- 1. Ejecutar antes 05_carga_masiva_rendimiento.sql para tener volumen de datos.
-- 2. Activar el plan de ejecución real en SSMS (Ctrl + M).
-- =============================================================================
/*
SET STATISTICS IO, TIME ON;

-- (a) ANTES: ejecutar la consulta elegida y anotar lecturas lógicas, tiempo de CPU
--     y si el plan usa Scan o Seek.

-- (b) Proponer un índice según el plan, por ejemplo:
-- CREATE NONCLUSTERED INDEX IX_Kardex_Insumo_Tipo
--     ON dbo.Kardex_Inventario (id_insumo, tipo_movimiento) INCLUDE (cantidad);

-- (c) DESPUÉS: volver a ejecutar la misma consulta y comparar.

SET STATISTICS IO, TIME OFF;
*/
