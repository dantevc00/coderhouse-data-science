-- ============================================================
-- Coderhouse - Módulo 5
-- Pre-entrega: Consultas con JOINs para el proyecto
-- Base de datos: Ventas_Tech_DB
-- ============================================================

USE Ventas_Tech_DB;
GO

-- ============================================================
-- CONSULTA 1 - VISTA BASE DEL PROYECTO (INNER JOIN)
-- Combina ventas, clientes, productos y categorías para obtener
-- una vista enriquecida de cada operación.
-- ============================================================

SELECT
    v.id_venta,
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS cliente,
    c.email,
    p.id_producto,
    p.nombre_producto,
    cat.nombre_categoria AS categoria,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta
FROM ventas AS v
INNER JOIN clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN categorias AS cat
    ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta, v.id_venta;
GO


-- ============================================================
-- CONSULTA 2 - CLIENTES SIN VENTAS (LEFT JOIN + IS NULL)
-- Identifica clientes registrados que todavía no realizaron
-- ninguna compra.
-- ============================================================

SELECT
    c.id_cliente,
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL
ORDER BY c.nombre;
GO


-- ============================================================
-- CONSULTA 3 - PRODUCTOS SIN VENTAS (LEFT JOIN + IS NULL)
-- Identifica productos del catálogo que todavía no tienen ventas.
-- Se incluye la categoría para enriquecer el resultado.
-- ============================================================

SELECT
    p.id_producto,
    p.nombre_producto,
    cat.nombre_categoria AS categoria,
    p.precio
FROM productos AS p
INNER JOIN categorias AS cat
    ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas AS v
    ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL
ORDER BY p.nombre_producto;
GO


-- ============================================================
-- CONSULTA 4 - CONSOLIDADO POR CANAL (UNION ALL)
-- La columna canal se crea como un valor literal en cada SELECT.
-- Para este ejercicio se separan las ventas según la cantidad:
--   - Minorista: cantidad <= 2
--   - Mayorista: cantidad > 2
-- Luego se consolidan ambos grupos con UNION ALL y se calcula
-- el total facturado por canal.
-- ============================================================

SELECT
    canal,
    SUM(total_venta) AS total_facturado
FROM (
    SELECT
        (cantidad * precio_unitario) AS total_venta,
        'Minorista' AS canal
    FROM ventas
    WHERE cantidad <= 2

    UNION ALL

    SELECT
        (cantidad * precio_unitario) AS total_venta,
        'Mayorista' AS canal
    FROM ventas
    WHERE cantidad > 2
) AS ventas_por_canal
GROUP BY canal
ORDER BY total_facturado DESC;
GO


-- ============================================================
-- HALLAZGOS
-- Basados en los datos cargados actualmente en Ventas_Tech_DB.
-- ============================================================

-- 1. La Consulta 1 permite reunir en una sola vista la información
--    de ventas, clientes, productos y categorías, lista para ser
--    utilizada posteriormente como fuente de análisis.

-- 2. Con los datos actuales, las Consultas 2 y 3 no devuelven
--    registros: todos los clientes realizaron al menos una compra
--    y todos los productos tienen al menos una venta registrada.

-- 3. En el consolidado de la Consulta 4, las ventas clasificadas
--    como Minorista generan $5.310 de facturación, mientras que
--    las clasificadas como Mayorista generan $1.134.
