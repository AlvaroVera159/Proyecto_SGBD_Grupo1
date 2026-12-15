-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- ARCHIVO:  04_consultas/mauricio.sql
-- INTEGRANTE: Mauricio
-- ÁREA: Agrícola, inventario, labores y siniestros
-- CONTENIDO:
--   Consulta 6. Control de stock y alertas de reposición (RF-02)
--   Consulta 7. Trazabilidad y costo de insumos por parcela y ciclo (RF-01, RF-02)
--   Consulta 8. Productividad laboral y cumplimiento de planificación (RF-08)
--   Consulta 9. Pérdidas por siniestro por cultivo y temporada (RF-12)
--   Consulta 10. Costo por hectárea recorriendo parcelas (RF-01, RF-02)
--   Medición y optimización de la consulta 6 (índice propuesto)
-- PRERREQUISITO: scripts 01, 02 y 03 ejecutados
-- =============================================================================

USE AgriTechDB;
GO

-- -----------------------------------------------------------------------------
-- Consulta 6: Control de stock actual y alertas de reposición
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
-- Consulta 7: Trazabilidad y costo de insumos aplicados por parcela y ciclo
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
-- Consulta 8: Productividad laboral y cumplimiento de la planificación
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


-- -----------------------------------------------------------------------------
-- Consulta 9: Pérdidas por siniestro por cultivo y temporada
-- Procedimiento de reporte: agrupa las afectaciones de siniestro con ciclo de
-- cultivo por temporada (año), cultivo y tipo de siniestro. El HAVING con
-- subconsulta deja solo los grupos cuya pérdida total supera la pérdida
-- promedio por afectación de la empresa en el rango de fechas. Manejo de
-- errores con TRY...CATCH y THROW.
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Reporte_Perdidas_Siniestro
    @id_empresa   INT,
    @fecha_inicio DATE,
    @fecha_fin    DATE
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @fecha_inicio IS NULL OR @fecha_fin IS NULL
            THROW 52000, 'Debe indicar la fecha de inicio y la fecha de fin.', 1;

        IF @fecha_inicio > @fecha_fin
            THROW 52001, 'La fecha de inicio no puede ser mayor que la fecha de fin.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 52002, 'La empresa indicada no existe.', 1;

        SELECT YEAR(es.fecha_inicio)    AS temporada,
               ec.nombre_cultivo        AS cultivo,
               ts.nombre_siniestro      AS tipo_siniestro,
               COUNT(*)                 AS afectaciones,
               SUM(af.perdida_estimada) AS perdida_total
        FROM dbo.Afectacion_Siniestro af
        INNER JOIN dbo.Evento_Siniestro es ON af.id_evento_siniestro = es.id_evento_siniestro
        INNER JOIN dbo.Tipo_Siniestro ts   ON es.id_tipo_siniestro   = ts.id_tipo_siniestro
        INNER JOIN dbo.Ciclo_Siembra cs    ON af.id_ciclo_siembra    = cs.id_ciclo_siembra
        INNER JOIN dbo.Especie_Cultivo ec  ON cs.id_especie_cultivo  = ec.id_especie_cultivo
        WHERE es.id_empresa = @id_empresa
          AND es.fecha_inicio BETWEEN @fecha_inicio AND @fecha_fin
        GROUP BY YEAR(es.fecha_inicio), ec.nombre_cultivo, ts.nombre_siniestro
        HAVING SUM(af.perdida_estimada) > (
                   SELECT AVG(af2.perdida_estimada)
                   FROM dbo.Afectacion_Siniestro af2
                   INNER JOIN dbo.Evento_Siniestro es2 ON af2.id_evento_siniestro = es2.id_evento_siniestro
                   WHERE es2.id_empresa = @id_empresa
                     AND es2.fecha_inicio BETWEEN @fecha_inicio AND @fecha_fin
               )
        ORDER BY temporada, perdida_total DESC;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
GO

-- Empresa 1: devuelve el siniestro por plaga que supera el promedio
EXEC dbo.sp_Reporte_Perdidas_Siniestro @id_empresa = 1, @fecha_inicio = '2026-01-01', @fecha_fin = '2026-12-31';
GO
-- Otro ejemplo (empresa 3: devuelve la helada que destruyó el cultivo de papa):
-- EXEC dbo.sp_Reporte_Perdidas_Siniestro @id_empresa = 3, @fecha_inicio = '2026-01-01', @fecha_fin = '2026-12-31';

-- Nota: la empresa 2 no devuelve filas porque su única afectación (sequía, evento 1)
-- se registró a nivel de parcela (Afectacion_Siniestro.id_ciclo_siembra es NULL) y la
-- consulta agrupa por cultivo con INNER JOIN a Ciclo_Siembra. Esa pérdida sí entra en
-- el promedio de la subconsulta del HAVING.

-- -----------------------------------------------------------------------------
-- Consulta 10: Costo por hectárea recorriendo parcelas
-- Procedimiento con CURSOR: recorre las parcelas de la empresa, suma el costo
-- de los insumos aplicados en todos sus ciclos de siembra y calcula el costo
-- por hectárea. Con IF...ELSE clasifica cada parcela como "sin costos",
-- "costo normal" o "costo alto" según el umbral recibido. Manejo de errores
-- con TRY...CATCH y THROW.
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Costo_Hectarea_Parcelas
    @id_empresa INT,
    @umbral_ha  DECIMAL(12,2) = 2500.00
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @id_parcela       INT,
            @nombre_parcela   VARCHAR(100),
            @tamano_hectareas DECIMAL(10,2),
            @costo_total      DECIMAL(12,2),
            @costo_por_hectarea DECIMAL(12,2),
            @clasificacion    VARCHAR(30);

    DECLARE @resultado TABLE (
        parcela            VARCHAR(100),
        hectareas          DECIMAL(10,2),
        costo_total        DECIMAL(12,2),
        costo_por_hectarea DECIMAL(12,2),
        clasificacion      VARCHAR(30)
    );

    DECLARE cur_parcelas CURSOR LOCAL FAST_FORWARD FOR
        SELECT id_parcela, nombre_parcela, tamano_hectareas
        FROM dbo.Parcela
        WHERE id_empresa = @id_empresa
        ORDER BY nombre_parcela;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 52010, 'La empresa indicada no existe.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Parcela WHERE id_empresa = @id_empresa)
            THROW 52011, 'La empresa no tiene parcelas registradas.', 1;

        IF @umbral_ha < 0
            THROW 52012, 'El umbral por hectárea no puede ser negativo.', 1;

        OPEN cur_parcelas;
        FETCH NEXT FROM cur_parcelas INTO @id_parcela, @nombre_parcela, @tamano_hectareas;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @costo_total = ISNULL(SUM(ai.dosis_aplicada * ISNULL(k.costo_unitario, 0)), 0)
            FROM dbo.Ciclo_Siembra cs
            LEFT JOIN dbo.Aplicacion_Insumo ai ON ai.id_ciclo_siembra = cs.id_ciclo_siembra
            LEFT JOIN dbo.Kardex_Inventario k  ON k.id_kardex = ai.id_kardex
            WHERE cs.id_parcela = @id_parcela;

            IF @costo_total = 0
            BEGIN
                SET @costo_por_hectarea = 0;
                SET @clasificacion = 'Sin costos registrados';
            END
            ELSE
            BEGIN
                SET @costo_por_hectarea = CAST(@costo_total / NULLIF(@tamano_hectareas, 0) AS DECIMAL(12,2));

                IF @costo_por_hectarea > @umbral_ha
                    SET @clasificacion = 'Costo por hectárea alto';
                ELSE
                    SET @clasificacion = 'Costo por hectárea normal';
            END

            INSERT INTO @resultado (parcela, hectareas, costo_total, costo_por_hectarea, clasificacion)
            VALUES (@nombre_parcela, @tamano_hectareas, @costo_total, @costo_por_hectarea, @clasificacion);

            FETCH NEXT FROM cur_parcelas INTO @id_parcela, @nombre_parcela, @tamano_hectareas;
        END

        CLOSE cur_parcelas;
        DEALLOCATE cur_parcelas;

        SELECT parcela, hectareas, costo_total, costo_por_hectarea, clasificacion
        FROM @resultado
        ORDER BY costo_por_hectarea DESC;
    END TRY
    BEGIN CATCH
        IF CURSOR_STATUS('local', 'cur_parcelas') >= 0 CLOSE cur_parcelas;
        IF CURSOR_STATUS('local', 'cur_parcelas') >= -1 DEALLOCATE cur_parcelas;
        THROW;
    END CATCH;
END;
GO

-- Empresa 1, con el umbral por defecto (S/ 2500/ha)
EXEC dbo.sp_Costo_Hectarea_Parcelas @id_empresa = 1;
GO
-- Otro ejemplo:
-- EXEC dbo.sp_Costo_Hectarea_Parcelas @id_empresa = 3, @umbral_ha = 2000;   -- umbral personalizado

-- =============================================================================
-- MEDICIÓN Y OPTIMIZACIÓN (Consulta 6 · Control de stock actual)
-- 1. Ejecutar antes sqlserver/05_carga_masiva.sql, que crea la base AgriTechDB_Masiva.
-- 2. Activar el plan de ejecución real en SSMS (Ctrl + M).
-- 3. Ejecutar la consulta 6 con SET STATISTICS IO, TIME ON y anotar las lecturas
--    lógicas, el tiempo de CPU, el tiempo transcurrido y si el plan usa
--    Index Scan o Index Seek.
-- 4. Crear el índice propuesto, repetir la medición y comparar.
-- 5. Anotar lo que realmente muestre SSMS: si tras crear el índice el plan sigue
--    usando Index Scan (por el volumen real de la tabla, la selectividad o porque
--    el índice no cubre la consulta), se registra tal cual y se explica el motivo.
-- =============================================================================
/*
USE AgriTechDB_Masiva;
SET STATISTICS IO, TIME ON;

-- (a) ANTES: ejecutar la consulta 6 de este archivo y anotar las métricas.

-- (b) Índice propuesto: acelera el JOIN y la agregación sobre Kardex_Inventario
--     (id_insumo y tipo_movimiento son las columnas de unión/agrupación y
--     cantidad se lee en el INCLUDE para cubrir la consulta).
CREATE NONCLUSTERED INDEX IX_Kardex_Insumo_Tipo
    ON dbo.Kardex_Inventario (id_insumo, tipo_movimiento) INCLUDE (cantidad);

-- (c) DESPUÉS: volver a ejecutar la consulta 6 y comparar lecturas lógicas,
--     tiempo de CPU, tiempo transcurrido y operador del plan (Scan vs. Seek).

SET STATISTICS IO, TIME OFF;

-- AgriTechDB conserva los datos de prueba; no hace falta volver a cargarlos.
*/

-- =============================================================================
-- COMPARATIVA SQL SERVER VS MONGODB (sección 4.4.3)
-- Pérdida total por tipo de siniestro en parcelas
-- 1. Ejecutar antes sqlserver/05_carga_masiva.sql, que crea la base AgriTechDB_Masiva.
-- 2. Seleccionar solo lo que está entre los símbolos de comentario y ejecutarlo
--    6 veces. Descartar la primera y anotar la mediana del tiempo transcurrido.
-- =============================================================================
/*
USE AgriTechDB_Masiva;
SET STATISTICS TIME ON;

-- Solo afectaciones de parcelas o ciclos de siembra: la bitácora de campo
-- no registra las de lotes de animales.
SELECT t.nombre_siniestro                          AS tipo,
       COUNT(*)                                    AS siniestros,
       SUM(a.perdida_estimada)                     AS perdida_total,
       CAST(AVG(a.porcentaje_dano) AS DECIMAL(5,1)) AS dano_promedio
FROM dbo.Afectacion_Siniestro a
INNER JOIN dbo.Evento_Siniestro e ON e.id_evento_siniestro = a.id_evento_siniestro
INNER JOIN dbo.Tipo_Siniestro t   ON t.id_tipo_siniestro = e.id_tipo_siniestro
WHERE a.id_parcela IS NOT NULL
   OR a.id_ciclo_siembra IS NOT NULL
GROUP BY t.nombre_siniestro
ORDER BY perdida_total DESC;

SET STATISTICS TIME OFF;
*/
