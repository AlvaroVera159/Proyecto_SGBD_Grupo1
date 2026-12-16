-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- ARCHIVO:  04_consultas/renzo.sql
-- INTEGRANTE: Renzo
-- ÁREA: Sanidad, alimentación e incidencias
-- CONTENIDO:
--   Consulta 11. Historial clínico y tratamientos sanitarios (RF-06)
--   Consulta 12. Desviación de consumo frente a la ración recomendada (RF-07)
--   Plantillas de las consultas nuevas y de la medición de rendimiento
-- PRERREQUISITO: scripts 01, 02 y 03 ejecutados
-- =============================================================================

USE AgriTechDB;
GO

-- -----------------------------------------------------------------------------
-- Consulta 11: Historial clínico y tratamientos sanitarios
-- Incluye diagnósticos individuales y brotes en lotes. El medicamento y la
-- dosis se obtienen del inventario: Tratamiento -> Aplicacion_Insumo ->
-- Kardex_Inventario -> Insumo (ya no se guardan como texto en el tratamiento).
-- -----------------------------------------------------------------------------
DECLARE @id_empresa INT = 1;

SELECT COALESCE(a.codigo_arete, la.codigo_lote)           AS animal_o_lote,
       CASE WHEN d.id_animal IS NOT NULL THEN 'Individual' ELSE 'Lote' END AS tipo,
       d.cantidad_afectada,
       ea.nombre_especie,
       enf.nombre_enfermedad,
       enf.gravedad,
       d.fecha_diagnostico,
       d.resultado,
       ts.tipo_tratamiento,
       ts.cantidad_tratada,
       i.nombre_insumo                                    AS medicamento,
       ai.dosis_aplicada,
       i.unidad_medida,
       ts.fecha_aplicacion,
       CONCAT(t.nombres, ' ', t.apellidos)                AS veterinario_responsable
FROM dbo.Diagnostico d
LEFT  JOIN dbo.Animal a                 ON d.id_animal = a.id_animal
LEFT  JOIN dbo.Lote_Animal la           ON d.id_lote_animal = la.id_lote_animal
INNER JOIN dbo.Enfermedad enf           ON d.id_enfermedad = enf.id_enfermedad
INNER JOIN dbo.Especie_Animal ea        ON enf.id_especie_animal = ea.id_especie_animal
INNER JOIN dbo.Trabajador t             ON d.id_trabajador = t.id_trabajador
LEFT  JOIN dbo.Tratamiento_Sanitario ts ON d.id_diagnostico = ts.id_diagnostico
LEFT  JOIN dbo.Aplicacion_Insumo ai     ON ts.id_tratamiento = ai.id_tratamiento
LEFT  JOIN dbo.Kardex_Inventario k      ON ai.id_kardex = k.id_kardex
LEFT  JOIN dbo.Insumo i                 ON k.id_insumo = i.id_insumo
WHERE COALESCE(a.id_empresa, la.id_empresa) = @id_empresa
  AND d.estado = 1
ORDER BY d.fecha_diagnostico DESC;
GO

-- -----------------------------------------------------------------------------
-- Consulta 12: Desviación del consumo de alimento frente a la ración recomendada
-- La ración recomendada es por animal y por día; para un lote se multiplica
-- por los animales que tenía el lote ESE día (cantidad actual + salidas
-- registradas después de la fecha) y para un corral por su ocupación actual.
-- Todo se expresa en kg para comparar cantidades en g y kg.
-- -----------------------------------------------------------------------------
DECLARE @id_empresa INT = 1;

WITH Consumo AS (
    SELECT ca.fecha_consumo,
           COALESCE(a.codigo_arete, la.codigo_lote, c.nombre_corral) AS destino_alimentacion,
           rd.nombre_racion,
           rd.etapa_destino,
           CASE WHEN ca.id_animal IS NOT NULL      THEN 1
                WHEN ca.id_lote_animal IS NOT NULL
                    THEN la.cantidad_actual
                         + ISNULL((SELECT SUM(ml.cantidad)
                                   FROM dbo.Movimiento_Lote ml
                                   WHERE ml.id_lote_animal = la.id_lote_animal
                                     AND ml.tipo_movimiento <> 'Traslado'
                                     AND ml.fecha_movimiento > ca.fecha_consumo), 0)
                ELSE dbo.fn_Ocupacion_Corral(ca.id_corral)
           END AS animales,
           rd.cantidad_diaria_recomendada / CASE rd.unidad_medida WHEN 'g' THEN 1000.0 ELSE 1 END AS recomendado_kg_animal,
           ca.cantidad_asignada / CASE ca.unidad_medida WHEN 'g' THEN 1000.0 ELSE 1 END          AS suministrado_kg
    FROM dbo.Consumo_Alimentacion ca
    INNER JOIN dbo.Racion_Dieta rd ON ca.id_racion = rd.id_racion
    LEFT  JOIN dbo.Animal a        ON ca.id_animal = a.id_animal
    LEFT  JOIN dbo.Lote_Animal la  ON ca.id_lote_animal = la.id_lote_animal
    LEFT  JOIN dbo.Corral c        ON ca.id_corral = c.id_corral
    WHERE COALESCE(a.id_empresa, la.id_empresa, c.id_empresa) = @id_empresa
)
SELECT fecha_consumo,
       destino_alimentacion,
       nombre_racion,
       etapa_destino,
       animales,
       CAST(recomendado_kg_animal * animales AS DECIMAL(12,3))                   AS recomendado_kg,
       CAST(suministrado_kg AS DECIMAL(12,3))                                    AS suministrado_kg,
       CAST(suministrado_kg - recomendado_kg_animal * animales AS DECIMAL(12,3)) AS variacion_kg
FROM Consumo
ORDER BY fecha_consumo DESC, destino_alimentacion;
GO

-- =============================================================================
-- CONSULTAS NUEVAS
-- Rango de códigos de error de este archivo: 53000 - 53099
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Consulta 13 (nueva): Brotes por poza o lote
-- Procedimiento de reporte con HAVING, subconsulta y TRY...CATCH.
-- Lista los lotes y corrales/pozas con diagnósticos positivos cuyo total de
-- animales afectados es mayor o igual al promedio de afectados por brote en la
-- empresa dentro del rango de fechas indicado.
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Reporte_Brotes
    @id_empresa   INT,
    @fecha_inicio DATE,
    @fecha_fin    DATE
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @fecha_inicio IS NULL OR @fecha_fin IS NULL
            THROW 53000, 'Debe indicar la fecha de inicio y la fecha de fin.', 1;

        IF @fecha_inicio > @fecha_fin
            THROW 53001, 'La fecha de inicio no puede ser mayor que la fecha de fin.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 53002, 'La empresa indicada no existe.', 1;

        SELECT c.nombre_corral                              AS poza_o_corral,
               c.tipo_corral,
               l.codigo_lote,
               en.nombre_enfermedad,
               en.gravedad,
               COUNT(*)                                     AS total_brotes,
               SUM(d.cantidad_afectada)                     AS total_afectados,
               MAX(d.fecha_diagnostico)                     AS ultimo_brote
        FROM dbo.Diagnostico d
        INNER JOIN dbo.Lote_Animal l  ON l.id_lote_animal = d.id_lote_animal
        INNER JOIN dbo.Corral c       ON c.id_corral = l.id_corral
        INNER JOIN dbo.Enfermedad en  ON en.id_enfermedad = d.id_enfermedad
        WHERE l.id_empresa = @id_empresa
          AND d.id_lote_animal IS NOT NULL
          AND d.resultado = 'Positivo'
          AND d.estado = 1
          AND CAST(d.fecha_diagnostico AS DATE) BETWEEN @fecha_inicio AND @fecha_fin
        GROUP BY c.id_corral, c.nombre_corral, c.tipo_corral,
                 l.id_lote_animal, l.codigo_lote,
                 en.nombre_enfermedad, en.gravedad
        HAVING SUM(d.cantidad_afectada) >= (
                   SELECT AVG(CAST(sub.afectados AS DECIMAL(10,2)))
                   FROM (
                       SELECT SUM(d2.cantidad_afectada) AS afectados
                       FROM dbo.Diagnostico d2
                       INNER JOIN dbo.Lote_Animal l2 ON l2.id_lote_animal = d2.id_lote_animal
                       WHERE l2.id_empresa = @id_empresa
                         AND d2.id_lote_animal IS NOT NULL
                         AND d2.resultado = 'Positivo'
                         AND d2.estado = 1
                         AND CAST(d2.fecha_diagnostico AS DATE) BETWEEN @fecha_inicio AND @fecha_fin
                       GROUP BY d2.id_lote_animal, d2.id_enfermedad
                   ) sub
               )
        ORDER BY total_afectados DESC, total_brotes DESC;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
GO

EXEC dbo.sp_Reporte_Brotes @id_empresa = 1, @fecha_inicio = '2026-01-01', @fecha_fin = '2026-12-31';
GO
-- Prueba del manejo de errores (devuelve el error 53001):
-- EXEC dbo.sp_Reporte_Brotes @id_empresa = 1, @fecha_inicio = '2026-12-31', @fecha_fin = '2026-01-01';

-- -----------------------------------------------------------------------------
-- Consulta 14 (nueva): Costo sanitario por especie
-- Procedimiento con CURSOR, IF-ELSE y TRY...CATCH.
-- Recorre cada especie registrada y calcula la cantidad de tratamientos,
-- dosis aplicadas y costo total de insumos sanitarios para la empresa.
-- Con IF...ELSE clasifica el nivel de gasto sanitario de la especie.
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Costo_Sanitario_Especie
    @id_empresa INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @id_especie    INT,
            @especie       VARCHAR(100),
            @tratamientos  INT,
            @dosis_totales DECIMAL(12,2),
            @costo_total   DECIMAL(12,2),
            @nivel_gasto   VARCHAR(30);

    DECLARE @resultado TABLE (
        especie        VARCHAR(100),
        tratamientos   INT,
        dosis_totales  DECIMAL(12,2),
        costo_total    DECIMAL(12,2),
        nivel_gasto    VARCHAR(30)
    );

    DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
        SELECT id_especie_animal, nombre_especie
        FROM dbo.Especie_Animal
        WHERE estado = 1;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 53003, 'La empresa indicada no existe.', 1;

        OPEN cur;
        FETCH NEXT FROM cur INTO @id_especie, @especie;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @tratamientos  = COUNT(DISTINCT ts.id_tratamiento),
                   @dosis_totales = ISNULL(SUM(ai.dosis_aplicada), 0),
                   @costo_total   = ISNULL(SUM(ai.dosis_aplicada * ISNULL(k.costo_unitario, 0)), 0)
            FROM dbo.Tratamiento_Sanitario ts
            LEFT  JOIN dbo.Animal a            ON a.id_animal = ts.id_animal
            LEFT  JOIN dbo.Lote_Animal l       ON l.id_lote_animal = ts.id_lote_animal
            INNER JOIN dbo.Raza r              ON r.id_raza = COALESCE(a.id_raza, l.id_raza)
            LEFT  JOIN dbo.Aplicacion_Insumo ai ON ai.id_tratamiento = ts.id_tratamiento
            LEFT  JOIN dbo.Kardex_Inventario k  ON k.id_kardex = ai.id_kardex
            WHERE COALESCE(a.id_empresa, l.id_empresa) = @id_empresa
              AND r.id_especie_animal = @id_especie
              AND ts.estado = 1;

            IF @tratamientos = 0
                SET @nivel_gasto = 'Sin tratamientos';
            ELSE IF @costo_total >= 500
                SET @nivel_gasto = 'Costo sanitario alto';
            ELSE
                SET @nivel_gasto = 'Costo sanitario normal';

            INSERT INTO @resultado (especie, tratamientos, dosis_totales, costo_total, nivel_gasto)
            VALUES (@especie, @tratamientos, @dosis_totales, @costo_total, @nivel_gasto);

            FETCH NEXT FROM cur INTO @id_especie, @especie;
        END;

        CLOSE cur;
        DEALLOCATE cur;

        SELECT especie,
               tratamientos,
               dosis_totales,
               costo_total,
               nivel_gasto
        FROM @resultado
        ORDER BY costo_total DESC, especie;
    END TRY
    BEGIN CATCH
        IF CURSOR_STATUS('local', 'cur') >= 0 CLOSE cur;
        IF CURSOR_STATUS('local', 'cur') >= -1 DEALLOCATE cur;
        THROW;
    END CATCH;
END;
GO

EXEC dbo.sp_Costo_Sanitario_Especie @id_empresa = 1;
GO

-- -----------------------------------------------------------------------------
-- Consulta 15 (nueva): Incidencias abiertas por responsable
-- Agrupa las incidencias no cerradas (Abierta o En atención) por trabajador
-- responsable, tipo de incidencia y prioridad, mostrando antigüedad.
-- -----------------------------------------------------------------------------
DECLARE @id_empresa INT = 1;

SELECT ISNULL(CONCAT(t.nombres, ' ', t.apellidos), 'Sin asignar') AS responsable,
       ti.nombre_incidencia,
       inc.prioridad,
       COUNT(*)                                                   AS total_pendientes,
       SUM(CASE WHEN inc.estado = 'Abierta' THEN 1 ELSE 0 END)    AS abiertas,
       SUM(CASE WHEN inc.estado = 'En atención' THEN 1 ELSE 0 END) AS en_atencion,
       MIN(inc.fecha_reporte)                                     AS reporte_mas_antiguo
FROM dbo.Incidencia inc
INNER JOIN dbo.Tipo_Incidencia ti ON ti.id_empresa = inc.id_empresa
                                 AND ti.id_tipo_incidencia = inc.id_tipo_incidencia
LEFT  JOIN dbo.Trabajador t       ON t.id_empresa = inc.id_empresa
                                 AND t.id_trabajador = inc.id_trabajador_responsable
WHERE inc.id_empresa = @id_empresa
  AND inc.estado <> 'Cerrada'
GROUP BY ISNULL(CONCAT(t.nombres, ' ', t.apellidos), 'Sin asignar'),
         ti.nombre_incidencia,
         inc.prioridad
ORDER BY total_pendientes DESC, reporte_mas_antiguo ASC;
GO

-- =============================================================================
-- MEDICIÓN Y OPTIMIZACIÓN (sección 4.4.1 E)
-- 1. Ejecutar antes sqlserver/05_carga_masiva.sql, que crea la base AgriTechDB_Masiva.
-- 2. Activar el plan de ejecución real en SSMS (Ctrl + M).
-- =============================================================================
/*
USE AgriTechDB_Masiva;
SET STATISTICS IO, TIME ON;

-- (a) ANTES: ejecutar la Consulta 15 y anotar lecturas lógicas, tiempo de CPU
--     y si el plan usa Scan o Seek sobre dbo.Incidencia.
SELECT ISNULL(CONCAT(t.nombres, ' ', t.apellidos), 'Sin asignar') AS responsable,
       ti.nombre_incidencia,
       inc.prioridad,
       COUNT(*)                                                   AS total_pendientes,
       SUM(CASE WHEN inc.estado = 'Abierta' THEN 1 ELSE 0 END)    AS abiertas,
       SUM(CASE WHEN inc.estado = 'En atención' THEN 1 ELSE 0 END) AS en_atencion,
       MIN(inc.fecha_reporte)                                     AS reporte_mas_antiguo
FROM dbo.Incidencia inc
INNER JOIN dbo.Tipo_Incidencia ti ON ti.id_empresa = inc.id_empresa
                                 AND ti.id_tipo_incidencia = inc.id_tipo_incidencia
LEFT  JOIN dbo.Trabajador t       ON t.id_empresa = inc.id_empresa
                                 AND t.id_trabajador = inc.id_trabajador_responsable
WHERE inc.id_empresa = 1
  AND inc.estado <> 'Cerrada'
GROUP BY ISNULL(CONCAT(t.nombres, ' ', t.apellidos), 'Sin asignar'),
         ti.nombre_incidencia,
         inc.prioridad
ORDER BY total_pendientes DESC, reporte_mas_antiguo ASC;

-- (b) Índice cubriente propuesto para filtrar por empresa y estado sin Key Lookup:
CREATE NONCLUSTERED INDEX IX_Incidencia_Empresa_Estado
    ON dbo.Incidencia (id_empresa, estado)
    INCLUDE (id_tipo_incidencia, id_trabajador_responsable, prioridad, fecha_reporte);

-- (c) DESPUÉS: volver a ejecutar la misma consulta y comparar.
SELECT ISNULL(CONCAT(t.nombres, ' ', t.apellidos), 'Sin asignar') AS responsable,
       ti.nombre_incidencia,
       inc.prioridad,
       COUNT(*)                                                   AS total_pendientes,
       SUM(CASE WHEN inc.estado = 'Abierta' THEN 1 ELSE 0 END)    AS abiertas,
       SUM(CASE WHEN inc.estado = 'En atención' THEN 1 ELSE 0 END) AS en_atencion,
       MIN(inc.fecha_reporte)                                     AS reporte_mas_antiguo
FROM dbo.Incidencia inc
INNER JOIN dbo.Tipo_Incidencia ti ON ti.id_empresa = inc.id_empresa
                                 AND ti.id_tipo_incidencia = inc.id_tipo_incidencia
LEFT  JOIN dbo.Trabajador t       ON t.id_empresa = inc.id_empresa
                                 AND t.id_trabajador = inc.id_trabajador_responsable
WHERE inc.id_empresa = 1
  AND inc.estado <> 'Cerrada'
GROUP BY ISNULL(CONCAT(t.nombres, ' ', t.apellidos), 'Sin asignar'),
         ti.nombre_incidencia,
         inc.prioridad
ORDER BY total_pendientes DESC, reporte_mas_antiguo ASC;

SET STATISTICS IO, TIME OFF;
*/

-- =============================================================================
-- COMPARATIVA SQL SERVER VS MONGODB (sección 4.4.3)
-- Incidencias no cerradas por prioridad
-- 1. Ejecutar antes sqlserver/05_carga_masiva.sql, que crea la base AgriTechDB_Masiva.
-- 2. Seleccionar solo lo que está entre los símbolos de comentario y ejecutarlo
--    6 veces. Descartar la primera y anotar la mediana del tiempo transcurrido.
-- =============================================================================
/*
USE AgriTechDB_Masiva;
SET STATISTICS TIME ON;

SELECT prioridad,
       COUNT(*) AS total
FROM dbo.Incidencia
WHERE estado <> 'Cerrada'
GROUP BY prioridad
ORDER BY total DESC;

SET STATISTICS TIME OFF;
*/
