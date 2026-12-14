-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- ARCHIVO:  04_consultas/alvaro.sql
-- INTEGRANTE: Alvaro
-- ÁREA: Ganadería y genética
-- CONTENIDO:
--   Consulta 1. Árbol genealógico y detección de consanguinidad (RF-04, RF-05)
--   Consulta 4. Evolución de ganancia de peso (RF-03)
--   Consulta 5. Eficiencia reproductiva y natalidad (RF-04)
--   Plantillas de las consultas nuevas y de la medición de rendimiento
-- PRERREQUISITO: scripts 01, 02 y 03 ejecutados
-- =============================================================================

USE AgriTechDB;
GO

-- -----------------------------------------------------------------------------
-- Consulta 1: Árbol genealógico recursivo y detección de consanguinidad
-- CTE recursiva que obtiene los ancestros de la hembra candidata (VAC-005)
-- y verifica si el macho propuesto (VAC-001) forma parte de su línea.
-- Es la misma lógica que usa trg_Empadre_Procesar para generar la alerta.
-- -----------------------------------------------------------------------------
DECLARE @id_empresa   INT         = 1;
DECLARE @arete_hembra VARCHAR(50) = 'VAC-005';
DECLARE @arete_macho  VARCHAR(50) = 'VAC-001';

WITH Ancestros AS (
    -- Caso base: la hembra evaluada
    SELECT a.id_animal, a.codigo_arete, a.id_padre, a.id_madre,
           0 AS generacion,
           CAST('Hembra evaluada' AS VARCHAR(50)) AS vinculo
    FROM dbo.Animal a
    WHERE a.id_empresa = @id_empresa
      AND a.codigo_arete = @arete_hembra

    UNION ALL

    -- Recursión por línea paterna
    SELECT p.id_animal, p.codigo_arete, p.id_padre, p.id_madre,
           an.generacion + 1,
           CAST('Ancestro paterno' AS VARCHAR(50))
    FROM dbo.Animal p
    INNER JOIN Ancestros an ON p.id_animal = an.id_padre

    UNION ALL

    -- Recursión por línea materna
    SELECT m.id_animal, m.codigo_arete, m.id_padre, m.id_madre,
           an.generacion + 1,
           CAST('Ancestro materno' AS VARCHAR(50))
    FROM dbo.Animal m
    INNER JOIN Ancestros an ON m.id_animal = an.id_madre
)
SELECT generacion,
       codigo_arete,
       vinculo,
       CASE WHEN codigo_arete = @arete_macho
            THEN 'ALERTA: RIESGO DE CONSANGUINIDAD'
            ELSE 'Sin conflicto directo'
       END AS evaluacion_cruce
FROM Ancestros
WHERE generacion > 0
ORDER BY generacion, codigo_arete;
GO

-- -----------------------------------------------------------------------------
-- Consulta 4: Evolución de ganancia de peso por animal (funciones de ventana)
-- LAG() compara cada pesaje con el anterior y calcula la ganancia diaria (GDP).
-- -----------------------------------------------------------------------------
DECLARE @id_empresa INT = 1;

WITH Pesajes AS (
    SELECT a.codigo_arete,
           r.nombre_raza,
           cp.fecha_pesaje,
           cp.peso_registrado,
           LAG(cp.peso_registrado) OVER (PARTITION BY cp.id_animal ORDER BY cp.fecha_pesaje) AS peso_anterior,
           LAG(cp.fecha_pesaje)    OVER (PARTITION BY cp.id_animal ORDER BY cp.fecha_pesaje) AS fecha_anterior
    FROM dbo.Control_Peso cp
    INNER JOIN dbo.Animal a ON cp.id_animal = a.id_animal
    INNER JOIN dbo.Raza r   ON a.id_raza = r.id_raza
    WHERE a.id_empresa = @id_empresa
)
SELECT codigo_arete,
       nombre_raza,
       fecha_pesaje,
       peso_registrado                   AS peso_actual_kg,
       peso_anterior                     AS peso_anterior_kg,
       (peso_registrado - peso_anterior) AS ganancia_kg,
       CASE WHEN fecha_anterior IS NOT NULL AND DATEDIFF(DAY, fecha_anterior, fecha_pesaje) > 0
            THEN CAST((peso_registrado - peso_anterior) / DATEDIFF(DAY, fecha_anterior, fecha_pesaje) AS DECIMAL(10,3))
       END AS ganancia_diaria_kg
FROM Pesajes
ORDER BY codigo_arete, fecha_pesaje;
GO

-- -----------------------------------------------------------------------------
-- Consulta 5: Eficiencia reproductiva y natalidad
-- Une cada empadre con su parto (si lo hubo) y calcula la supervivencia neonatal.
-- La fecha esperada de parto la calcula trg_Empadre_Procesar.
-- -----------------------------------------------------------------------------
DECLARE @id_empresa INT = 1;

SELECT madre.codigo_arete AS arete_madre,
       padre.codigo_arete AS arete_padre,
       em.fecha_empadre,
       em.tipo_empadre,
       em.estado_gestacion,
       em.fecha_parto_esperada,
       pa.fecha_parto_real,
       ISNULL(pa.crias_vivas, 0)   AS crias_vivas,
       ISNULL(pa.crias_muertas, 0) AS crias_muertas,
       CASE WHEN pa.id_parto IS NOT NULL
            THEN CAST(100.0 * pa.crias_vivas / (pa.crias_vivas + pa.crias_muertas) AS DECIMAL(5,2))
       END AS porcentaje_supervivencia
FROM dbo.Empadre em
INNER JOIN dbo.Animal madre ON em.id_madre = madre.id_animal
INNER JOIN dbo.Animal padre ON em.id_padre = padre.id_animal
LEFT  JOIN dbo.Parto pa     ON em.id_empadre = pa.id_empadre
WHERE madre.id_empresa = @id_empresa
ORDER BY em.fecha_empadre DESC;
GO

-- =============================================================================
-- CONSULTAS NUEVAS (a completar por el integrante)
-- Rango de códigos de error de este archivo: 51000 - 51099
-- =============================================================================

/* -----------------------------------------------------------------------------
-- Consulta nueva 1: Mortalidad por lote y etapa
-- Plantilla: procedimiento de reporte con HAVING, subconsulta y TRY...CATCH
-- Datos útiles: Movimiento_Lote (tipo_movimiento = 'Muerte'), Lote_Animal
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Reporte_Mortalidad_Lote
    @id_empresa   INT,
    @fecha_inicio DATE,
    @fecha_fin    DATE
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @fecha_inicio > @fecha_fin
            THROW 51000, 'La fecha de inicio no puede ser mayor que la fecha de fin.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 51001, 'La empresa indicada no existe.', 1;

        -- SELECT ...
        -- FROM ...
        -- WHERE ... (filtro por empresa y fechas)
        -- GROUP BY ...
        -- HAVING ... (por ejemplo, mortalidad mayor que el promedio, calculado con una subconsulta)
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
GO
-- EXEC dbo.sp_Reporte_Mortalidad_Lote @id_empresa = 1, @fecha_inicio = '2026-01-01', @fecha_fin = '2026-12-31';
----------------------------------------------------------------------------- */

/* -----------------------------------------------------------------------------
-- Consulta nueva 2: Ranking de reproductores por natalidad
-- Plantilla: procedimiento con CURSOR, IF-ELSE y TRY...CATCH
-- Datos útiles: Empadre, Parto, Animal
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Ranking_Reproductores
    @id_empresa INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @id_animal INT, @codigo VARCHAR(50);

    DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
        SELECT id_animal, codigo_arete
        FROM dbo.Animal
        WHERE id_empresa = @id_empresa AND sexo = 'M';

    BEGIN TRY
        OPEN cur;
        FETCH NEXT FROM cur INTO @id_animal, @codigo;
        WHILE @@FETCH_STATUS = 0
        BEGIN
            -- Calcular indicadores del reproductor
            -- IF ... clasificar (por ejemplo, 'Alto', 'Medio', 'Bajo')
            -- ELSE IF ...
            -- ELSE ...
            FETCH NEXT FROM cur INTO @id_animal, @codigo;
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
-- CREATE NONCLUSTERED INDEX IX_ControlPeso_Animal_Fecha
--     ON dbo.Control_Peso (id_animal, fecha_pesaje) INCLUDE (peso_registrado);

-- (c) DESPUÉS: volver a ejecutar la misma consulta y comparar.

SET STATISTICS IO, TIME OFF;
*/
