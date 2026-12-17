-- =============================================================================
-- PROYECTO: AgriTech (AgroProyecciones)
-- ARCHIVO:  04_consultas/jose.sql
-- INTEGRANTE: José
-- ÁREA: Ventas y gerencial
-- CONTENIDO:
--   Consulta 16. Ingresos comerciales por línea de producto (RF-08, RF-09)
--   Consulta 17. Resumen ejecutivo multiempresa (RF-08, RF-11)
--   Consulta 18. Procedimiento dbo.sp_Reporte_Clientes_Rentables
--   Consulta 19. Procedimiento dbo.sp_Reporte_Mensual_Empresa
--   Consulta 20. Participación y rendimiento comercial por línea de producto
--   Medición y optimización en AgriTechDB_Masiva
--   Comparativa SQL Server vs MongoDB: ventas pagadas por tipo de producto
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
-- CONSULTAS NUEVAS (módulo Ventas y gerencial - José)
-- Rango de códigos de error de este archivo: 54000 - 54099
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Consulta 18 (nueva): Clientes más rentables
-- Procedimiento de reporte con HAVING, subconsulta y TRY...CATCH.
-- Códigos de error:
--   54000 -> Empresa inválida o inexistente.
--   54001 -> Fecha de inicio o fin nula.
--   54002 -> Fecha de inicio mayor que fecha de fin.
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Reporte_Clientes_Rentables
    @id_empresa   INT,
    @fecha_inicio DATE,
    @fecha_fin    DATE
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @id_empresa IS NULL
           OR @id_empresa <= 0
           OR NOT EXISTS (SELECT 1 FROM dbo.Empresa WHERE id_empresa = @id_empresa)
            THROW 54000, 'El parámetro @id_empresa es inválido o no existe en dbo.Empresa.', 1;

        IF @fecha_inicio IS NULL OR @fecha_fin IS NULL
            THROW 54001, 'Los parámetros @fecha_inicio y @fecha_fin son obligatorios.', 1;

        IF @fecha_inicio > @fecha_fin
            THROW 54002, 'La fecha de inicio (@fecha_inicio) no puede ser mayor que la fecha de fin (@fecha_fin).', 1;

        -- Rango SARGable (compatible con fecha_venta DATE o DATETIME/DATETIME2)
        DECLARE @fecha_fin_excl DATETIME2(0) = DATEADD(DAY, 1, CAST(@fecha_fin AS DATETIME2(0)));

        SELECT
            c.id_cliente,
            c.tipo_documento,
            c.numero_documento,
            c.nombre_razon_social,
            COUNT(DISTINCT v.id_venta)                                          AS cantidad_comprobantes,
            SUM(dv.cantidad)                                                    AS unidades_vendidas,
            CAST(SUM(dv.subtotal) AS DECIMAL(18, 2))                            AS monto_total_gastado,
            CAST(
                SUM(dv.subtotal) / NULLIF(COUNT(DISTINCT v.id_venta), 0)
                AS DECIMAL(18, 2)
            )                                                                   AS ticket_promedio
        FROM dbo.Cliente             AS c
        INNER JOIN dbo.Venta         AS v  ON v.id_cliente = c.id_cliente
        INNER JOIN dbo.Detalle_Venta AS dv ON dv.id_venta  = v.id_venta
        WHERE v.id_empresa  = @id_empresa
          AND v.estado      = 'Pagado'
          AND v.fecha_venta >= @fecha_inicio
          AND v.fecha_venta <  @fecha_fin_excl
        GROUP BY
            c.id_cliente,
            c.tipo_documento,
            c.numero_documento,
            c.nombre_razon_social
        HAVING SUM(dv.subtotal) >= (
            SELECT AVG(resumen.gasto_cliente)
            FROM (
                SELECT SUM(dv2.subtotal) AS gasto_cliente
                FROM dbo.Venta               AS v2
                INNER JOIN dbo.Detalle_Venta AS dv2 ON dv2.id_venta = v2.id_venta
                WHERE v2.id_empresa  = @id_empresa
                  AND v2.estado      = 'Pagado'
                  AND v2.fecha_venta >= @fecha_inicio
                  AND v2.fecha_venta <  @fecha_fin_excl
                GROUP BY v2.id_cliente
            ) AS resumen
        )
        ORDER BY monto_total_gastado DESC, cantidad_comprobantes DESC;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
GO

-- Llamada de ejemplo:
-- EXEC dbo.sp_Reporte_Clientes_Rentables
--     @id_empresa   = 1,
--     @fecha_inicio = '2026-06-01',
--     @fecha_fin    = '2026-12-31';
GO

-- -----------------------------------------------------------------------------
-- Consulta 19 (nueva): Reporte mensual por empresa
-- Procedimiento con CURSOR sobre empresas activas (estado = 1), lógica IF-ELSE
-- y manejo de errores TRY...CATCH.
-- Códigos de error:
--   54010 -> Año fuera de rango válido.
--   54011 -> Mes fuera del rango 1..12.
-- -----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_Reporte_Mensual_Empresa
    @anio INT,
    @mes  INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @anio IS NULL OR @anio < 2000 OR @anio > 2100
            THROW 54010, 'El parámetro @anio debe estar comprendido entre 2000 y 2100.', 1;

        IF @mes IS NULL OR @mes < 1 OR @mes > 12
            THROW 54011, 'El parámetro @mes debe estar comprendido entre 1 y 12.', 1;

        DECLARE @fecha_inicio   DATE = DATEFROMPARTS(@anio, @mes, 1);
        DECLARE @fecha_fin_excl DATE = DATEADD(MONTH, 1, @fecha_inicio);

        DECLARE @ResultadoMensual TABLE (
            id_empresa             INT            NOT NULL,
            ruc                    VARCHAR(20)    NOT NULL,
            nombre_empresa         NVARCHAR(150)  NOT NULL,
            anio                   INT            NOT NULL,
            mes                    INT            NOT NULL,
            total_ventas_pagadas   DECIMAL(18, 2) NOT NULL,
            cantidad_comprobantes  INT            NOT NULL,
            alertas_pendientes_mes INT            NOT NULL,
            alertas_criticas_mes   INT            NOT NULL,
            dias_riesgo_alto       INT            NOT NULL,
            situacion_mensual      VARCHAR(20)    NOT NULL
        );

        DECLARE
            @id_empresa             INT,
            @ruc                    VARCHAR(20),
            @nombre_empresa         NVARCHAR(150),
            @total_ventas_pagadas   DECIMAL(18, 2),
            @cantidad_comprobantes  INT,
            @alertas_pendientes_mes INT,
            @alertas_criticas_mes   INT,
            @dias_riesgo_alto       INT,
            @situacion_mensual      VARCHAR(20);

        DECLARE cur_empresas_activas CURSOR LOCAL FAST_FORWARD FOR
            SELECT id_empresa, ruc, nombre
            FROM dbo.Empresa
            WHERE estado = 1
            ORDER BY id_empresa;

        OPEN cur_empresas_activas;
        FETCH NEXT FROM cur_empresas_activas
            INTO @id_empresa, @ruc, @nombre_empresa;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            -- Total de ventas pagadas y cantidad de comprobantes del mes
            SELECT
                @total_ventas_pagadas  = ISNULL(SUM(v.monto_total), 0),
                @cantidad_comprobantes = COUNT(*)
            FROM dbo.Venta AS v
            WHERE v.id_empresa  = @id_empresa
              AND v.estado      = 'Pagado'
              AND v.fecha_venta >= @fecha_inicio
              AND v.fecha_venta <  @fecha_fin_excl;

            -- Alertas pendientes y críticas generadas en el mes
            SELECT
                @alertas_pendientes_mes = ISNULL(SUM(CASE WHEN a.atendida = 0 THEN 1 ELSE 0 END), 0),
                @alertas_criticas_mes   = ISNULL(SUM(CASE WHEN a.nivel IN (N'Crítica', N'Critica') THEN 1 ELSE 0 END), 0)
            FROM dbo.Alerta AS a
            WHERE a.id_empresa       = @id_empresa
              AND a.fecha_generacion >= @fecha_inicio
              AND a.fecha_generacion <  @fecha_fin_excl;

            -- Días con nivel_riesgo = 'Alto' en Reporte_Diario
            SELECT
                @dias_riesgo_alto = COUNT(*)
            FROM dbo.Reporte_Diario AS rd
            WHERE rd.id_empresa    = @id_empresa
              AND rd.fecha_reporte >= @fecha_inicio
              AND rd.fecha_reporte <  @fecha_fin_excl
              AND rd.nivel_riesgo  = 'Alto';

            -- Clasificación mensual con lógica IF-ELSE
            IF @dias_riesgo_alto >= 5
               OR @alertas_criticas_mes >= 5
               OR (@total_ventas_pagadas = 0 AND @alertas_pendientes_mes > 0)
            BEGIN
                SET @situacion_mensual = 'Crítica';
            END
            ELSE IF @dias_riesgo_alto >= 1
                    OR @alertas_criticas_mes >= 1
                    OR @alertas_pendientes_mes >= 3
                    OR @total_ventas_pagadas = 0
            BEGIN
                SET @situacion_mensual = 'En observación';
            END
            ELSE
            BEGIN
                SET @situacion_mensual = 'Estable';
            END

            INSERT INTO @ResultadoMensual (
                id_empresa, ruc, nombre_empresa, anio, mes,
                total_ventas_pagadas, cantidad_comprobantes,
                alertas_pendientes_mes, alertas_criticas_mes,
                dias_riesgo_alto, situacion_mensual
            )
            VALUES (
                @id_empresa, @ruc, @nombre_empresa, @anio, @mes,
                @total_ventas_pagadas, @cantidad_comprobantes,
                @alertas_pendientes_mes, @alertas_criticas_mes,
                @dias_riesgo_alto, @situacion_mensual
            );

            FETCH NEXT FROM cur_empresas_activas
                INTO @id_empresa, @ruc, @nombre_empresa;
        END;

        CLOSE cur_empresas_activas;
        DEALLOCATE cur_empresas_activas;

        SELECT
            id_empresa,
            ruc,
            nombre_empresa,
            anio,
            mes,
            total_ventas_pagadas,
            cantidad_comprobantes,
            alertas_pendientes_mes,
            alertas_criticas_mes,
            dias_riesgo_alto,
            situacion_mensual
        FROM @ResultadoMensual
        ORDER BY total_ventas_pagadas DESC, id_empresa ASC;
    END TRY
    BEGIN CATCH
        IF CURSOR_STATUS('local', 'cur_empresas_activas') >= 0
            CLOSE cur_empresas_activas;
        IF CURSOR_STATUS('local', 'cur_empresas_activas') >= -1
            DEALLOCATE cur_empresas_activas;

        THROW;
    END CATCH;
END;
GO

-- Llamada de ejemplo (evalúa todas las empresas activas, incluida @id_empresa = 1,
-- en un mes dentro del periodo 2026-06-01 a 2026-12-31):
-- EXEC dbo.sp_Reporte_Mensual_Empresa
--     @anio = 2026,
--     @mes  = 11;
GO

-- -----------------------------------------------------------------------------
-- Consulta 20 (nueva): Participación y rendimiento comercial por línea de producto
-- Nota técnica: dbo.Detalle_Venta no almacena costo directo unitario, por lo que
-- se mide participación porcentual y rendimiento comercial por línea de producto.
-- -----------------------------------------------------------------------------
SELECT
    CASE
        WHEN dv.id_animal      IS NOT NULL THEN 'Animal'
        WHEN dv.id_lote_animal IS NOT NULL THEN 'Lote'
        WHEN dv.id_cosecha     IS NOT NULL THEN 'Cosecha'
        ELSE 'Sin clasificar'
    END                                                                    AS linea_producto,
    COUNT(*)                                                               AS lineas_vendidas,
    SUM(dv.cantidad)                                                       AS cantidad_total,
    CAST(SUM(dv.subtotal) AS DECIMAL(18, 2))                               AS ingreso_total,
    CAST(AVG(dv.precio_unitario) AS DECIMAL(18, 2))                        AS precio_unitario_promedio,
    CAST(
        SUM(dv.subtotal) * 100.0 / NULLIF(SUM(SUM(dv.subtotal)) OVER (), 0)
        AS DECIMAL(5, 2)
    )                                                                      AS participacion_pct
FROM dbo.Venta               AS v
INNER JOIN dbo.Detalle_Venta AS dv ON dv.id_venta = v.id_venta
WHERE v.estado = 'Pagado'
GROUP BY
    CASE
        WHEN dv.id_animal      IS NOT NULL THEN 'Animal'
        WHEN dv.id_lote_animal IS NOT NULL THEN 'Lote'
        WHEN dv.id_cosecha     IS NOT NULL THEN 'Cosecha'
        ELSE 'Sin clasificar'
    END
ORDER BY ingreso_total DESC;
GO

-- =============================================================================
-- MEDICIÓN Y OPTIMIZACIÓN EN AgriTechDB_Masiva
-- 1. Ejecutar antes sqlserver/05_carga_masiva.sql, que crea AgriTechDB_Masiva.
-- 2. Activar el plan de ejecución real en SSMS (Ctrl + M).
-- 3. Seleccionar el bloque deseado dentro del comentario y ejecutar paso a paso.
-- =============================================================================
/*
USE AgriTechDB_Masiva;
GO

-- (a) ANTES: medición base (anotar lecturas lógicas, tiempo de CPU y Scan/Seek)
SET STATISTICS IO, TIME ON;

SELECT
    v.id_empresa,
    CASE
        WHEN dv.id_animal      IS NOT NULL THEN 'Animal'
        WHEN dv.id_lote_animal IS NOT NULL THEN 'Lote'
        WHEN dv.id_cosecha     IS NOT NULL THEN 'Cosecha'
        ELSE 'Sin clasificar'
    END                                      AS linea_producto,
    COUNT(*)                                 AS lineas_vendidas,
    SUM(dv.cantidad)                         AS cantidad_total,
    CAST(SUM(dv.subtotal) AS DECIMAL(18, 2)) AS ingreso_total
FROM dbo.Venta               AS v
INNER JOIN dbo.Detalle_Venta AS dv ON dv.id_venta = v.id_venta
WHERE v.id_empresa  = 1
  AND v.estado      = 'Pagado'
  AND v.fecha_venta >= '2026-06-01'
  AND v.fecha_venta <  '2027-01-01'
GROUP BY
    v.id_empresa,
    CASE
        WHEN dv.id_animal      IS NOT NULL THEN 'Animal'
        WHEN dv.id_lote_animal IS NOT NULL THEN 'Lote'
        WHEN dv.id_cosecha     IS NOT NULL THEN 'Cosecha'
        ELSE 'Sin clasificar'
    END
ORDER BY ingreso_total DESC;

SET STATISTICS IO, TIME OFF;
GO

-- (b) Creación de índices no agrupados cobertores para eliminar Scan y Key Lookup
-- Nota: incluir cantidad y precio_unitario permite evaluar subtotal sin Key Lookup.
CREATE NONCLUSTERED INDEX IX_Venta_Empresa_Estado_Fecha
    ON dbo.Venta (id_empresa, estado, fecha_venta)
    INCLUDE (id_cliente, monto_total);
GO

CREATE NONCLUSTERED INDEX IX_DetalleVenta_IdVenta_Linea
    ON dbo.Detalle_Venta (id_venta)
    INCLUDE (id_animal, id_lote_animal, id_cosecha, cantidad, precio_unitario);
GO

-- (c) DESPUÉS: volver a ejecutar la misma consulta y comparar métricas
SET STATISTICS IO, TIME ON;

SELECT
    v.id_empresa,
    CASE
        WHEN dv.id_animal      IS NOT NULL THEN 'Animal'
        WHEN dv.id_lote_animal IS NOT NULL THEN 'Lote'
        WHEN dv.id_cosecha     IS NOT NULL THEN 'Cosecha'
        ELSE 'Sin clasificar'
    END                                      AS linea_producto,
    COUNT(*)                                 AS lineas_vendidas,
    SUM(dv.cantidad)                         AS cantidad_total,
    CAST(SUM(dv.subtotal) AS DECIMAL(18, 2)) AS ingreso_total
FROM dbo.Venta               AS v
INNER JOIN dbo.Detalle_Venta AS dv ON dv.id_venta = v.id_venta
WHERE v.id_empresa  = 1
  AND v.estado      = 'Pagado'
  AND v.fecha_venta >= '2026-06-01'
  AND v.fecha_venta <  '2027-01-01'
GROUP BY
    v.id_empresa,
    CASE
        WHEN dv.id_animal      IS NOT NULL THEN 'Animal'
        WHEN dv.id_lote_animal IS NOT NULL THEN 'Lote'
        WHEN dv.id_cosecha     IS NOT NULL THEN 'Cosecha'
        ELSE 'Sin clasificar'
    END
ORDER BY ingreso_total DESC;

SET STATISTICS IO, TIME OFF;
GO

-- (d) Reversión de índices (si se requiere repetir la prueba desde cero)
DROP INDEX IF EXISTS IX_Venta_Empresa_Estado_Fecha ON dbo.Venta;
DROP INDEX IF EXISTS IX_DetalleVenta_IdVenta_Linea ON dbo.Detalle_Venta;
GO
*/

-- =============================================================================
-- COMPARATIVA SQL SERVER VS MONGODB (sección 4.4.3)
-- Ventas pagadas por tipo de producto
-- 1. Ejecutar antes sqlserver/05_carga_masiva.sql, que crea AgriTechDB_Masiva.
-- 2. Seleccionar solo lo que está entre los símbolos de comentario y ejecutarlo
--    6 veces. Descartar la primera y anotar la mediana del tiempo transcurrido.
-- =============================================================================
/*
USE AgriTechDB_Masiva;
SET STATISTICS TIME ON;

SELECT
    CASE
        WHEN dv.id_animal      IS NOT NULL THEN 'Animal'
        WHEN dv.id_lote_animal IS NOT NULL THEN 'Lote'
        WHEN dv.id_cosecha     IS NOT NULL THEN 'Cosecha'
        ELSE 'Sin clasificar'
    END                                      AS tipo_producto,
    COUNT(*)                                 AS lineas_vendidas,
    SUM(dv.cantidad)                         AS cantidad_total,
    CAST(SUM(dv.subtotal) AS DECIMAL(18, 2)) AS ingreso_total
FROM dbo.Venta               AS v
INNER JOIN dbo.Detalle_Venta AS dv ON dv.id_venta = v.id_venta
WHERE v.estado = 'Pagado'
GROUP BY
    CASE
        WHEN dv.id_animal      IS NOT NULL THEN 'Animal'
        WHEN dv.id_lote_animal IS NOT NULL THEN 'Lote'
        WHEN dv.id_cosecha     IS NOT NULL THEN 'Cosecha'
        ELSE 'Sin clasificar'
    END
ORDER BY ingreso_total DESC;

SET STATISTICS TIME OFF;
*/
