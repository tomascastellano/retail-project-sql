# Proyecto Retail - Curso SQL Coderhouse

## Descripción del proyecto

Este proyecto fue desarrollado para la segunda preentrega del curso de SQL de Coderhouse.

El objetivo es crear una base de datos para un comercio minorista (retail), utilizando PostgreSQL.

La base de datos permite almacenar información de clientes, productos y ventas.

## Estructura de la base de datos

El proyecto contiene tres tablas:

- **clientes:** almacena los datos de los clientes, incluyendo nombre, email, edad y fecha de registro.
- **productos:** almacena los productos disponibles, sus categorías, precios y stock.
- **ventas:** registra las ventas realizadas, relacionando cada venta con un cliente y un producto.

Se utilizan claves primarias (PRIMARY KEY), claves foráneas (FOREIGN KEY) y restricciones de integridad (CHECK, NOT NULL y UNIQUE).

## Operaciones SQL incluidas

El archivo `retail_project.sql` contiene:

- Creación de las tres tablas mediante sentencias DDL.
- Inserción de cinco registros iniciales por tabla.
- Uso de una transacción con BEGIN y COMMIT.
- Actualización de precios de productos de la categoría Tecnología mediante UPDATE con WHERE.
- Eliminación de una venta de prueba mediante DELETE con WHERE.
- Consultas SELECT para verificar los datos.

## Instrucciones de ejecución

1. Crear una base de datos en PostgreSQL llamada `retail_project`.
2. Abrir DBeaver o pgAdmin.
3. Conectarse a la base de datos `retail_project`.
4. Abrir el archivo `retail_project.sql`.
5. Ejecutar el script completo, desde el principio, sobre una base de datos vacía.

El script creará las tablas, insertará los datos iniciales y realizará las operaciones de actualización y eliminación.

## Tecnologías utilizadas

- PostgreSQL
- DBeaver
- SQL
- GitHub

**Curso:** SQL - Coderhouse

**Entrega:** Preentrega 2 - Tablas principales con restricciones y datos iniciales



---

# Pre-entrega 4 - Consultas multicapa para análisis de negocio

## Objetivo

Aplicar consultas SQL que permitan obtener información relevante para la toma de decisiones comerciales, utilizando múltiples tablas, funciones de agregación, subconsultas y filtros.

## Archivos de la pre-entrega

- `datos-practica-modulo4.sql`: creación de las tablas y carga de los datos de práctica.
- `pre-entrega-modulo4.sql`: resolución de las tres consultas de negocio solicitadas.

## Estructura de la base de datos

Para esta actividad se utiliza el esquema independiente `practica_m4`, compuesto por cuatro tablas:

| Tabla | Descripción | Registros |
|---|---|---:|
| categorias | Categorías de productos | 3 |
| clientes | Clientes registrados | 5 |
| productos | Productos disponibles y sus precios | 10 |
| ventas | Operaciones de compra realizadas | 10 |

Las tablas se relacionan mediante claves primarias (PRIMARY KEY) y claves foráneas (FOREIGN KEY).

## Consultas desarrolladas

### 1. Rentabilidad por categoría

Identifica las categorías que generan mayores ingresos, mostrando el total de unidades vendidas y los ingresos obtenidos.

Se utilizan INNER JOIN, SUM, GROUP BY, HAVING y ORDER BY.

Se estableció un umbral de $500 para identificar las categorías con mayores ingresos dentro del conjunto de datos de práctica.

El análisis calcula ingresos y no rentabilidad neta, debido a que no se dispone de información sobre los costos ni de precios históricos de venta.

Resultados obtenidos:

| Categoría | Unidades vendidas | Ingreso total |
|---|---:|---:|
| Tecnología | 6 | $1.875 |
| Deportes | 7 | $850 |

### 2. Clientes sin compras

Identifica clientes registrados que todavía no realizaron ninguna compra, con el objetivo de orientar campañas comerciales destinadas a incentivar su primera compra.

Se utilizan LEFT JOIN, IS NULL, SUM, COALESCE y GROUP BY.

Resultados obtenidos:

| Cliente | Unidades compradas |
|---|---:|
| Elena | 0 |

### 3. Top de compras por cliente

Identifica el producto comprado con mayor frecuencia por cada cliente y la fecha de su última transacción.

Se utilizan INNER JOIN, subconsultas correlacionadas, COUNT, GROUP BY, MAX, ORDER BY y LIMIT.

El producto más comprado se determina por la cantidad de operaciones de compra y no por la cantidad de unidades adquiridas.

En caso de empate, se utiliza el orden alfabético del producto y luego su identificador.

Se incluyen únicamente los clientes que realizaron compras.

Resultados obtenidos:

| Cliente | Producto más comprado | Última transacción |
|---|---|---|
| Ana | Mouse | 2024-04-10 |
| Bruno | Bicicleta | 2024-04-02 |
| Carla | Pelota | 2024-05-01 |
| Diego | Monitor | 2024-05-04 |

## Instrucciones de ejecución

1. Crear o seleccionar una base de datos en PostgreSQL.
2. Conectarse mediante DBeaver o pgAdmin.
3. Ejecutar el archivo `datos-practica-modulo4.sql` para crear el esquema, las tablas y cargar los datos.
4. Abrir el archivo `pre-entrega-modulo4.sql`.
5. Ejecutar las tres consultas y verificar sus resultados.

El script de preparación de datos debe ejecutarse una sola vez sobre una base de datos que no contenga las tablas del esquema `practica_m4`.

Si las tablas y los datos de práctica ya están cargados, se puede ejecutar directamente el archivo `pre-entrega-modulo4.sql`.

## Conocimientos aplicados

- INNER JOIN y LEFT JOIN.
- Alias de tablas y columnas.
- Funciones de agregación: SUM, COUNT y MAX.
- Agrupación de datos mediante GROUP BY.
- Filtrado de resultados mediante WHERE y HAVING.
- Manejo de valores NULL mediante IS NULL y COALESCE.
- Subconsultas correlacionadas.
- Ordenamiento y limitación de resultados.
- Documentación y buenas prácticas de SQL.

## Verificación

Las tres consultas fueron ejecutadas correctamente en PostgreSQL mediante DBeaver y sus resultados fueron verificados.

**Autor:** Tomas Castellano

**Curso:** SQL - Coderhouse

**Entrega:** Pre-entrega 4 - Consultas multicapa para análisis de negocio.

---

## Módulo 5 - Unidad 1: Análisis de ventas con CTEs

### Objetivo

Identificar las regiones cuyo total de ventas supera el promedio
general de las ventas individuales, utilizando expresiones de
tabla comunes (CTEs) y subconsultas.

### Archivos

- `modulo_5/analisis_ctes.sql`: consulta principal de la actividad.
- `modulo_5/datos_practica_m5_u1.sql`: creación de tablas y carga
  de datos necesarios para reproducir el ejercicio.

### Preparación de los datos

Se reutilizaron los datos del Módulo 4, creando un esquema
independiente llamado `practica_m5_u1`.

Se incorporaron regiones ficticias utilizando los identificadores
de los clientes y se calculó el monto de cada venta multiplicando
el precio del producto por la cantidad vendida.

| Tabla | Cantidad de registros |
|---|---:|
| regiones | 4 |
| productos | 10 |
| ventas | 10 |

### Resultados obtenidos

El promedio general de las ventas individuales fue de 284,50.

| Región | Total de ventas |
|---|---:|
| Norte | 1275,00 |
| Oeste | 640,00 |
| Sur | 580,00 |
| Este | 350,00 |

Las cuatro regiones superaron el promedio general.
Norte presentó el mayor total de ventas.

El filtro compara los totales regionales con el promedio de
las ventas individuales, no con el promedio de los totales
por región.

### Conceptos aplicados

- Expresiones de tabla comunes (CTEs).
- WITH.
- INNER JOIN.
- Funciones de agregación (SUM y AVG).
- GROUP BY.
- Subconsultas.
- Filtrado mediante WHERE.
- Ordenamiento mediante ORDER BY DESC.

### Instrucciones de ejecución

Para reproducir la actividad en PostgreSQL desde una
base de datos sin los esquemas de práctica, ejecutar
los archivos en el siguiente orden:

1. `datos-practica-modulo4.sql`
2. `modulo_5/datos_practica_m5_u1.sql`
3. `modulo_5/analisis_ctes.sql`

Si los esquemas y sus datos ya existen, no es necesario
volver a ejecutar los archivos de preparación.

La consulta principal fue ejecutada y verificada
correctamente en PostgreSQL utilizando DBeaver.
