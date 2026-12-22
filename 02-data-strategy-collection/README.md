# Fase 2: Data Strategy & Collection

> Para qué sirve: tener los datos dentro de la base de datos, comprobar que han llegado **completos y con el tipo
> correcto**, y unirlos en una sola tabla sobre la que hacer el análisis.

Script: [`sql/01_setup_and_load.sql`](sql/01_setup_and_load.sql)

## Fuente de datos

| Archivo | Periodo | Filas | Tabla |
|---------|---------|-------|-------|
| `data_oct.csv` | octubre 2016 | 31.118 | `data_10` |
| `data_nov.csv` | noviembre 2016 | 30.248 | `data_11` |
| `data_dec.csv` | diciembre 2016 | 37.735 | `data_12` |
| | **Total** | **99.101** | `data_combined` |

Cada fila es una sesión en la web de la Google Merchandise Store (EE. UU.): fecha, canal de captación,
dispositivo, región, páginas vistas, bounce, transacciones e ingresos.

## Pasos

1. **Base de datos** `gms_project` en MySQL 8.0.
2. **Una tabla por mes** con los tipos definidos a mano (`CREATE TABLE`), y las otras dos copiando la
   estructura (`CREATE TABLE ... LIKE`).
3. **Carga** de cada CSV con `LOAD DATA INFILE` desde la carpeta autorizada por `secure_file_priv`.
4. **Unión** de los tres meses en `data_combined` con `UNION ALL`.
5. **Validación**: el número de filas de cada tabla coincide con el de su CSV.

## Decisiones

| Decisión | Por qué |
|----------|---------|
| `fullvisitorid` como texto (`VARCHAR`) | Es un identificador, no una cantidad: nunca se suma ni se promedia. Como número perdería los ceros a la izquierda y algunos valores superan el máximo de `BIGINT`. |
| `transactionrevenue` como `BIGINT` | Los ingresos vienen multiplicados por 10⁶ y llegan a 2.742.050.000, que no cabe en `INT`. |
| `date` y `visitid` como `BIGINT` | Son marcas de tiempo Unix (segundos desde 1970); se convierten a fecha en la exploración. |
| `UNION ALL` y no `UNION` | `UNION` elimina filas repetidas sin avisar. Los posibles duplicados se investigan en la fase de exploración, no se borran a ciegas. Además es más rápido. |
| Validar el recuento de filas tras cada carga | Detecta cargas incompletas o duplicadas antes de empezar el análisis. |

## Summary (EN)

> I loaded three monthly CSV files (99,101 website sessions from October to December 2016) into MySQL. I
> defined the column types by meaning rather than appearance: the visitor ID is stored as text, because it is
> an identifier and some values exceed the BIGINT range, and revenue as BIGINT. I combined the months with
> UNION ALL so that no rows were silently removed, and validated every table by checking its row count against
> the source file.
