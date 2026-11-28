USE dm_jardineria;

-- 1. COMPLETITUD Y CUADRE DE VOLUMEN
SELECT '1. Cuadre de filas Fact_Ventas' AS prueba,
       (SELECT COUNT(*) FROM jardineria.detalle_pedido) AS filas_origen,
       (SELECT COUNT(*) FROM Fact_Ventas) AS filas_datamart,
       CASE WHEN (SELECT COUNT(*) FROM jardineria.detalle_pedido) = (SELECT COUNT(*) FROM Fact_Ventas) 
            THEN 'APROBADO' ELSE 'FALLIDO' END AS estado;

-- 2. INTEGRIDAD REFERENCIAL
SELECT '2. Integridad Referencial (Huérfanos)' AS prueba,
       COUNT(*) AS registros_huerfanos,
       CASE WHEN COUNT(*) = 0 THEN 'APROBADO' ELSE 'FALLIDO' END AS estado
FROM Fact_Ventas f
LEFT JOIN Dim_Producto p ON f.sk_producto = p.sk_producto
LEFT JOIN Dim_Cliente c  ON f.sk_cliente = c.sk_cliente
LEFT JOIN Dim_Tiempo t   ON f.sk_tiempo = t.sk_tiempo
LEFT JOIN Dim_Empleado e ON f.sk_empleado = e.sk_empleado
WHERE p.sk_producto IS NULL OR c.sk_cliente IS NULL OR t.sk_tiempo IS NULL OR e.sk_empleado IS NULL;

-- 3. UNICIDAD DE LLAVES NATURALES
SELECT '3. Unicidad ID_producto en Dim_Producto' AS prueba,
       COUNT(*) - COUNT(DISTINCT ID_producto) AS duplicados,
       CASE WHEN COUNT(*) = COUNT(DISTINCT ID_producto) THEN 'APROBADO' ELSE 'FALLIDO' END AS estado
FROM Dim_Producto;

-- 4. EXACTITUD FINANCIERA
SELECT '4. Consistencia monto_total_linea' AS prueba,
       COUNT(*) AS discrepancias_calculo,
       CASE WHEN COUNT(*) = 0 THEN 'APROBADO' ELSE 'FALLIDO' END AS estado
FROM Fact_Ventas
WHERE ABS(monto_total_linea - (cantidad_vendida * precio_unidad)) > 0.01
   OR cantidad_vendida <= 0 OR precio_unidad < 0;

-- 5. VALIDEZ DE DOMINIO
SELECT '5. Validez de estados' AS prueba,
       COUNT(*) AS registros_invalidos,
       CASE WHEN COUNT(*) = 0 THEN 'APROBADO' ELSE 'FALLIDO' END AS estado
FROM Fact_Ventas
WHERE estado_pedido NOT IN ('Entregado', 'Pendiente', 'Rechazado') OR estado_pedido IS NULL;

-- 6. RECONCILIACIÓN MONETARIA TOTAL
SELECT '6. Cuadre financiero total' AS prueba,
       (SELECT SUM(cantidad * precio_unidad) FROM jardineria.detalle_pedido) AS total_origen,
       (SELECT SUM(monto_total_linea) FROM Fact_Ventas) AS total_datamart,
       CASE WHEN ABS((SELECT SUM(cantidad * precio_unidad) FROM jardineria.detalle_pedido) - 
                     (SELECT SUM(monto_total_linea) FROM Fact_Ventas)) < 0.01 
            THEN 'APROBADO' ELSE 'FALLIDO' END AS estado;
