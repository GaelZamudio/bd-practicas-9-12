# Rendimiento e índices — 3.3

Responsable: Gael Zamudio. Fecha: 5 de diciembre de 2026. PostgreSQL 17.11 en contenedor Docker.
Resultados reales del ejecutor; no representan una garantía de aceleración en otros equipos.

```sh
docker compose run --rm tareas rendimiento
```

## Diseño y orden

El esquema aislado rendimiento contiene 100,000 rescates sintéticos. El patrón es determinista:
1,000 zonas experimentales, tres tipos de ingreso y fechas entre 2024 y 2025. No se confunden
con el catálogo operativo. La consulta pregunta por los rescates de la zona experimental 42;
devuelve 100 filas (0.1 % de la tabla). El patrón usa una pregunta de filtro del dominio.

[060](rendimiento/060-tabla-experimental.sql) crea y carga la tabla; se ejecuta ANALYZE y cinco
EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) antes de crear el índice. Después [061](rendimiento/061-indice-zona.sql)
crea el índice de id_zona, se repite ANALYZE y se miden cinco ejecuciones de la misma consulta.
No se desactiva Seq Scan ni se fuerza el optimizador. Las migraciones experimentales no entran
en el migrador ordinario para no contaminar la medición inicial. Las mediciones no son de caché
fría: se conserva cada repetición y se usa la mediana para reducir ruido.

## Planes y tiempos

| Medida | Sin índice | Con índice |
|---|---:|---:|
| Mediana Execution Time, cinco ejecuciones | 4.169 ms | 0.123 ms |
| Operadores | Seq Scan | Bitmap Heap Scan, Bitmap Index Scan |

Factor tiempo anterior / posterior: **33.89**.
El índice permite localizar las 100 filas de una zona sin recorrer todos los rescates.
[Plan anterior](evidencias/gael/3.3-antes-3.json) y [posterior](evidencias/gael/3.3-despues-3.json)
son ejecuciones reales; las cinco repeticiones de cada fase están en la misma carpeta.

## Consulta que no aprovecha el índice

[Agrupar por tipo_ingreso](rendimiento/02-sin-indice.sql) necesita leer todas las filas y una
columna no cubierta por el índice de id_zona. Los operadores observados fueron
Aggregate, Seq Scan. [Plan real](evidencias/gael/3.3-sin-aprovechar.json).

## Costo

Tamaño del índice: **704,512 bytes** (688 KiB), medido con pg_relation_size.
Se crearon dos tablas vacías con la misma PK y columnas. Solo una conserva el índice secundario.
Se insertaron los mismos 100,000 registros en cada una, tres veces, truncando entre mediciones
y alternando el orden de las tablas; la mediana fue:

| INSERT masivo | Tiempo |
|---|---:|
| Sin índice secundario | 182.779 ms |
| Con índice secundario | 285.505 ms |

Mantener el índice cuesta escritura adicional y espacio. Los tiempos corresponden a
Execution Time de EXPLAIN ANALYZE, no incluyen el viaje del cliente ni el COMMIT externo.
Las tablas de inserción se eliminan al acabar; permanece la tabla experimental indexada.
[Resumen y repeticiones](evidencias/gael/3.3-resultado.json).

EXPLAIN es específico del gestor. [Referencia PostgreSQL](https://www.postgresql.org/docs/17/sql-explain.html).
