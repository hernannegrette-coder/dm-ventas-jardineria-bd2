# Informe de Verificación de Calidad de Datos (Data Quality)

| ID | Dimensión | Prueba | Esperado | Obtenido | Estado |
| :--- | :--- | :--- | :--- | :--- | :--- |
| DQ-01 | Completitud | Conteo detalle_pedido vs Fact_Ventas | 318 = 318 | 318 = 318 | APROBADO |
| DQ-02 | Integridad | Claves foráneas huérfanas | 0 | 0 | APROBADO |
| DQ-03 | Unicidad | Duplicados ID_producto | 0 | 0 | APROBADO |
| DQ-04 | Exactitud | monto_total_linea = cantidad * precio | 0 errores | 0 errores | APROBADO |
| DQ-05 | Validez | Estados válidos de pedido | 0 inválidos | 0 inválidos | APROBADO |
| DQ-06 | Consistencia | Suma financiera origen vs Data Mart | $217.738,00 | $217.738,00 | APROBADO |
