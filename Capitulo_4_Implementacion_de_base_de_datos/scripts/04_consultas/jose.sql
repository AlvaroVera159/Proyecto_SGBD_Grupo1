-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- ARCHIVO:  04_consultas/jose.sql
-- INTEGRANTE: José
-- ÁREA: Ventas y gerencial
-- CONTENIDO:
--   Consulta 16.  Ingresos comerciales por línea de producto (RF-08, RF-09)
--   Consulta 17. Resumen ejecutivo multiempresa (RF-08, RF-11)
--   Plantillas de las consultas nuevas y de la medición de rendimiento
-- PRERREQUISITO: scripts 01, 02 y 03 ejecutados
-- =============================================================================

USE AgriTechDB;
GO

-- -----------------------------------------------------------------------------
-- Consulta 16: Ingresos comerciales por línea de producto
-- Agrupa las ventas pagadas en animales individuales, lotes y cosechas.
-- El subtotal es una columna calculada (cantidad * precio_unitario).
-- -----------------------------------------------------------------------------
DECLARE @id_empresa INT = 1;

SELECT CASE WHEN dv.id_animal IS NOT NULL      THEN 'Animal individual'
            WHEN dv.id_lote_animal IS NOT NULL THEN 'Lote de animales'
            ELSE 'Cosecha agrícola'
       END AS linea_producto,
       COUNT(DISTINCT v.id_venta) AS total_comprobantes,
       SUM(dv.cantidad)           AS unidades_o_kilos_vendidos,
       SUM(dv.subtotal)           AS ingresos_totales_soles
FROM dbo.Venta v
INNER JOIN dbo.Detalle_Venta dv ON v.id_venta = dv.id_venta
WHERE v.id_empresa = @id_empresa AND v.estado = 'Pagado'
GROUP BY CASE WHEN dv.id_animal IS NOT NULL      THEN 'Animal individual'
              WHEN dv.id_lote_animal IS NOT NULL THEN 'Lote de animales'
              ELSE 'Cosecha agrícola'
         END
ORDER BY ingresos_totales_soles DESC;
GO

-- -----------------------------------------------------------------------------
-- Consulta 17: Resumen ejecutivo multiempresa
-- Indicadores consolidados de cada fundo registrado en la plataforma.
-- Corrección: Lote_Animal.estado es texto ('Activo' / 'Cerrado').
-- -----------------------------------------------------------------------------
SELECT e.id_empresa,
       e.ruc,
       e.nombre AS fundo_cliente,
       (SELECT COUNT(*) FROM dbo.Parcela p
         WHERE p.id_empresa = e.id_empresa)                                                     AS total_parcelas,
       (SELECT COUNT(*) FROM dbo.Animal a
         WHERE a.id_empresa = e.id_empresa AND a.estado_vital = 'Vivo')                         AS animales_vivos,
       (SELECT COUNT(*) FROM dbo.Lote_Animal la
         WHERE la.id_empresa = e.id_empresa AND la.estado = 'Activo')                           AS lotes_activos,
       (SELECT ISNULL(SUM(la.cantidad_actual), 0) FROM dbo.Lote_Animal la
         WHERE la.id_empresa = e.id_empresa AND la.estado = 'Activo')                           AS animales_en_lotes,
       (SELECT ISNULL(SUM(v.monto_total), 0) FROM dbo.Venta v
         WHERE v.id_empresa = e.id_empresa AND v.estado = 'Pagado')                             AS ventas_acumuladas_soles,
       (SELECT COUNT(*) FROM dbo.Alerta al
         WHERE al.id_empresa = e.id_empresa AND al.atendida = 0)                                AS alertas_pendientes
FROM dbo.Empresa e
WHERE e.estado = 1
ORDER BY ventas_acumuladas_soles DESC;
GO

-- =============================================================================
-- CONSULTAS NUEVAS (a completar por el integrante)
-- Rango de códigos de error de este archivo: 54000 - 54099
-- =============================================================================

/* -----------------------------------------------------------------------------
-- Consulta 18 (nueva): Clientes más rentables
-- Plantilla: procedimiento de reporte con HAVING, subconsulta y TRY...CATCH
-- Datos útiles: Cliente, Venta, Detalle_Venta
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Reporte_Clientes_Rentables
    @id_empresa   INT,
    @fecha_inicio DATE,
    @fecha_fin    DATE
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @fecha_inicio > @fecha_fin
            THROW 54000, 'La fecha de inicio no puede ser mayor que la fecha de fin.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 54001, 'La empresa indicada no existe.', 1;

        -- SELECT ...
        -- FROM ...
        -- WHERE ...
        -- GROUP BY ...
        -- HAVING ... (por ejemplo, clientes que compran más que el promedio, con una subconsulta)
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
GO
----------------------------------------------------------------------------- */

/* -----------------------------------------------------------------------------
-- Consulta 19 (nueva): Reporte mensual por empresa
-- Plantilla: procedimiento con CURSOR, IF-ELSE y TRY...CATCH
-- Datos útiles: Empresa, Venta, Reporte_Diario, Alerta
-- (Ver como referencia dbo.sp_Generar_Reporte_Diario en el script 02)
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Reporte_Mensual_Empresas
    @anio INT,
    @mes  INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @id_empresa INT, @nombre VARCHAR(150);

    DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
        SELECT id_empresa, nombre
        FROM dbo.Empresa
        WHERE estado = 1;

    BEGIN TRY
        IF @mes NOT BETWEEN 1 AND 12
            THROW 54010, 'El mes debe estar entre 1 y 12.', 1;

        OPEN cur;
        FETCH NEXT FROM cur INTO @id_empresa, @nombre;
        WHILE @@FETCH_STATUS = 0
        BEGIN
            -- Calcular los indicadores del mes de la empresa
            -- IF ... ELSE ...
            FETCH NEXT FROM cur INTO @id_empresa, @nombre;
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

-- Consulta 20 (nueva): Margen por línea de producto. Agregar aquí siguiendo el mismo formato.
-- (por ejemplo, margen por línea de producto).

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
-- CREATE NONCLUSTERED INDEX IX_Venta_Empresa_Estado_Fecha
--     ON dbo.Venta (id_empresa, estado, fecha_venta) INCLUDE (monto_total, id_cliente);

-- (c) DESPUÉS: volver a ejecutar la misma consulta y comparar.

SET STATISTICS IO, TIME OFF;
*/

-- =============================================================================
-- COMPARATIVA SQL SERVER VS MONGODB (sección 4.4.3)
-- Ventas pagadas por tipo de producto
-- 1. Ejecutar antes sqlserver/05_carga_masiva.sql, que crea la base AgriTechDB_Masiva.
-- 2. Seleccionar solo lo que está entre los símbolos de comentario y ejecutarlo
--    6 veces. Descartar la primera y anotar la mediana del tiempo transcurrido.
-- =============================================================================
/*
USE AgriTechDB_Masiva;
SET STATISTICS TIME ON;

-- Escribir aquí la misma consulta que en MongoDB (tablas: dbo.Venta y dbo.Detalle_Venta)

SET STATISTICS TIME OFF;
*/
