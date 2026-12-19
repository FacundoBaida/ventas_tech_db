USE Ventas_Tech_DB
GO
-- RESUMEN EJECUTIVO MENSUAL
-- total facturado, cantidad de pedidos y ticket promedio
SELECT 
MONTH(fecha_venta) AS mes,
SUM(cantidad * precio_unitario) AS total_facturado,
COUNT(*) AS cantidad_pedidos,
AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

-- RANKING DE PRODUCTOS (TOP 5)
-- top 5 de id_producto por total facturado, cantidad de pedidos y ticket promedio
SELECT TOP 5 
id_producto,
SUM(cantidad) AS unidades_vendidas,
SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- CLIENTES RECURRENTES
-- id_cliente que hayan realizado mas de un pedido, mostrando cantidad de pedidos y total gastado
SELECT 
id_cliente,
COUNT(*) AS cantidad_pedidos,
SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

-- PRODUCTOS POR ENCIMA/POR DEBAJO DEL PROMEDIO
-- total facturado por id_producto diferenciado si esta por encima/debajo del ticket promedio
WITH ventas_por_producto AS (
SELECT
id_producto,
SUM(cantidad * precio_unitario) AS total_producto
FROM ventas
GROUP BY id_producto
)
SELECT 
id_producto,
CASE
WHEN total_producto > (SELECT AVG(total_producto) FROM ventas_por_producto) THEN 'por encima'
ELSE 'por debajo'
END AS comparacion_producto
FROM ventas_por_producto
ORDER BY total_producto DESC;

-- HALLAZGOS CONCRETOS OBSERVADOS

-- 1:  El producto 1 conforma el 55,9% de la facturacion del mes 3 aunque solo conforma el 11,5% de las ventas del mes
-- 2:  Los clientes 1 y 5 conforman el 73,5% del total facturado del mes, casi 3 veces mas que los clientes 3,2 y 4 juntos
-- 3:  La facturacion por producto esta concentrada en los productos 1 y 3 que quedaron por encima del promedio. Los otros 4 productos quedaron por debajo