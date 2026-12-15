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
-- CONSULTAS NUEVAS (a completar por el integrante)
-- Rango de códigos de error de este archivo: 53000 - 53099
-- =============================================================================

/* -----------------------------------------------------------------------------
-- Consulta 13 (nueva): Brotes por poza o lote
-- Plantilla: procedimiento de reporte con HAVING, subconsulta y TRY...CATCH
-- Datos útiles: Diagnostico (id_lote_animal, cantidad_afectada), Lote_Animal,
--               Corral, Enfermedad
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Reporte_Brotes
    @id_empresa   INT,
    @fecha_inicio DATE,
    @fecha_fin    DATE
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @fecha_inicio > @fecha_fin
            THROW 53000, 'La fecha de inicio no puede ser mayor que la fecha de fin.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 53001, 'La empresa indicada no existe.', 1;

        -- SELECT ...
        -- FROM ...
        -- WHERE ...
        -- GROUP BY ...
        -- HAVING ... (por ejemplo, corrales con más casos que el promedio, con una subconsulta)
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
GO
----------------------------------------------------------------------------- */

/* -----------------------------------------------------------------------------
-- Consulta 14 (nueva): Costo sanitario por especie
-- Plantilla: procedimiento con CURSOR, IF-ELSE y TRY...CATCH
-- Datos útiles: Especie_Animal, Tratamiento_Sanitario, Aplicacion_Insumo,
--               Kardex_Inventario (costo_unitario)
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Costo_Sanitario_Especie
    @id_empresa INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @id_especie INT, @especie VARCHAR(100);

    DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
        SELECT id_especie_animal, nombre_especie
        FROM dbo.Especie_Animal;

    BEGIN TRY
        OPEN cur;
        FETCH NEXT FROM cur INTO @id_especie, @especie;
        WHILE @@FETCH_STATUS = 0
        BEGIN
            -- Calcular el costo sanitario de la especie
            -- IF ... ELSE ...
            FETCH NEXT FROM cur INTO @id_especie, @especie;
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

-- Consulta 15 (nueva): Incidencias abiertas por responsable. Agregar aquí siguiendo el mismo formato.
-- (por ejemplo, incidencias abiertas por responsable).

-- =============================================================================
-- MEDICIÓN Y OPTIMIZACIÓN (plantilla)
-- 1. Ejecutar antes sqlserver/05_carga_masiva.sql, que crea la base AgriTechDB_Masiva.
-- 2. Activar el plan de ejecución real en SSMS (Ctrl + M).
-- =============================================================================
/*
USE AgriTechDB_Masiva;
SET STATISTICS IO, TIME ON;

-- (a) ANTES: ejecutar la consulta elegida y anotar lecturas lógicas, tiempo de CPU
--     y si el plan usa Scan o Seek.

-- (b) Proponer un índice según el plan, por ejemplo:
-- CREATE NONCLUSTERED INDEX IX_Incidencia_Empresa_Estado
--     ON dbo.Incidencia (id_empresa, estado) INCLUDE (prioridad, fecha_reporte);

-- (c) DESPUÉS: volver a ejecutar la misma consulta y comparar.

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

-- Escribir aquí la misma consulta que en MongoDB (tablas: dbo.Incidencia)

SET STATISTICS TIME OFF;
*/
