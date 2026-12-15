-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- MOTOR:    Microsoft SQL Server (T-SQL)
-- ARCHIVO:  05_carga_masiva.sql
-- DESCRIPCIÓN: Carga masiva única del proyecto. Se usa para medir consultas
--   con índices y para la comparativa SQL Server vs MongoDB.
--   Multiplica por 1000 los datos de AgriTechDB y los guarda en otra base,
--   AgriTechDB_Masiva. Solo lee de AgriTechDB: no modifica sus datos.
--   Es el equivalente de mongodb/04_carga_masiva.js.
--
--   Cada copia representa otras 3 empresas (de 3 a 3000), con sus propios
--   animales, parcelas, ventas, etc. Los catálogos comunes (especies, razas,
--   enfermedades, tipos de siniestro...) no se multiplican.
--   Se copian las claves primarias y los índices, pero no los triggers ni las
--   claves foráneas, porque la base solo se usa para consultas.
--
-- PRERREQUISITO: scripts 01, 02 y 03 ejecutados
-- USO: se puede repetir. Para liberar el espacio:
--      DROP DATABASE AgriTechDB_Masiva;
-- =============================================================================

USE master;
GO
IF DB_ID('AgriTechDB_Masiva') IS NOT NULL
BEGIN
    ALTER DATABASE AgriTechDB_Masiva SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE AgriTechDB_Masiva;
END;
GO
CREATE DATABASE AgriTechDB_Masiva;
GO
ALTER DATABASE AgriTechDB_Masiva SET RECOVERY SIMPLE;
GO
USE AgriTechDB;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;

DECLARE @factor   INT = 1000;   -- cambiar a 100 para una carga más pequeña (igual que en MongoDB)
DECLARE @empresas INT = 3;      -- empresas de los datos originales
DECLARE @bloque   INT = 20;     -- copias por inserción, para que funcione con poca RAM

-- Con 1000 o más filas en una tabla, los identificadores de las copias se mezclarían
IF (SELECT COUNT(*) FROM dbo.Animal) >= 1000
    THROW 50070, 'AgriTechDB no tiene los datos de prueba originales. Ejecute 01, 02 y 03 antes de este script.', 1;

DROP TABLE IF EXISTS #copias;
SELECT TOP (@factor) ISNULL(CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) - 1 AS INT), 0) AS copia
INTO #copias
FROM sys.all_objects a CROSS JOIN sys.all_objects b;

DECLARE @id INT, @tabla SYSNAME, @catalogo BIT, @lista NVARCHAR(MAX), @pk NVARCHAR(MAX),
        @sql NVARCHAR(MAX), @desde INT;

DECLARE tablas CURSOR LOCAL FAST_FORWARD FOR
    SELECT object_id, name,
           CASE WHEN name IN ('Rol', 'Especie_Cultivo', 'Especie_Animal', 'Raza', 'Enfermedad',
                              'Racion_Dieta', 'Categoria_Insumo', 'Tipo_Siniestro') THEN 1 ELSE 0 END
    FROM sys.tables
    WHERE schema_id = SCHEMA_ID('dbo')
    ORDER BY name;
OPEN tablas;
FETCH NEXT FROM tablas INTO @id, @tabla, @catalogo;

WHILE @@FETCH_STATUS = 0
BEGIN
    -- Columnas: id_empresa avanza de 3 en 3 y los demás identificadores de 1000 en 1000
    SELECT @lista = STRING_AGG(CAST(
        CASE WHEN @catalogo = 1 OR c.name IN ('id_rol', 'id_especie_cultivo', 'id_especie_animal', 'id_raza',
                          'id_enfermedad', 'id_racion', 'id_categoria_insumo', 'id_tipo_siniestro')
                  OR c.name NOT LIKE 'id[_]%' THEN
                  CASE WHEN c.is_identity = 1 THEN CONCAT('ISNULL(o.', QUOTENAME(c.name), ' + 0, 0)')
                       ELSE CONCAT('o.', QUOTENAME(c.name)) END
             ELSE CONCAT(CASE WHEN c.is_nullable = 0 THEN 'ISNULL(' END,
                         'o.', QUOTENAME(c.name), ' + k.copia * ',
                         CASE WHEN c.name = 'id_empresa' THEN @empresas ELSE 1000 END,
                         CASE WHEN c.is_nullable = 0 THEN ', 0)' END)
        END + ' AS ' + QUOTENAME(c.name) AS NVARCHAR(MAX)), ', ') WITHIN GROUP (ORDER BY c.column_id)
    FROM sys.columns c
    WHERE c.object_id = @id;

    SELECT @pk = STRING_AGG(QUOTENAME(COL_NAME(ic.object_id, ic.column_id)), ', ') WITHIN GROUP (ORDER BY ic.key_ordinal)
    FROM sys.indexes i
    JOIN sys.index_columns ic ON ic.object_id = i.object_id AND ic.index_id = i.index_id
    WHERE i.object_id = @id AND i.is_primary_key = 1;

    -- Tabla vacía con su clave primaria
    SET @sql = CONCAT('SELECT ', @lista, ' INTO AgriTechDB_Masiva.dbo.', QUOTENAME(@tabla),
                      ' FROM dbo.', QUOTENAME(@tabla), ' o CROSS JOIN #copias k WHERE 1 = 0;',
                      'ALTER TABLE AgriTechDB_Masiva.dbo.', QUOTENAME(@tabla),
                      ' ADD PRIMARY KEY (', @pk, ');');
    EXEC sys.sp_executesql @sql;

    -- Inserción por bloques
    SET @sql = CONCAT('INSERT INTO AgriTechDB_Masiva.dbo.', QUOTENAME(@tabla), ' SELECT ', @lista,
                      ' FROM dbo.', QUOTENAME(@tabla), ' o CROSS JOIN #copias k',
                      ' WHERE k.copia BETWEEN @desde AND @hasta',
                      ' OPTION (MAX_GRANT_PERCENT = 10, MAXDOP 1);');
    SET @desde = 0;
    WHILE @desde < CASE WHEN @catalogo = 1 THEN 1 ELSE @factor END
    BEGIN
        DECLARE @hasta INT = CASE WHEN @catalogo = 1 THEN 0 ELSE @desde + @bloque - 1 END;
        EXEC sys.sp_executesql @sql, N'@desde INT, @hasta INT', @desde, @hasta;
        SET @desde += @bloque;
    END;

    -- Mismos índices; no únicos, porque RUC, correos y documentos se repiten entre copias
    SET @sql = NULL;
    SELECT @sql = STRING_AGG(CAST(CONCAT('CREATE INDEX ', QUOTENAME(i.name), ' ON dbo.', QUOTENAME(@tabla),
                      ' (', x.claves, ')', CASE WHEN x.incluidas IS NOT NULL THEN CONCAT(' INCLUDE (', x.incluidas, ')') END,
                      CASE WHEN i.has_filter = 1 THEN CONCAT(' WHERE ', i.filter_definition) END, ';') AS NVARCHAR(MAX)), ' ')
    FROM sys.indexes i
    CROSS APPLY (SELECT STRING_AGG(CASE WHEN ic.is_included_column = 0 THEN QUOTENAME(COL_NAME(ic.object_id, ic.column_id)) END, ', ')
                            WITHIN GROUP (ORDER BY ic.key_ordinal) AS claves,
                        STRING_AGG(CASE WHEN ic.is_included_column = 1 THEN QUOTENAME(COL_NAME(ic.object_id, ic.column_id)) END, ', ') AS incluidas
                 FROM sys.index_columns ic
                 WHERE ic.object_id = i.object_id AND ic.index_id = i.index_id) x
    WHERE i.object_id = @id AND i.type = 2;
    IF @sql IS NOT NULL
        EXEC AgriTechDB_Masiva.sys.sp_executesql @sql;

    FETCH NEXT FROM tablas INTO @id, @tabla, @catalogo;
END;
CLOSE tablas;
DEALLOCATE tablas;
GO

USE AgriTechDB_Masiva;
GO
SELECT t.name AS tabla, SUM(p.rows) AS filas
FROM sys.tables t
JOIN sys.partitions p ON p.object_id = t.object_id AND p.index_id IN (0, 1)
GROUP BY ROLLUP (t.name)
ORDER BY filas DESC;
GO
