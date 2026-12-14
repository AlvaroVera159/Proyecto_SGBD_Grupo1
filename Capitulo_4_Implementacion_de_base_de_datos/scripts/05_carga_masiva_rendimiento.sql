-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- MOTOR:    Microsoft SQL Server (T-SQL)
-- ARCHIVO:  05_carga_masiva_rendimiento.sql
-- DESCRIPCIÓN: Carga masiva OPCIONAL para medir y optimizar consultas
--   (SET STATISTICS IO/TIME y plan de ejecución). Con pocas filas el
--   optimizador siempre hace Scan y no se aprecia el efecto de un índice.
--
--   Volumen aproximado que agrega:
--     Animal 20 000 · Control_Peso 100 000 · Empadre 5 000 · Parto ~4 500
--     Registro_Labor 100 000 · Kardex_Inventario 40 000
--     Consumo_Alimentacion 50 000 · Incidencia 20 000
--     Evento_Siniestro 3 000 · Afectacion_Siniestro 3 000
--     Venta 20 000 · Detalle_Venta 20 000
--
-- USO: ejecutar DESPUÉS de tomar las capturas de 03_carga_datos_agritech.sql,
--      porque cambia los totales de las consultas. Para volver a los datos
--      de prueba, ejecutar de nuevo 01, 02 y 03. Tarda menos de 1 minuto.
--      Si falla a medias, volver a ejecutar 01, 02 y 03 antes de repetirlo.
--      En equipos con poca RAM libre puede tardar varios minutos.
-- =============================================================================

USE AgriTechDB;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO

DECLARE @alerta_inicial INT = ISNULL((SELECT MAX(id_alerta) FROM dbo.Alerta), 0);

-- Tabla de números 1..100 000
DROP TABLE IF EXISTS #n;
SELECT TOP (100000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
INTO #n
FROM sys.all_objects a CROSS JOIN sys.all_objects b;
CREATE UNIQUE CLUSTERED INDEX IX_n ON #n (n);

-- -----------------------------------------------------------------------------
-- 1. Ganadería (Granja San Isidro, empresa 2)
-- -----------------------------------------------------------------------------
RAISERROR('1. Ganadería (Granja San Isidro, empresa 2)...', 0, 1) WITH NOWAIT;
INSERT INTO dbo.Corral (id_empresa, nombre_corral, tipo_corral, capacidad_maxima, ubicacion)
VALUES (2, 'Galpón Experimental', 'Galpón', 50000, 'Pabellón 3');
DECLARE @corral INT = SCOPE_IDENTITY();

INSERT INTO dbo.Animal (id_empresa, id_raza, id_corral, codigo_arete, sexo, fecha_nacimiento, proposito)
SELECT 2,
       CASE WHEN n % 2 = 0 THEN 3 ELSE 5 END,
       @corral,
       CONCAT('CUY-M', RIGHT(CONCAT('00000', n), 5)),
       CASE WHEN n % 2 = 0 THEN 'F' ELSE 'M' END,
       DATEADD(DAY, n % 700, '2024-01-01'),
       CASE WHEN n % 5 = 0 THEN 'Pie de cría' ELSE 'Carne' END
FROM #n WHERE n <= 20000;

DROP TABLE IF EXISTS #machos, #hembras;
SELECT id_animal, ROW_NUMBER() OVER (ORDER BY id_animal) AS rn INTO #machos
FROM dbo.Animal WHERE id_corral = @corral AND sexo = 'M';
SELECT id_animal, ROW_NUMBER() OVER (ORDER BY id_animal) AS rn INTO #hembras
FROM dbo.Animal WHERE id_corral = @corral AND sexo = 'F';

-- 5 pesajes por animal, uno cada 30 días (un solo pesaje por animal y fecha)
INSERT INTO dbo.Control_Peso (id_animal, fecha_pesaje, peso_registrado, unidad_medida)
SELECT m.id_animal,
       DATEADD(DAY, 30 * ((x.n - 1) / 20000) + m.rn % 30, '2025-01-01'),
       CAST(0.30 + 0.12 * ((x.n - 1) / 20000) + (ABS(CHECKSUM(NEWID())) % 20) / 100.0 AS DECIMAL(10,2)),
       'kg'
FROM #n x
JOIN (SELECT id_animal, ROW_NUMBER() OVER (ORDER BY id_animal) AS rn
      FROM dbo.Animal WHERE id_corral = @corral) m
  ON m.rn = ((x.n - 1) % 20000) + 1;

INSERT INTO dbo.Empadre (id_padre, id_madre, id_trabajador, fecha_empadre, tipo_empadre)
SELECT ma.id_animal, h.id_animal, 5,
       DATEADD(DAY, x.n % 300, '2026-01-01'),
       'Monta natural'
FROM #n x
JOIN #hembras h ON h.rn = x.n
JOIN #machos ma ON ma.rn = ((x.n * 7) % 10000) + 1
WHERE x.n <= 5000;

INSERT INTO dbo.Parto (id_empadre, fecha_parto_real, crias_vivas, crias_muertas, peso_camada_total)
SELECT e.id_empadre,
       DATEADD(DAY, 68, e.fecha_empadre),
       1 + ABS(CHECKSUM(NEWID())) % 4,
       ABS(CHECKSUM(NEWID())) % 2,
       CAST(0.10 + (ABS(CHECKSUM(NEWID())) % 50) / 100.0 AS DECIMAL(10,2))
FROM dbo.Empadre e
JOIN #hembras h ON h.id_animal = e.id_madre
WHERE e.fecha_empadre <= '2026-09-30';

-- -----------------------------------------------------------------------------
-- 2. Labores e inventario (Fundo AgroProyectados, empresa 1)
-- -----------------------------------------------------------------------------
RAISERROR('2. Labores e inventario (Fundo AgroProyectados, empresa 1)...', 0, 1) WITH NOWAIT;
INSERT INTO dbo.Registro_Labor (id_trabajador, id_tipo_labor, fecha_labor, horas_invertidas, observaciones)
SELECT CASE WHEN n % 2 = 0 THEN 2 ELSE 4 END,
       1 + n % 4,
       DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 700, '2025-01-01'),
       CAST(1 + (ABS(CHECKSUM(NEWID())) % 70) / 10.0 AS DECIMAL(5,2)),
       'Carga masiva'
FROM #n WHERE n <= 100000;

-- Primero las entradas y luego las salidas, para que el stock nunca sea negativo
INSERT INTO dbo.Kardex_Inventario (id_insumo, id_trabajador, tipo_movimiento, cantidad, fecha_movimiento, costo_unitario, observaciones)
SELECT CHOOSE(1 + n % 6, 1, 2, 3, 4, 5, 10), 1, 'ENTRADA',
       50 + ABS(CHECKSUM(NEWID())) % 100,
       DATEADD(MINUTE, ABS(CHECKSUM(NEWID())) % 1000000, '2025-01-01'),
       CAST(1 + (ABS(CHECKSUM(NEWID())) % 2000) / 10.0 AS DECIMAL(12,2)),
       'Carga masiva'
FROM #n WHERE n <= 20000;

INSERT INTO dbo.Kardex_Inventario (id_insumo, id_trabajador, tipo_movimiento, cantidad, fecha_movimiento, costo_unitario, observaciones)
SELECT CHOOSE(1 + n % 6, 1, 2, 3, 4, 5, 10), 2,
       CASE WHEN n % 20 = 0 THEN 'MERMA' ELSE 'SALIDA' END,
       1 + ABS(CHECKSUM(NEWID())) % 10,
       DATEADD(MINUTE, ABS(CHECKSUM(NEWID())) % 1000000, '2025-01-01'),
       NULL,
       'Carga masiva'
FROM #n WHERE n <= 20000;

INSERT INTO dbo.Consumo_Alimentacion (id_racion, id_lote_animal, fecha_consumo, cantidad_asignada, unidad_medida, observaciones)
SELECT 2, 1 + n % 3,
       DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 700, '2025-01-01'),
       CAST(5 + (ABS(CHECKSUM(NEWID())) % 70) / 10.0 AS DECIMAL(10,2)),
       'kg', 'Carga masiva'
FROM #n WHERE n <= 50000;

-- -----------------------------------------------------------------------------
-- 3. Incidencias y siniestros (empresa 1)
-- -----------------------------------------------------------------------------
RAISERROR('3. Incidencias y siniestros (empresa 1)...', 0, 1) WITH NOWAIT;
INSERT INTO dbo.Incidencia (id_empresa, id_tipo_incidencia, id_trabajador_reporta, id_trabajador_responsable,
                            fecha_reporte, fecha_cierre, prioridad, descripcion, solucion, estado)
SELECT 1, 1 + n % 3,
       CASE WHEN n % 2 = 0 THEN 2 ELSE 4 END, 1,
       f.fecha,
       CASE WHEN n % 10 <> 0 THEN DATEADD(HOUR, 1 + ABS(CHECKSUM(NEWID())) % 96, f.fecha) END,
       CHOOSE(1 + n % 4, 'Baja', 'Media', 'Alta', 'Crítica'),
       CONCAT('Incidencia de prueba ', n),
       CASE WHEN n % 10 <> 0 THEN 'Atendida (carga masiva)' END,
       CASE WHEN n % 10 <> 0 THEN 'Cerrada' ELSE 'Abierta' END
FROM #n
CROSS APPLY (SELECT DATEADD(MINUTE, ABS(CHECKSUM(NEWID())) % 1000000, CAST('2025-01-01' AS DATETIME2(0))) AS fecha) f
WHERE n <= 20000;

DROP TABLE IF EXISTS #eventos;
CREATE TABLE #eventos (id_evento_siniestro INT PRIMARY KEY);

INSERT INTO dbo.Evento_Siniestro (id_empresa, id_tipo_siniestro, id_trabajador_reporta, fecha_inicio, fecha_fin, severidad, descripcion, estado)
OUTPUT inserted.id_evento_siniestro INTO #eventos
SELECT 1, 1 + n % 9, 2,
       DATEADD(DAY, n % 3000, '2018-01-01'),
       DATEADD(DAY, n % 3000 + 1 + n % 10, '2018-01-01'),
       CHOOSE(1 + n % 4, 'Leve', 'Moderada', 'Grave', 'Catastrófica'),
       CONCAT('Siniestro de prueba ', n),
       'Finalizado'
FROM #n WHERE n <= 3000;

INSERT INTO dbo.Afectacion_Siniestro (id_evento_siniestro, id_parcela, porcentaje_dano, perdida_estimada, observaciones)
SELECT e.id_evento_siniestro,
       1 + e.id_evento_siniestro % 3,
       5 + ABS(CHECKSUM(NEWID())) % 76,
       100 + ABS(CHECKSUM(NEWID())) % 4900,
       'Carga masiva'
FROM #eventos e;

-- -----------------------------------------------------------------------------
-- 4. Ventas de cosecha (empresa 1)
-- -----------------------------------------------------------------------------
RAISERROR('4. Ventas de cosecha (empresa 1)...', 0, 1) WITH NOWAIT;
INSERT INTO dbo.Ciclo_Siembra (id_parcela, id_especie_cultivo, fecha_inicio, fecha_fin_esperada, fecha_fin_real, area_sembrada, estado, observaciones)
VALUES (3, 1, '2025-01-10', '2025-04-30', '2025-04-28', 1.50, 'Finalizado', 'Ciclo para carga masiva');
DECLARE @ciclo INT = SCOPE_IDENTITY();

INSERT INTO dbo.Cosecha (id_ciclo_siembra, fecha_cosecha, cantidad_obtenida, unidad_medida, calidad, observaciones)
VALUES (@ciclo, '2025-04-28', 9000000.00, 'kg', 'Primera', 'Cosecha para carga masiva');
DECLARE @cosecha INT = SCOPE_IDENTITY();

DROP TABLE IF EXISTS #ventas;
CREATE TABLE #ventas (id_venta INT PRIMARY KEY);

INSERT INTO dbo.Venta (id_empresa, id_cliente, id_usuario, fecha_venta, tipo_comprobante, numero_comprobante, estado)
OUTPUT inserted.id_venta INTO #ventas
SELECT 1, 1 + n % 3, 1,
       DATEADD(MINUTE, ABS(CHECKSUM(NEWID())) % 1000000, CAST('2025-05-01' AS DATETIME2(0))),
       'Factura',
       CONCAT('F900-', RIGHT(CONCAT('000000', n), 6)),
       CASE WHEN n % 10 = 0 THEN 'Pendiente' ELSE 'Pagado' END
FROM #n WHERE n <= 20000;

INSERT INTO dbo.Detalle_Venta (id_venta, id_cosecha, cantidad, precio_unitario)
SELECT v.id_venta, @cosecha,
       10 + ABS(CHECKSUM(NEWID())) % 390,
       CAST(0.30 + (ABS(CHECKSUM(NEWID())) % 21) / 100.0 AS DECIMAL(10,2))
FROM #ventas v;

-- -----------------------------------------------------------------------------
-- 5. Las alertas generadas por la carga masiva se marcan como atendidas
--    para no alterar el reporte diario de los datos de prueba.
-- -----------------------------------------------------------------------------
UPDATE a
SET atendida = 1,
    fecha_atencion = SYSDATETIME(),
    id_usuario_atiende = CASE a.id_empresa WHEN 1 THEN 1 WHEN 2 THEN 4 ELSE 5 END
FROM dbo.Alerta a
WHERE a.id_alerta > @alerta_inicial;

-- Actualizar estadísticas para que los planes reflejen el nuevo volumen
EXEC sp_updatestats;

SELECT t.name AS tabla, SUM(p.rows) AS filas
FROM sys.tables t
JOIN sys.partitions p ON p.object_id = t.object_id AND p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY filas DESC;
GO
