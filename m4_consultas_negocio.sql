-- ============================================================
-- Coderhouse - Módulo 4
-- Pre-entrega: Consultas SQL de negocio
-- Base de datos: Ventas_Tech_DB
-- ============================================================

USE Ventas_Tech_DB;
GO

-- ============================================================
-- CONSULTA 1 - RESUMEN EJECUTIVO MENSUAL
-- Total facturado, cantidad de pedidos y ticket promedio por mes.
-- ============================================================

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;
GO


-- ============================================================
-- CONSULTA 2 - RANKING DE PRODUCTOS
-- Top 5 productos por total facturado.
-- ============================================================

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;
GO


-- ============================================================
-- CONSULTA 3 - CLIENTES RECURRENTES
-- Clientes que realizaron más de un pedido.
-- ============================================================

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;
GO


-- ============================================================
-- CONSULTA 4 - MESES POR ENCIMA / DEBAJO DEL PROMEDIO
-- Compara la facturación de cada mes con el promedio mensual general.
-- Se contempla también el caso en que un mes sea exactamente igual
-- al promedio.
-- ============================================================

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    CASE
        WHEN SUM(cantidad * precio_unitario) > (
            SELECT AVG(total_mes)
            FROM (
                SELECT
                    SUM(cantidad * precio_unitario) AS total_mes
                FROM ventas
                GROUP BY MONTH(fecha_venta)
            ) AS resumen_mensual
        ) THEN 'Por encima'
        WHEN SUM(cantidad * precio_unitario) < (
            SELECT AVG(total_mes)
            FROM (
                SELECT
                    SUM(cantidad * precio_unitario) AS total_mes
                FROM ventas
                GROUP BY MONTH(fecha_venta)
            ) AS resumen_mensual
        ) THEN 'Por debajo'
        ELSE 'Igual al promedio'
    END AS comparacion_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;
GO


-- ============================================================
-- HALLAZGOS
-- Resultados obtenidos con los datos cargados en Ventas_Tech_DB.
-- ============================================================

-- 1. En marzo se registraron 10 ventas por un total facturado de
--    $6.444, con un ticket promedio de $644,40.

-- 2. El producto con id_producto = 1 lidera la facturación con
--    $3.600 generados a partir de 3 unidades vendidas. En cambio,
--    id_producto = 2 registra el mayor volumen (13 unidades), pero
--    una facturación considerablemente menor ($364).

-- 3. Los cinco clientes de la base realizaron más de un pedido.
--    El cliente 1 presenta el mayor gasto acumulado ($2.640),
--    seguido por el cliente 5 ($2.100).

-- Nota: actualmente la base contiene ventas únicamente del mes de
-- marzo, por lo que la Consulta 4 devuelve ese mes como igual al
-- promedio mensual. La comparación será más informativa cuando
-- existan ventas correspondientes a varios meses.
