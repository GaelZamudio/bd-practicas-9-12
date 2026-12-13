# Trabajo individual — alejandro

Responsable: alejandro.

Tres consultas distintas de las colectivas; mínimo una correlacionada. Firma personal y explicación propia del disparador. Revisar duplicados con el ejecutor y también semánticamente.

No repiten las preguntas reservadas por Gael (madres con crías adoptadas, veterinarios con cirugía y tratamiento, hogares que aceptan perros pero no gatos) ni las 27 colectivas del 3.1. Comando: `docker compose run --rm tareas consultas --grupo individual-alejandro`.

## 1 — Pregunta, SQL, álgebra/cálculo, resultado, filas y comprobación

Pregunta: ¿Qué animales fueron devueltos por un adoptante y después los adoptó otra persona?

Correlacionada: la subconsulta usa `d.id_animal`, `d.id_persona` y `d.fecha_adopcion` de la consulta de afuera, así que se evalúa una vez por cada adopción.

SQL: [integrantes/alejandro/01-consulta.sql](alejandro/01-consulta.sql)

```sql
SELECT d.id_animal, a.nombre, a.especie, d.id_persona AS adoptante_actual, d.fecha_adopcion
FROM adopcion d
JOIN animal a ON a.id_animal = d.id_animal
WHERE EXISTS (
    SELECT 1 FROM adopcion p
    WHERE p.id_animal = d.id_animal
      AND p.id_persona <> d.id_persona
      AND p.fecha_devolucion IS NOT NULL
      AND p.fecha_devolucion <= d.fecha_adopcion)
ORDER BY d.fecha_adopcion, d.id_animal;
```

Álgebra relacional (renombrando `adopcion` como d y p):

```text
π d.id_animal, a.nombre, a.especie, d.id_persona, d.fecha_adopcion (
  σ d.id_animal = p.id_animal ∧ p.id_persona ≠ d.id_persona ∧ p.fecha_devolucion ≤ d.fecha_adopcion
    ( ρ d (adopcion) × ρ p (adopcion) )
  ⨝ d.id_animal = a.id_animal ρ a (animal) )
```

Cálculo de tuplas:

```text
{ d.id_animal, a.nombre, a.especie, d.id_persona, d.fecha_adopcion | animal(a) and a.id_animal = d.id_animal and adopcion(d) and exists p ( adopcion(p)
    and p.id_animal = d.id_animal and p.id_persona != d.id_persona
    and p.fecha_devolucion <= d.fecha_adopcion ) }
```

Resultado: **15 filas**.

| id_animal | nombre | especie | adoptante_actual | fecha_adopcion |
| --- | --- | --- | --- | --- |
| 281 | NULL | gato | 250 | 2024-06-08 |
| 476 | NULL | gato | 309 | 2024-08-11 |
| 410 | NULL | perro | 73 | 2024-10-06 |
| 309 | NULL | perro | 254 | 2025-05-13 |
| 222 | Osito | gato | 87 | 2025-07-27 |
| 52 | NULL | perro | 99 | 2025-09-13 |
| 143 | Nube | perro | 204 | 2025-10-03 |
| 160 | Toby | perro | 146 | 2025-10-09 |
| 446 | Firulais | gato | 112 | 2026-02-17 |
| 202 | Michi | perro | 221 | 2026-03-06 |
| 452 | NULL | otro | 140 | 2026-04-16 |
| 318 | Canela | gato | 176 | 2026-06-09 |
| 271 | Kira | perro | 198 | 2026-07-24 |
| 319 | Toby | gato | 122 | 2026-10-23 |
| 251 | NULL | perro | 207 | 2026-10-30 |

Comprobación: Hay 294 adopciones de 279 animales distintos, así que 15 animales tienen dos adopciones; en los 15 casos la primera terminó con devolución antes de la segunda, por eso salen 15 filas. Ejemplo: el gato 281 fue devuelto por la persona 110 (problemas de conducta) y luego lo adoptó la persona 250. Una adopción con `fecha_devolucion` NULL nunca cumple `<=`, así que no cuenta como devuelta.

## 2 — Pregunta, SQL, álgebra/cálculo, resultado, filas y comprobación

Pregunta: ¿Cuántos días tarda en promedio un animal desde su rescate hasta su primera adopción, por especie?

Usa una subconsulta correlacionada en el WHERE para quedarse solo con la **primera** adopción de cada animal y no contar dos veces a los readoptados de la consulta 1.

SQL: [integrantes/alejandro/02-consulta.sql](alejandro/02-consulta.sql)

```sql
SELECT a.especie, COUNT(*) AS adopciones,
       ROUND(AVG(d.fecha_adopcion - r.fecha_hora::date), 1) AS dias_promedio,
       MIN(d.fecha_adopcion - r.fecha_hora::date) AS dias_minimo,
       MAX(d.fecha_adopcion - r.fecha_hora::date) AS dias_maximo
FROM adopcion d
JOIN animal a ON a.id_animal = d.id_animal
JOIN rescate r ON r.id_rescate = a.id_rescate
WHERE d.fecha_adopcion = (
    SELECT MIN(x.fecha_adopcion) FROM adopcion x WHERE x.id_animal = d.id_animal)
GROUP BY a.especie
ORDER BY a.especie;
```

Álgebra relacional con agrupación (γ):

```text
primera ← γ id_animal; MIN(fecha_adopcion) → fecha_adopcion (adopcion)
datos ← π especie, id_animal, (fecha_adopcion − DATE(fecha_hora)) → dias (primera ⨝ animal ⨝ rescate)
γ especie; COUNT(*) → adopciones, ROUND(AVG(dias),1) → dias_promedio, MIN(dias) → dias_minimo, MAX(dias) → dias_maximo (datos)
```

Resultado: **3 filas**.

| especie | adopciones | dias_promedio | dias_minimo | dias_maximo |
| --- | --- | --- | --- | --- |
| perro | 145 | 115.2 | 16 | 348 |
| gato | 106 | 127.1 | 18 | 313 |
| otro | 28 | 112.3 | 18 | 339 |

Comprobación: Las adopciones contadas suman 145 + 106 + 28 = 279, que es el número de animales distintos adoptados (294 adopciones − 15 segundas adopciones). Todos los mínimos son positivos (16–18 días), así que ninguna adopción quedó antes de su rescate.

## 3 — Pregunta, SQL, álgebra/cálculo, resultado, filas y comprobación

Pregunta: ¿Qué animales han pasado por más de un hogar temporal?

Agrupa estancias por animal y con HAVING deja a los que estuvieron en más de un hogar distinto.

SQL: [integrantes/alejandro/03-consulta.sql](alejandro/03-consulta.sql)

```sql
SELECT a.id_animal, a.nombre, a.especie, COUNT(DISTINCT e.id_hogar) AS hogares
FROM animal a
JOIN estancia e ON e.id_animal = a.id_animal
GROUP BY a.id_animal, a.nombre, a.especie
HAVING COUNT(DISTINCT e.id_hogar) > 1
ORDER BY hogares DESC, a.id_animal;
```

Álgebra relacional con agrupación:

```text
π id_animal, nombre, especie, hogares (
  σ hogares > 1 ( γ id_animal, nombre, especie; COUNT(DISTINCT id_hogar) → hogares ( animal ⨝ estancia ) ) )
```

Resultado: **35 filas**.

| id_animal | nombre | especie | hogares |
| --- | --- | --- | --- |
| 1 | NULL | perro | 2 |
| 3 | Rocky | perro | 2 |
| 15 | Nala | perro | 2 |
| 28 | Simba | gato | 2 |
| 45 | Nube | otro | 2 |
| 57 | NULL | perro | 2 |
| 74 | NULL | perro | 2 |
| 77 | Tizón | perro | 2 |
| 83 | Pelusa | gato | 2 |
| 91 | NULL | gato | 2 |
| 93 | NULL | gato | 2 |
| 97 | Tizón | gato | 2 |
| 101 | Maya | perro | 2 |
| 115 | NULL | otro | 2 |
| 124 | Galleta | perro | 2 |
| 128 | Lola | gato | 2 |
| 142 | Pelusa | gato | 2 |
| 156 | NULL | otro | 2 |
| 169 | NULL | perro | 2 |
| 176 | Luna | perro | 2 |
| 189 | Lola | perro | 2 |
| 193 | Pinto | gato | 2 |
| 195 | NULL | perro | 2 |
| 217 | NULL | gato | 2 |
| 232 | Michi | perro | 2 |
| 236 | NULL | perro | 2 |
| 328 | NULL | gato | 2 |
| 352 | NULL | gato | 2 |
| 362 | Coco | perro | 2 |
| 381 | Coco | gato | 2 |
| 417 | Duque | perro | 2 |
| 446 | Firulais | gato | 2 |
| 449 | Mocha | otro | 2 |
| 464 | NULL | gato | 2 |
| 468 | Nube | gato | 2 |

Comprobación: Contando aparte con `SELECT id_animal FROM estancia GROUP BY id_animal HAVING COUNT(DISTINCT id_hogar) > 1` también salen 35 animales, todos con 2 hogares. Se usa `COUNT(DISTINCT id_hogar)` porque un animal puede volver al mismo hogar y eso no es cambiar de hogar.

## Explicación personal de un disparador

La [próxima dosis](../migraciones/huellared/032-trigger-derivado.sql) depende de dos datos que pueden cambiar por separado. Antes de guardar una vacunación, PostgreSQL suma a la fecha de atención el intervalo del catálogo. Si no hay intervalo, deja la fecha en NULL. Cambiar la fecha de una atención actualiza su vacunación. Cambiar el intervalo afecta a todas las aplicaciones de esa vacuna. La [prueba](../pruebas/05-derivado.sql) comprueba ambas rutas y la restauración del intervalo.

## Firma

Alejandro Rojas — escribí, ejecuté y comprobé estas tres consultas sobre la base completa de HuellaRed.
