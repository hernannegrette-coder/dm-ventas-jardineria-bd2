# Data Mart de Ventas - Jardinería (Bases de Datos II)

Implementación integral de una solución de Inteligencia de Negocios (BI) en **MySQL**, transformando el sistema transaccional (OLTP) de la empresa **Jardinería** en un modelo dimensional analítico (OLAP) mediante un proceso ETL automatizado y validado con pruebas de calidad de datos.

* **Institución:** Institución Universitaria Digital de Antioquia (IU Digital)
* **Programa:** Ingeniería de Software y Datos (4.º Semestre)
* **Curso:** Bases de Datos II (`PREICA2602B020061`)
* **Docente:** Carolina Márquez Narváez
* **Equipo:** Grupo 4

## Estructura del Repositorio
* `docs/`: Informes técnicos (EA1, EA2, EA3 e Informe de Calidad de Datos).
* `diagramas/`: Modelo estrella en formato vectorial (`.svg`).
* `sql/01_origen/`: Scripts de creación y carga de la base transaccional.
* `sql/02_staging/`: Scripts del área intermedia de preparación y validación.
* `sql/03_etl_datamart/`: Proceso ETL completo y consultas analíticas OLAP.
* `sql/04_calidad_datos/`: Suite de auditoría y verificación de calidad de datos.
* `backups/`: Respaldos completos de las tres bases de datos.
