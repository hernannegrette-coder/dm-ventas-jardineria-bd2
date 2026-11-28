/* =====================================================================
   CIFRAS DE LA ENTREGA 1 CALCULADAS SOBRE STAGING
   Ejecutar despues de staging_jardineria_mysql.sql.
   Estas son las cifras que realmente tiene el modelo (110 pedidos y
   285 lineas), para comparar con las del documento de la entrega 1.
   ===================================================================== */
USE staging_jardineria;

SELECT 'pedidos' AS cifra, COUNT(*) AS valor FROM stg_pedido
UNION ALL SELECT 'lineas de detalle', COUNT(*) FROM stg_detalle_pedido
UNION ALL SELECT 'pedidos entregados', COUNT(*) FROM stg_pedido WHERE estado = 'Entregado'
UNION ALL SELECT 'pedidos pendientes', COUNT(*) FROM stg_pedido WHERE estado = 'Pendiente'
UNION ALL SELECT 'pedidos rechazados', COUNT(*) FROM stg_pedido WHERE estado = 'Rechazado'
UNION ALL SELECT 'valor total vendido', SUM(cantidad * precio_unidad) FROM stg_detalle_pedido
UNION ALL SELECT 'valor de pedidos rechazados', SUM(d.cantidad * d.precio_unidad)
          FROM stg_detalle_pedido d JOIN stg_pedido p ON p.id_pedido = d.id_pedido
          WHERE p.estado = 'Rechazado'
UNION ALL SELECT 'ventas 2008 (todos los pedidos)', SUM(d.cantidad * d.precio_unidad)
          FROM stg_detalle_pedido d JOIN stg_pedido p ON p.id_pedido = d.id_pedido
          WHERE YEAR(p.fecha_pedido) = 2008
UNION ALL SELECT 'ventas 2008 (sin rechazados)', SUM(d.cantidad * d.precio_unidad)
          FROM stg_detalle_pedido d JOIN stg_pedido p ON p.id_pedido = d.id_pedido
          WHERE YEAR(p.fecha_pedido) = 2008 AND p.estado <> 'Rechazado'
UNION ALL SELECT 'productos sin ventas', COUNT(*) FROM stg_producto
          WHERE id_producto NOT IN (SELECT id_producto FROM stg_detalle_pedido)
UNION ALL SELECT 'nombres de producto distintos', COUNT(DISTINCT nombre) FROM stg_producto
UNION ALL SELECT 'productos con nombre repetido', COUNT(*) FROM stg_producto
          WHERE nombre IN (SELECT nombre FROM stg_producto GROUP BY nombre HAVING COUNT(*) > 1)
UNION ALL SELECT 'pedidos sin detalle', COUNT(*) FROM stg_pedido
          WHERE id_pedido NOT IN (SELECT id_pedido FROM stg_detalle_pedido)
UNION ALL SELECT 'lineas con precio distinto al de lista', COUNT(*)
          FROM stg_detalle_pedido d JOIN stg_producto p ON p.id_producto = d.id_producto
          WHERE d.precio_unidad <> p.precio_venta
UNION ALL SELECT 'representantes de ventas distintos', COUNT(DISTINCT id_empleado_rep_ventas) FROM stg_cliente;

-- Ventas por año (todos los pedidos)
SELECT YEAR(p.fecha_pedido) AS anio, SUM(d.cantidad * d.precio_unidad) AS valor
FROM stg_detalle_pedido d JOIN stg_pedido p ON p.id_pedido = d.id_pedido
GROUP BY YEAR(p.fecha_pedido) ORDER BY valor DESC;

-- Dos productos mas vendidos
SELECT d.id_producto, pr.nombre, SUM(d.cantidad) AS unidades
FROM stg_detalle_pedido d JOIN stg_producto pr ON pr.id_producto = d.id_producto
GROUP BY d.id_producto, pr.nombre ORDER BY unidades DESC LIMIT 2;

-- Productos por categoria
SELECT c.desc_categoria, COUNT(p.id_producto) AS productos
FROM stg_categoria_producto c LEFT JOIN stg_producto p ON p.id_categoria = c.id_categoria
GROUP BY c.desc_categoria ORDER BY productos DESC;
