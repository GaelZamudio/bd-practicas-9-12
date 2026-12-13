# Portabilidad — 2.3

Responsable: Gael Zamudio. Gestores comprobados: PostgreSQL 17.11 y SQLite 3.45.3.
Fecha: 5 de diciembre de 2026. Se compara el mismo contenido completo de las 23 tablas,
más la instantánea normalizada heredada (dos tablas y su vista de reconstrucción).

```sh
docker compose run --rm tareas portabilidad
```

SQLite está incluido en Python y no necesita otro servidor ni volumen. Es uno de los gestores
mencionados por el enunciado. El laboratorio 09-comparacion-gestores no fue suministrado;
la adaptación usa el esquema real heredado y las referencias oficiales citadas al final.
La versión exacta de SQLite puede variar con la imagen de Python; se registra en cada ejecución.

El ejecutor genera [esquema-sqlite.sql](portabilidad/esquema-sqlite.sql) a partir del DDL y 001,
registra la función regexp, carga los valores leídos de una instantánea PostgreSQL y compara
las cinco consultas como multiconjuntos (no ignora duplicados). PRAGMA foreign_key_check e
integrity_check finalizaron sin errores. Se comprobaron rechazos por teléfono inválido,
especie inválida, FK inexistente y longitud excedida. [Resultado real](evidencias/gael/2.3-resultado.json).

| Consulta | Filas PostgreSQL | Filas SQLite | Coincidencia |
|---|---:|---:|---|
| [01-animales-disponibles.sql](portabilidad/01-animales-disponibles.sql) | 75 | 75 | Sí |
| [02-hogares-todas-especies.sql](portabilidad/02-hogares-todas-especies.sql) | 15 | 15 | Sí |
| [03-clinicas-sin-atenciones.sql](portabilidad/03-clinicas-sin-atenciones.sql) | 0 | 0 | Sí |
| [04-animales-por-especie.sql](portabilidad/04-animales-por-especie.sql) | 3 | 3 | Sí |
| [05-vacunacion-cirugia.sql](portabilidad/05-vacunacion-cirugia.sql) | 102 | 102 | Sí |

La consulta de clínicas sin atenciones devuelve cero filas: en esta base completa todas
las clínicas tienen alguna atención. Es un resultado observado, no una consulta omitida.
Los CSV de ambos gestores están conservados en evidencias/gael con prefijo 2.3.

## Cambios de sintaxis y comportamiento

| Origen PostgreSQL | Adaptación SQLite | Naturaleza y límite |
|---|---|---|
| VARCHAR/CHAR con longitud | TEXT + CHECK de longitud | SQLite no aplica longitudes declaradas; STRICT es extensión de SQLite |
| INT y PK explícita | INT en tabla STRICT | Evita INTEGER PRIMARY KEY como alias de rowid y generación implícita de identificador |
| BOOLEAN | INT + CHECK IN (0,1) | SQLite no tiene un tipo booleano separado |
| DATE/TIMESTAMP | Texto ISO + CHECK strftime | No conserva todos los detalles de validación/precisión temporal de PostgreSQL; el conjunto usa segundos sin zona |
| CREATE DOMAIN d_telefono | TEXT y CHECK con regexp | DOMAIN es SQL estándar; SQLite no lo implementa |
| ENUM especie_t | TEXT + CHECK IN | ENUM de PostgreSQL es extensión; se mantiene la lista válida |
| ~ / ~*, btrim | Función regexp registrada por Python; trim | Operadores regulares de PostgreSQL son extensiones; función requerida en cualquier conexión que escriba |
| ALTER TABLE ADD CONSTRAINT | Restricción incorporada en CREATE TABLE | SQLite limita las alteraciones del esquema |
| Índices únicos parciales | CREATE UNIQUE INDEX ... WHERE | Ambos gestores los admiten; extensión no portable a todos los gestores |
| FK y acciones referenciales | Misma definición; PRAGMA foreign_keys=ON por conexión | PK/FK/UNIQUE/CHECK son conceptos estándar; activación SQLite es específica |
| Esquema normalizacion | Prefijo normalizacion_ en nombres | SQLite no ofrece espacios de nombres equivalentes a esquemas PostgreSQL |
| Roles, GRANT y procedimientos | No disponibles como objetos equivalentes | No se simula seguridad de servidor; 4.3/4.4 requerirían lógica de aplicación y control de acceso al archivo |

SELECT, JOIN, EXISTS/NOT EXISTS, GROUP BY, INTERSECT y CAST utilizados por las cinco consultas
son construcciones SQL estándar. La consulta de agrupación convierte especie a TEXT para
ordenar textualmente en ambos gestores: el orden nativo del ENUM de PostgreSQL es distinto.
No se usan funciones PostgreSQL en estas cinco consultas. `||` concatena en ambos gestores
elegidos; en MySQL/MariaDB no debe suponerse ese significado sin revisar el modo SQL.

La adaptación corresponde al modelo operativo heredado y a la normalización 002–003;
la exportación selecciona explícitamente las columnas de ese modelo y tolera columnas
adicionales en PostgreSQL, sin incluirlas en la comparación. También admite tablas vacías.
Las futuras vistas, triggers y procedimientos de José requieren una revisión adicional y
no se presentan aquí como portados. No se pretende que SQLite reproduzca roles de PostgreSQL.

Referencias: [tablas STRICT](https://www.sqlite.org/stricttables.html),
[claves foráneas](https://www.sqlite.org/foreignkeys.html).
