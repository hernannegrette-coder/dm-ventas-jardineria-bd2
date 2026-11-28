-- ============================================================================
-- SCRIPT 03: CONSULTAS ANALÍTICAS (OLAP) SOBRE DM_Jardineria
-- ============================================================================
USE DM_Jardineria;

-- 1. Ventas, costos y rentabilidad por Categoría de Producto
SELECT
    p.categoria,
    COUNT(h.sk_venta) AS lineas_pedido,
    SUM(h.cantidad) AS unidades_vendidas,
    SUM(h.total_venta) AS ingresos_totales,
    SUM(h.costo_total) AS costos_totales,
    SUM(h.margen_ganancia) AS margen_neto,
    ROUND((SUM(h.margen_ganancia) / SUM(h.total_venta)) * 100, 2) AS porcentaje_margen
FROM Hechos_Ventas h
INNER JOIN Dim_Producto p ON h.sk_producto = p.sk_producto
GROUP BY p.categoria
ORDER BY ingresos_totales DESC;

-- 2. Desempeño comercial por Representante de Ventas y Oficina
SELECT
    e.nombre_completo AS representante_ventas,
    e.ciudad_oficina,
    e.pais_oficina,
    COUNT(DISTINCT h.codigo_pedido) AS pedidos_gestionados,
    SUM(h.cantidad) AS unidades_colocadas,
    SUM(h.total_venta) AS ventas_totales,
    SUM(h.margen_ganancia) AS margen_generado
FROM Hechos_Ventas h
INNER JOIN Dim_Empleado e ON h.sk_empleado = e.sk_empleado
GROUP BY e.nombre_completo, e.ciudad_oficina, e.pais_oficina
ORDER BY ventas_totales DESC;

-- 3. Evolución mensual de ingresos y margen de ganancia
SELECT
    t.anio,
    t.mes,
    t.nombre_mes,
    SUM(h.cantidad) AS unidades,
    SUM(h.total_venta) AS ventas_mensuales,
    SUM(h.margen_ganancia) AS margen_mensual
FROM Hechos_Ventas h
INNER JOIN Dim_Tiempo t ON h.sk_tiempo = t.sk_tiempo
GROUP BY t.anio, t.mes, t.nombre_mes
ORDER BY t.anio, t.mes;

-- 4. Ranking de Clientes por volumen de compra
SELECT
    c.nombre_cliente,
    c.ciudad,
    c.pais,
    c.limite_credito,
    SUM(h.total_venta) AS total_comprado,
    SUM(h.margen_ganancia) AS margen_aportado
FROM Hechos_Ventas h
INNER JOIN Dim_Cliente c ON h.sk_cliente = c.sk_cliente
GROUP BY c.nombre_cliente, c.ciudad, c.pais, c.limite_credito
ORDER BY total_comprado DESC;
