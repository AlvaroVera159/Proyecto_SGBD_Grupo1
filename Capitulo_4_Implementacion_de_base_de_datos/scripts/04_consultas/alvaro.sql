-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- ARCHIVO:  04_consultas/alvaro.sql
-- INTEGRANTE: Alvaro
-- ÁREA: Ganadería y genética
-- CONTENIDO:
--   Consulta 1. Árbol genealógico y detección de consanguinidad (RF-04, RF-05)
--   Consulta 2. Evolución de ganancia de peso (RF-03)
--   Consulta 3. Eficiencia reproductiva y natalidad (RF-04)
--   Consulta 4. Mortalidad por lote y etapa (RF-03)
--   Consulta 5. Ranking de reproductores por natalidad (RF-04)
--   Plantilla de la medición de rendimiento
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
-- Consulta 2: Evolución de ganancia de peso por animal (funciones de ventana)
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
-- Consulta 3: Eficiencia reproductiva y natalidad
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
-- PROCEDIMIENTOS
-- Rango de códigos de error de este archivo: 51000 - 51099
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Consulta 4: Mortalidad por lote y etapa
-- Procedimiento de reporte: suma las muertes de cada lote en un rango de fechas
-- y calcula su tasa de mortalidad (muertes / cantidad inicial). El HAVING con
-- subconsulta deja solo los lotes cuya tasa es igual o mayor que la tasa general
-- de la empresa (muertes de todos sus lotes / cantidad inicial de todos).
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Reporte_Mortalidad_Lote
    @id_empresa   INT,
    @fecha_inicio DATE,
    @fecha_fin    DATE
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @fecha_inicio IS NULL OR @fecha_fin IS NULL
            THROW 51000, 'Debe indicar la fecha de inicio y la fecha de fin.', 1;

        IF @fecha_inicio > @fecha_fin
            THROW 51001, 'La fecha de inicio no puede ser mayor que la fecha de fin.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 51002, 'La empresa indicada no existe.', 1;

        SELECT l.codigo_lote,
               l.etapa,
               r.nombre_raza       AS raza,
               l.cantidad_inicial,
               SUM(m.cantidad)     AS total_muertes,
               SUM(CASE WHEN m.id_afectacion IS NOT NULL THEN m.cantidad ELSE 0 END) AS muertes_por_siniestro,
               CAST(100.0 * SUM(m.cantidad) / l.cantidad_inicial AS DECIMAL(5,2))    AS tasa_mortalidad_pct
        FROM dbo.Lote_Animal l
        INNER JOIN dbo.Movimiento_Lote m ON m.id_lote_animal = l.id_lote_animal
        INNER JOIN dbo.Raza r            ON r.id_raza = l.id_raza
        WHERE l.id_empresa = @id_empresa
          AND m.tipo_movimiento = 'Muerte'
          AND m.fecha_movimiento BETWEEN @fecha_inicio AND @fecha_fin
        GROUP BY l.id_lote_animal, l.codigo_lote, l.etapa, r.nombre_raza, l.cantidad_inicial
        HAVING 100.0 * SUM(m.cantidad) / l.cantidad_inicial >= (
                   -- Tasa general: incluye los lotes sin muertes que existían en el periodo
                   SELECT 100.0 * SUM(ISNULL(m2.muertes, 0)) / SUM(l2.cantidad_inicial)
                   FROM dbo.Lote_Animal l2
                   LEFT JOIN (
                       SELECT id_lote_animal, SUM(cantidad) AS muertes
                       FROM dbo.Movimiento_Lote
                       WHERE tipo_movimiento = 'Muerte'
                         AND fecha_movimiento BETWEEN @fecha_inicio AND @fecha_fin
                       GROUP BY id_lote_animal
                   ) m2 ON m2.id_lote_animal = l2.id_lote_animal
                   WHERE l2.id_empresa = @id_empresa
                     AND l2.fecha_creacion <= @fecha_fin
                     AND (l2.fecha_cierre IS NULL OR l2.fecha_cierre >= @fecha_inicio)
               )
        ORDER BY tasa_mortalidad_pct DESC;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
GO

EXEC dbo.sp_Reporte_Mortalidad_Lote @id_empresa = 1, @fecha_inicio = '2026-01-01', @fecha_fin = '2026-12-31';
GO
-- Prueba del manejo de errores (devuelve el error 51001):
-- EXEC dbo.sp_Reporte_Mortalidad_Lote @id_empresa = 1, @fecha_inicio = '2026-12-31', @fecha_fin = '2026-01-01';

-- -----------------------------------------------------------------------------
-- Consulta 5: Ranking de reproductores por natalidad
-- Procedimiento con CURSOR: recorre los machos de la empresa que tienen empadres
-- y calcula para cada uno:
--   Natalidad     = partos / empadres concluidos (con parto o fallidos)
--   Supervivencia = crías nacidas vivas / total de crías nacidas
-- Los empadres en gestación no cuentan como fracaso. Con IF...ELSE clasifica al
-- reproductor y al final lo ordena dentro de su especie.
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Ranking_Reproductores
    @id_empresa INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @id_animal     INT,
            @codigo        VARCHAR(50),
            @especie       VARCHAR(100),
            @empadres      INT,
            @concluidos    INT,
            @partos        INT,
            @vivas         INT,
            @muertas       INT,
            @natalidad     DECIMAL(5,2),
            @supervivencia DECIMAL(5,2),
            @clasificacion VARCHAR(30);

    DECLARE @resultado TABLE (
        reproductor       VARCHAR(50),
        especie           VARCHAR(100),
        empadres          INT,
        concluidos        INT,
        partos            INT,
        crias_vivas       INT,
        crias_muertas     INT,
        natalidad_pct     DECIMAL(5,2),
        supervivencia_pct DECIMAL(5,2),
        clasificacion     VARCHAR(30)
    );

    DECLARE cur_reproductores CURSOR LOCAL FAST_FORWARD FOR
        SELECT a.id_animal, a.codigo_arete, ea.nombre_especie
        FROM dbo.Animal a
        INNER JOIN dbo.Raza r            ON r.id_raza = a.id_raza
        INNER JOIN dbo.Especie_Animal ea ON ea.id_especie_animal = r.id_especie_animal
        WHERE a.id_empresa = @id_empresa
          AND a.sexo = 'M'
          AND EXISTS (SELECT 1 FROM dbo.Empadre em WHERE em.id_padre = a.id_animal);

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 51010, 'La empresa indicada no existe.', 1;

        OPEN cur_reproductores;
        FETCH NEXT FROM cur_reproductores INTO @id_animal, @codigo, @especie;

        IF @@FETCH_STATUS <> 0
            THROW 51011, 'La empresa no tiene reproductores con empadres registrados.', 1;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @empadres   = COUNT(*),
                   @partos     = COUNT(p.id_parto),
                   @concluidos = SUM(CASE WHEN p.id_parto IS NOT NULL OR em.estado_gestacion = 'Fallida' THEN 1 ELSE 0 END),
                   @vivas      = SUM(ISNULL(p.crias_vivas, 0)),
                   @muertas    = SUM(ISNULL(p.crias_muertas, 0))
            FROM dbo.Empadre em
            LEFT JOIN dbo.Parto p ON p.id_empadre = em.id_empadre
            WHERE em.id_padre = @id_animal;

            -- NULLIF evita la división entre cero: sin datos, el indicador queda en NULL
            SET @natalidad     = 100.0 * @partos / NULLIF(@concluidos, 0);
            SET @supervivencia = 100.0 * @vivas  / NULLIF(@vivas + @muertas, 0);

            IF @concluidos = 0
                SET @clasificacion = 'Sin resultados aún';
            ELSE IF @natalidad >= 80 AND @supervivencia >= 90
                SET @clasificacion = 'Alto';
            ELSE IF @natalidad >= 60 AND @supervivencia >= 75
                SET @clasificacion = 'Medio';
            ELSE
                SET @clasificacion = 'Bajo';

            INSERT INTO @resultado
            VALUES (@codigo, @especie, @empadres, @concluidos, @partos, @vivas, @muertas,
                    @natalidad, @supervivencia, @clasificacion);

            FETCH NEXT FROM cur_reproductores INTO @id_animal, @codigo, @especie;
        END;

        CLOSE cur_reproductores;
        DEALLOCATE cur_reproductores;

        -- El puesto se calcula por especie: una vaca y un cuy no se comparan entre sí
        SELECT CASE WHEN concluidos > 0
                    THEN RANK() OVER (PARTITION BY especie
                                      ORDER BY natalidad_pct DESC, supervivencia_pct DESC, crias_vivas DESC)
               END AS puesto,
               reproductor, especie, empadres, concluidos, partos, crias_vivas, crias_muertas,
               natalidad_pct, supervivencia_pct, clasificacion
        FROM @resultado
        ORDER BY especie, natalidad_pct DESC, supervivencia_pct DESC, crias_vivas DESC;
    END TRY
    BEGIN CATCH
        IF CURSOR_STATUS('local', 'cur_reproductores') >= 0  CLOSE cur_reproductores;
        IF CURSOR_STATUS('local', 'cur_reproductores') >= -1 DEALLOCATE cur_reproductores;
        THROW;
    END CATCH;
END;
GO

EXEC dbo.sp_Ranking_Reproductores @id_empresa = 1;
EXEC dbo.sp_Ranking_Reproductores @id_empresa = 2;
GO
-- Prueba del manejo de errores (devuelve el error 51010):
-- EXEC dbo.sp_Ranking_Reproductores @id_empresa = 99;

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
-- CREATE NONCLUSTERED INDEX IX_ControlPeso_Animal_Fecha
--     ON dbo.Control_Peso (id_animal, fecha_pesaje) INCLUDE (peso_registrado);

-- (c) DESPUÉS: volver a ejecutar la misma consulta y comparar.

SET STATISTICS IO, TIME OFF;
*/

-- =============================================================================
-- COMPARATIVA SQL SERVER VS MONGODB (sección 4.4.3)
-- Ganancia de peso promedio por raza (animales y lotes con más de un pesaje)
-- 1. Ejecutar antes sqlserver/05_carga_masiva.sql, que crea la base AgriTechDB_Masiva.
-- 2. Seleccionar solo lo que está entre los símbolos de comentario y ejecutarlo
--    6 veces. Descartar la primera y anotar la mediana del tiempo transcurrido.
-- =============================================================================
/*
USE AgriTechDB_Masiva;
SET STATISTICS TIME ON;

-- La última fila de cada animal o lote (sin pesaje siguiente) tiene el primer
-- peso y el último, por lo que basta leer Control_Peso una sola vez.
WITH Pesajes AS (
    SELECT id_animal, id_lote_animal, fecha_pesaje, peso_registrado,
           FIRST_VALUE(peso_registrado) OVER (PARTITION BY id_animal, id_lote_animal ORDER BY fecha_pesaje
                                              ROWS UNBOUNDED PRECEDING) AS primer_peso,
           FIRST_VALUE(fecha_pesaje)    OVER (PARTITION BY id_animal, id_lote_animal ORDER BY fecha_pesaje
                                              ROWS UNBOUNDED PRECEDING) AS primera_fecha,
           LEAD(fecha_pesaje)           OVER (PARTITION BY id_animal, id_lote_animal ORDER BY fecha_pesaje) AS siguiente
    FROM dbo.Control_Peso
), Ganancia AS (
    SELECT id_animal, id_lote_animal,
           CAST(peso_registrado - primer_peso AS FLOAT)
               / DATEDIFF(DAY, primera_fecha, fecha_pesaje) * 1000 AS g_dia
    FROM Pesajes
    WHERE siguiente IS NULL
      AND fecha_pesaje > primera_fecha
)
SELECT e.nombre_especie                               AS especie,
       r.nombre_raza                                  AS raza,
       COUNT(*)                                       AS registros,
       CAST(AVG(g.g_dia) AS DECIMAL(10,1))            AS promedio_g_dia,
       CAST(MAX(g.g_dia) AS DECIMAL(10,1))            AS mejor_g_dia
FROM Ganancia g
LEFT JOIN dbo.Animal a      ON a.id_animal = g.id_animal
LEFT JOIN dbo.Lote_Animal l ON l.id_lote_animal = g.id_lote_animal
INNER JOIN dbo.Raza r           ON r.id_raza = COALESCE(a.id_raza, l.id_raza)
INNER JOIN dbo.Especie_Animal e ON e.id_especie_animal = r.id_especie_animal
GROUP BY e.nombre_especie, r.nombre_raza
ORDER BY promedio_g_dia DESC;

SET STATISTICS TIME OFF;
*/
