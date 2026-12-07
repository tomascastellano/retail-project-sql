-- Módulo 5 - Unidad 1
-- Análisis de ventas por región utilizando CTEs.
-- Autor: Tomas Castellano

-- Objetivo:
-- Identificar las regiones cuyo total de ventas supera
-- el promedio general de las ventas individuales.

-- Se reutilizan los datos del Módulo 4,
-- incorporando regiones ficticias para el análisis.

-- CTE: calcular el total de ventas por región.
WITH ventas_por_region AS (
    SELECT
        r.nombre_region,
        SUM(v.monto) AS total_ventas
    FROM practica_m5_u1.ventas AS v
    INNER JOIN practica_m5_u1.regiones AS r
        ON v.region_id = r.region_id
    GROUP BY r.nombre_region
)

-- Filtrar las regiones que superan el promedio general
-- y ordenar los resultados de mayor a menor.
SELECT
    nombre_region,
    total_ventas
FROM ventas_por_region
WHERE total_ventas > (
    SELECT AVG(monto)
    FROM practica_m5_u1.ventas
)
ORDER BY total_ventas DESC;

-- Interpretación de los resultados:
-- El promedio general de las ventas es de 284.50.
-- Las cuatro regiones superan dicho promedio.
-- Norte presenta el mayor total de ventas (1275),
-- seguida de Oeste (640), Sur (580) y Este (350).
