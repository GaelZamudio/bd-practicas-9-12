# Consultas de HuellaRed — 3.1

Responsable: Alejandro. SQL ejecutado sobre la base completa (480 animales); los resultados de RelaX usan otra muestra.

## 01. proyeccion

Requisito: DISTINCT.

Pregunta: ¿Qué diagnósticos distintos se han registrado en los tratamientos?

SQL: [archivo](consultas/01-proyeccion.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:01:inicio -->
# practica9-12/consultas/01-proyeccion.sql / 1

¿Qué diagnósticos distintos se han registrado en los tratamientos?

```sql

SELECT DISTINCT diagnostico
FROM tratamiento
ORDER BY diagnostico;

```

Filas: 9
| diagnostico |
| --- |
| Conjuntivitis |
| Desnutrición |
| Herida infectada |
| Infección respiratoria |
| Moquillo |
| Otitis |
| Parvovirosis |
| Parásitos intestinales |
| Sarna sarcóptica |

<!-- resultado:01:fin -->

Comprobación manual del resultado: `SELECT COUNT(DISTINCT diagnostico) FROM tratamiento` también da 9, aunque la tabla tiene 340 tratamientos; DISTINCT quitó las repeticiones del mismo diagnóstico.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 02. duplicados-orden

Requisito: ORDER BY con dos o más columnas.

Pregunta: ¿Qué animales están disponibles para adopción, ordenados por especie y del más joven al más viejo?

SQL: [archivo](consultas/02-duplicados-orden.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:02:inicio -->
# practica9-12/consultas/02-duplicados-orden.sql / 1

¿Qué animales están disponibles para adopción, ordenados por especie y del más joven al más viejo?

```sql

SELECT id_animal, nombre, especie, fecha_nacimiento_aprox
FROM animal
WHERE estado_actual = 'disponible_adopcion'
ORDER BY especie, fecha_nacimiento_aprox DESC NULLS LAST, id_animal;

```

Filas: 75
| id_animal | nombre | especie | fecha_nacimiento_aprox |
| --- | --- | --- | --- |
| 278 | Pinto | perro | 2025-06-18 |
| 67 | Galleta | perro | 2024-11-20 |
| 308 | NULL | perro | 2024-10-17 |
| 355 | Mishi | perro | 2024-09-18 |
| 391 | Tizón | perro | 2024-07-27 |
| 456 | Princesa | perro | 2024-06-14 |
| 431 | NULL | perro | 2023-11-30 |
| 317 | NULL | perro | 2023-06-27 |
| 402 | Galleta | perro | 2023-01-25 |
| 480 | NULL | perro | 2022-11-13 |
| 62 | Canela | perro | 2022-06-06 |
| 248 | Duque | perro | 2022-02-11 |
| 232 | Michi | perro | 2021-07-03 |
| 164 | Bella | perro | 2019-10-13 |
| 147 | NULL | perro | 2019-07-25 |
| 340 | Michi | perro | 2019-02-11 |
| 291 | Rufo | perro | 2018-09-23 |
| 234 | Tizón | perro | 2018-03-31 |
| 38 | Max | perro | 2017-10-29 |
| 460 | NULL | perro | 2017-10-06 |
| 26 | Osito | perro | 2017-10-05 |
| 54 | NULL | perro | 2017-09-05 |
| 211 | Firulais | perro | 2016-10-29 |
| 448 | NULL | perro | 2016-10-19 |
| 16 | NULL | perro | 2016-05-26 |
| 259 | NULL | perro | 2016-05-04 |
| 182 | NULL | perro | 2016-03-19 |
| 437 | Mocha | perro | 2015-03-09 |
| 461 | Bruno | perro | 2014-09-05 |
| 416 | NULL | perro | 2014-04-29 |
| 66 | Mishi | perro | 2014-03-20 |
| 153 | NULL | perro | 2014-03-11 |
| 71 | Trueno | perro | 2013-09-25 |
| 36 | Mishi | perro | NULL |
| 102 | NULL | perro | NULL |
| 113 | NULL | perro | NULL |
| 155 | NULL | perro | NULL |
| 162 | NULL | perro | NULL |
| 168 | Osito | perro | NULL |
| 184 | Bruno | perro | NULL |
| 361 | NULL | perro | NULL |
| 362 | Coco | perro | NULL |
| 325 | NULL | gato | 2025-07-19 |
| 138 | NULL | gato | 2023-02-16 |
| 60 | Gordo | gato | 2021-04-14 |
| 302 | Bruno | gato | 2021-01-19 |
| 237 | NULL | gato | 2018-12-27 |
| 354 | Tizón | gato | 2018-07-30 |
| 224 | NULL | gato | 2018-01-20 |
| 381 | Coco | gato | 2017-10-20 |
| 312 | Luna | gato | 2017-10-11 |
| 360 | Toby | gato | 2017-08-16 |
| 172 | Osito | gato | 2017-06-29 |
| 469 | NULL | gato | 2016-06-01 |
| 235 | Nala | gato | 2016-05-26 |
| 275 | Coco | gato | 2015-11-04 |
| 272 | Pelusa | gato | 2015-04-11 |
| 144 | Lola | gato | 2013-11-26 |
| 33 | Pelusa | gato | NULL |
| 64 | Bella | gato | NULL |
| 181 | NULL | gato | NULL |
| 219 | NULL | gato | NULL |
| 253 | Galleta | gato | NULL |
| 262 | NULL | gato | NULL |
| 276 | Osito | gato | NULL |
| 285 | Bella | gato | NULL |
| 371 | Mishi | gato | NULL |
| 378 | Simba | gato | NULL |
| 445 | Bruno | gato | NULL |
| 479 | NULL | gato | NULL |
| 346 | Michi | otro | 2020-03-11 |
| 337 | Michi | otro | 2017-12-26 |
| 140 | Osito | otro | 2015-05-24 |
| 9 | Nube | otro | NULL |
| 263 | Pinto | otro | NULL |

<!-- resultado:02:fin -->

Comprobación manual del resultado: Salen 75 animales disponibles: 42 perros, 28 gatos y 5 de otra especie, antes de aplicar el umbral de la consulta 10. Dentro de cada especie primero van las fechas más recientes y al final las fechas NULL.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 03. condiciones-like

Requisito: LIKE.

Pregunta: ¿Qué rescates ocurrieron afuera de una escuela?

SQL: [archivo](consultas/03-condiciones-like.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:03:inicio -->
# practica9-12/consultas/03-condiciones-like.sql / 1

¿Qué rescates ocurrieron afuera de una escuela?

```sql

SELECT id_rescate, descripcion_lugar, fecha_hora, tipo_ingreso
FROM rescate
WHERE descripcion_lugar LIKE 'Afuera de una escuela%'
ORDER BY fecha_hora, id_rescate;

```

Filas: 44
| id_rescate | descripcion_lugar | fecha_hora | tipo_ingreso |
| --- | --- | --- | --- |
| 150 | Afuera de una escuela, colonia Santa María la Ribera | 2023-11-01 22:46:41 | reporte_ciudadano |
| 125 | Afuera de una escuela, colonia Daniel Garza | 2023-11-05 19:25:19 | reporte_ciudadano |
| 417 | Afuera de una escuela, colonia Santa Fe | 2023-11-06 22:33:24 | rescate_en_calle |
| 324 | Afuera de una escuela, colonia Guerrero | 2023-11-08 16:14:53 | entrega_voluntaria |
| 339 | Afuera de una escuela, colonia Jardín Balbuena | 2023-11-20 17:18:37 | reporte_ciudadano |
| 349 | Afuera de una escuela, colonia San Francisco Tlaltenco | 2023-11-26 13:20:05 | rescate_en_calle |
| 128 | Afuera de una escuela, colonia Santa Úrsula Coapa | 2023-11-26 15:53:52 | entrega_voluntaria |
| 338 | Afuera de una escuela, colonia Jardines del Pedregal | 2023-12-31 06:24:57 | reporte_ciudadano |
| 411 | Afuera de una escuela, colonia Aragón La Villa | 2024-01-26 10:18:31 | rescate_en_calle |
| 42 | Afuera de una escuela, colonia San Mateo Tlaltenango | 2024-01-30 10:10:13 | rescate_en_calle |
| 175 | Afuera de una escuela, colonia Juventino Rosas | 2024-02-09 14:06:24 | reporte_ciudadano |
| 48 | Afuera de una escuela, colonia Pueblo Nuevo Alto | 2024-02-13 12:35:42 | reporte_ciudadano |
| 252 | Afuera de una escuela, colonia Martín Carrera | 2024-02-27 16:42:36 | rescate_en_calle |
| 393 | Afuera de una escuela, colonia Del Gas | 2024-03-22 18:45:39 | rescate_en_calle |
| 7 | Afuera de una escuela, colonia Santa Cruz Atoyac | 2024-05-14 10:45:50 | rescate_en_calle |
| 379 | Afuera de una escuela, colonia Ajusco | 2024-07-05 14:32:51 | rescate_en_calle |
| 208 | Afuera de una escuela, colonia Narvarte Poniente | 2024-07-19 16:55:32 | rescate_en_calle |
| 157 | Afuera de una escuela, colonia Santa Úrsula Coapa | 2024-12-02 18:33:59 | rescate_en_calle |
| 185 | Afuera de una escuela, colonia Santa Catarina | 2024-12-16 15:46:32 | reporte_ciudadano |
| 392 | Afuera de una escuela, colonia Martín Carrera | 2024-12-26 11:25:43 | reporte_ciudadano |
| 23 | Afuera de una escuela, colonia San Gregorio Atlapulco | 2025-02-14 06:47:02 | rescate_en_calle |
| 299 | Afuera de una escuela, colonia Del Gas | 2025-05-09 12:23:06 | rescate_en_calle |
| 358 | Afuera de una escuela, colonia Morelos | 2025-05-14 15:21:55 | rescate_en_calle |
| 1 | Afuera de una escuela, colonia Portales Norte | 2025-05-31 21:33:23 | rescate_en_calle |
| 396 | Afuera de una escuela, colonia Olivar del Conde | 2025-06-01 20:35:12 | rescate_en_calle |
| 27 | Afuera de una escuela, colonia Constitución de 1917 | 2025-06-23 17:19:11 | entrega_voluntaria |
| 167 | Afuera de una escuela, colonia Narvarte Poniente | 2025-08-02 10:29:18 | reporte_ciudadano |
| 197 | Afuera de una escuela, colonia Centro | 2025-08-12 20:13:41 | rescate_en_calle |
| 148 | Afuera de una escuela, colonia Granjas Modernas | 2025-09-12 17:27:38 | rescate_en_calle |
| 400 | Afuera de una escuela, colonia San Bernabé Ocotepec | 2025-10-01 06:10:03 | rescate_en_calle |
| 228 | Afuera de una escuela, colonia San Felipe de Jesús | 2025-10-22 11:27:26 | entrega_voluntaria |
| 245 | Afuera de una escuela, colonia Observatorio | 2025-12-07 22:23:14 | rescate_en_calle |
| 176 | Afuera de una escuela, colonia Providencia | 2026-01-24 07:44:35 | reporte_ciudadano |
| 333 | Afuera de una escuela, colonia Romero Rubio | 2026-02-17 09:00:05 | rescate_en_calle |
| 21 | Afuera de una escuela, colonia Tacuba | 2026-02-26 21:08:29 | rescate_en_calle |
| 168 | Afuera de una escuela, colonia Copilco El Alto | 2026-03-05 11:31:39 | rescate_en_calle |
| 239 | Afuera de una escuela, colonia San Bernabé Ocotepec | 2026-03-10 10:00:16 | rescate_en_calle |
| 331 | Afuera de una escuela, colonia Del Mar | 2026-03-23 10:42:08 | rescate_en_calle |
| 212 | Afuera de una escuela, colonia Clavería | 2026-04-18 19:49:09 | rescate_en_calle |
| 251 | Afuera de una escuela, colonia Portales Norte | 2026-04-28 16:22:17 | reporte_ciudadano |
| 278 | Afuera de una escuela, colonia Ángel Zimbrón | 2026-05-16 10:09:18 | entrega_voluntaria |
| 16 | Afuera de una escuela, colonia Fuentes del Pedregal | 2026-07-09 09:00:35 | rescate_en_calle |
| 325 | Afuera de una escuela, colonia Jardín Balbuena | 2026-09-09 10:26:32 | entrega_voluntaria |
| 391 | Afuera de una escuela, colonia Santa María la Ribera | 2026-10-10 21:28:22 | reporte_ciudadano |

<!-- resultado:03:fin -->

Comprobación manual del resultado: Contando con `position('escuela' in descripcion_lugar) > 0` también salen 44 rescates, así que el patrón LIKE no dejó fuera ninguno ni metió de más.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 04. condiciones-between

Requisito: BETWEEN.

Pregunta: ¿Qué tratamientos duraron entre 30 y 45 días, ambos incluidos?

SQL: [archivo](consultas/04-condiciones-between.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:04:inicio -->
# practica9-12/consultas/04-condiciones-between.sql / 1

¿Qué tratamientos duraron entre 30 y 45 días, ambos incluidos?

```sql

SELECT id_animal, num_atencion, diagnostico, duracion_dias
FROM tratamiento
WHERE duracion_dias BETWEEN 30 AND 45
ORDER BY duracion_dias, id_animal, num_atencion;

```

Filas: 91
| id_animal | num_atencion | diagnostico | duracion_dias |
| --- | --- | --- | --- |
| 31 | 3 | Sarna sarcóptica | 30 |
| 78 | 1 | Parvovirosis | 30 |
| 277 | 1 | Herida infectada | 30 |
| 279 | 2 | Conjuntivitis | 30 |
| 309 | 2 | Desnutrición | 30 |
| 376 | 1 | Otitis | 30 |
| 427 | 2 | Sarna sarcóptica | 30 |
| 24 | 3 | Desnutrición | 31 |
| 45 | 3 | Herida infectada | 31 |
| 100 | 1 | Parvovirosis | 31 |
| 313 | 6 | Desnutrición | 31 |
| 10 | 2 | Infección respiratoria | 32 |
| 65 | 1 | Sarna sarcóptica | 32 |
| 105 | 3 | Moquillo | 32 |
| 108 | 1 | Herida infectada | 32 |
| 187 | 1 | Desnutrición | 32 |
| 288 | 1 | Moquillo | 32 |
| 339 | 3 | Desnutrición | 32 |
| 352 | 4 | Parvovirosis | 32 |
| 425 | 3 | Desnutrición | 32 |
| 439 | 1 | Sarna sarcóptica | 32 |
| 466 | 2 | Sarna sarcóptica | 32 |
| 479 | 1 | Parásitos intestinales | 32 |
| 133 | 3 | Parvovirosis | 33 |
| 305 | 1 | Infección respiratoria | 33 |
| 367 | 4 | Parvovirosis | 33 |
| 109 | 5 | Sarna sarcóptica | 34 |
| 286 | 3 | Desnutrición | 34 |
| 416 | 3 | Sarna sarcóptica | 34 |
| 446 | 3 | Conjuntivitis | 34 |
| 113 | 2 | Herida infectada | 35 |
| 117 | 5 | Moquillo | 35 |
| 236 | 3 | Infección respiratoria | 35 |
| 318 | 3 | Herida infectada | 35 |
| 410 | 3 | Herida infectada | 35 |
| 4 | 1 | Conjuntivitis | 36 |
| 16 | 3 | Otitis | 36 |
| 134 | 1 | Infección respiratoria | 36 |
| 164 | 1 | Moquillo | 36 |
| 258 | 3 | Sarna sarcóptica | 36 |
| 301 | 2 | Moquillo | 36 |
| 399 | 4 | Moquillo | 36 |
| 87 | 4 | Conjuntivitis | 37 |
| 107 | 2 | Conjuntivitis | 37 |
| 123 | 4 | Parvovirosis | 37 |
| 278 | 3 | Parásitos intestinales | 37 |
| 41 | 3 | Parvovirosis | 38 |
| 43 | 3 | Otitis | 38 |
| 202 | 2 | Parásitos intestinales | 38 |
| 268 | 2 | Parásitos intestinales | 38 |
| 395 | 3 | Sarna sarcóptica | 38 |
| 425 | 1 | Parásitos intestinales | 38 |
| 467 | 2 | Herida infectada | 38 |
| 100 | 2 | Moquillo | 39 |
| 130 | 2 | Moquillo | 39 |
| 238 | 2 | Parásitos intestinales | 39 |
| 426 | 3 | Moquillo | 39 |
| 11 | 5 | Sarna sarcóptica | 40 |
| 99 | 2 | Parásitos intestinales | 40 |
| 177 | 2 | Herida infectada | 40 |
| 229 | 4 | Desnutrición | 40 |
| 236 | 1 | Herida infectada | 40 |
| 333 | 2 | Parásitos intestinales | 40 |
| 369 | 2 | Herida infectada | 40 |
| 412 | 3 | Sarna sarcóptica | 40 |
| 433 | 1 | Conjuntivitis | 40 |
| 83 | 4 | Infección respiratoria | 41 |
| 128 | 3 | Sarna sarcóptica | 41 |
| 128 | 4 | Moquillo | 41 |
| 207 | 1 | Parásitos intestinales | 41 |
| 211 | 1 | Parvovirosis | 41 |
| 13 | 6 | Conjuntivitis | 42 |
| 44 | 2 | Desnutrición | 42 |
| 199 | 3 | Desnutrición | 42 |
| 267 | 2 | Conjuntivitis | 42 |
| 19 | 1 | Otitis | 43 |
| 239 | 2 | Otitis | 43 |
| 416 | 2 | Desnutrición | 43 |
| 432 | 2 | Sarna sarcóptica | 43 |
| 98 | 3 | Sarna sarcóptica | 44 |
| 182 | 2 | Otitis | 44 |
| 253 | 3 | Infección respiratoria | 44 |
| 265 | 1 | Desnutrición | 44 |
| 337 | 3 | Moquillo | 44 |
| 363 | 2 | Moquillo | 44 |
| 379 | 5 | Parásitos intestinales | 44 |
| 147 | 1 | Desnutrición | 45 |
| 168 | 1 | Infección respiratoria | 45 |
| 308 | 5 | Herida infectada | 45 |
| 328 | 3 | Herida infectada | 45 |
| 422 | 1 | Desnutrición | 45 |

<!-- resultado:04:fin -->

Comprobación manual del resultado: Contamos los tratamientos con 30 días o más y les restamos los que pasan de 45: también da 91. BETWEEN incluye los dos extremos (30 y 45).

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 05. condiciones-in-null

Requisito: IN e IS NULL / IS NOT NULL.

Pregunta: ¿Qué animales en atención o en hogar temporal todavía no tienen nombre registrado?

SQL: [archivo](consultas/05-condiciones-in-null.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:05:inicio -->
# practica9-12/consultas/05-condiciones-in-null.sql / 1

¿Qué animales en atención o en hogar temporal todavía no tienen nombre registrado?

```sql

SELECT id_animal, especie, estado_actual, color
FROM animal
WHERE estado_actual IN ('en_atencion', 'en_hogar_temporal')
  AND nombre IS NULL
ORDER BY estado_actual, id_animal;

```

Filas: 34
| id_animal | especie | estado_actual | color |
| --- | --- | --- | --- |
| 19 | otro | en_atencion | Negro |
| 78 | gato | en_atencion | Beige |
| 93 | gato | en_atencion | Café |
| 119 | perro | en_atencion | Tricolor |
| 127 | perro | en_atencion | Café |
| 198 | gato | en_atencion | Canela |
| 220 | perro | en_atencion | Atigrado |
| 236 | perro | en_atencion | Naranja |
| 239 | otro | en_atencion | Beige |
| 242 | gato | en_atencion | Tricolor |
| 258 | gato | en_atencion | Café |
| 303 | gato | en_atencion | Tricolor |
| 305 | perro | en_atencion | Café |
| 333 | gato | en_atencion | NULL |
| 342 | otro | en_atencion | Manchado |
| 374 | otro | en_atencion | Naranja |
| 401 | perro | en_atencion | Café |
| 418 | gato | en_atencion | Tricolor |
| 435 | otro | en_atencion | Beige |
| 463 | perro | en_atencion | Gris |
| 465 | gato | en_atencion | Tricolor |
| 17 | gato | en_hogar_temporal | Canela |
| 41 | otro | en_hogar_temporal | Naranja |
| 57 | perro | en_hogar_temporal | Blanco |
| 61 | perro | en_hogar_temporal | Beige |
| 65 | gato | en_hogar_temporal | Atigrado |
| 74 | perro | en_hogar_temporal | Tricolor |
| 75 | gato | en_hogar_temporal | Gris |
| 82 | perro | en_hogar_temporal | Naranja |
| 89 | perro | en_hogar_temporal | Café |
| 94 | gato | en_hogar_temporal | Blanco |
| 110 | gato | en_hogar_temporal | NULL |
| 149 | gato | en_hogar_temporal | Gris |
| 277 | otro | en_hogar_temporal | Gris |

<!-- resultado:05:fin -->

Comprobación manual del resultado: De 480 animales, 173 no tienen nombre; al pedir además que estén en atención o en hogar temporal quedan 34. Se usa IS NULL porque `nombre = NULL` nunca es verdadero.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 06. agregados-conteo

Requisito: COUNT(*) frente a COUNT(columna) y NULL.

Pregunta: ¿Cuántas atenciones médicas hay en total y cuántas tienen registrados veterinario, clínica y observaciones?

SQL: [archivo](consultas/06-agregados-conteo.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:06:inicio -->
# practica9-12/consultas/06-agregados-conteo.sql / 1

¿Cuántas atenciones médicas hay en total y cuántas tienen registrados veterinario, clínica y observaciones?

```sql

SELECT COUNT(*) AS atenciones,
       COUNT(id_persona) AS con_veterinario,
       COUNT(id_clinica) AS con_clinica,
       COUNT(observaciones) AS con_observaciones
FROM atencion_medica;

```

Filas: 1
| atenciones | con_veterinario | con_clinica | con_observaciones |
| --- | --- | --- | --- |
| 1609 | 1415 | 1420 | 962 |

<!-- resultado:06:fin -->

Comprobación manual del resultado: COUNT(*) cuenta las 1609 atenciones; COUNT(columna) cuenta solo las que no tienen NULL. Faltan 194 veterinarios, 189 clínicas y 647 observaciones.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 07. agregados-medidas

Requisito: SUM, AVG, MIN, MAX y efecto de NULL.

Pregunta: ¿Cuál es el intervalo de refuerzo de las vacunas del catálogo, y cómo cambia el promedio si se cuenta la vacuna sin intervalo?

SQL: [archivo](consultas/07-agregados-medidas.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:07:inicio -->
# practica9-12/consultas/07-agregados-medidas.sql / 1

¿Cuál es el intervalo de refuerzo de las vacunas del catálogo, y cómo cambia el promedio si se cuenta la vacuna sin intervalo?

```sql

SELECT COUNT(*) AS vacunas,
       COUNT(intervalo_refuerzo_dias) AS con_intervalo,
       SUM(intervalo_refuerzo_dias) AS suma_dias,
       ROUND(AVG(intervalo_refuerzo_dias), 2) AS promedio_ignora_null,
       ROUND(AVG(COALESCE(intervalo_refuerzo_dias, 0)), 2) AS promedio_null_como_cero,
       MIN(intervalo_refuerzo_dias) AS minimo,
       MAX(intervalo_refuerzo_dias) AS maximo
FROM vacuna;

```

Filas: 1
| vacunas | con_intervalo | suma_dias | promedio_ignora_null | promedio_null_como_cero | minimo | maximo |
| --- | --- | --- | --- | --- | --- | --- |
| 12 | 11 | 3645 | 331.36 | 303.75 | 180 | 365 |

<!-- resultado:07:fin -->

Comprobación manual del resultado: Hay 12 vacunas y 11 con intervalo. 3645 / 11 = 331.36 (AVG ignora el NULL) y 3645 / 12 = 303.75 (el NULL se cuenta como 0). Por eso los dos promedios no coinciden.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 08. agrupacion

Requisito: GROUP BY y HAVING.

Pregunta: ¿Qué diagnósticos se han tratado al menos 40 veces y cuánto duran en promedio?

SQL: [archivo](consultas/08-agrupacion.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:08:inicio -->
# practica9-12/consultas/08-agrupacion.sql / 1

¿Qué diagnósticos se han tratado al menos 40 veces y cuánto duran en promedio?

```sql

SELECT diagnostico, COUNT(*) AS tratamientos, ROUND(AVG(duracion_dias), 1) AS dias_promedio
FROM tratamiento
GROUP BY diagnostico
HAVING COUNT(*) >= 40
ORDER BY tratamientos DESC, diagnostico;

```

Filas: 4
| diagnostico | tratamientos | dias_promedio |
| --- | --- | --- |
| Conjuntivitis | 46 | 29.9 |
| Desnutrición | 45 | 30.9 |
| Parásitos intestinales | 43 | 32.4 |
| Sarna sarcóptica | 40 | 30.7 |

<!-- resultado:08:fin -->

Comprobación manual del resultado: Los 9 diagnósticos suman 340 tratamientos; solo 4 llegan a 40 o más (46, 45, 43 y 40). La consulta 01 confirma que existen exactamente 9 diagnósticos.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 09. agrupacion-filtro

Requisito: WHERE frente a HAVING.

Pregunta: ¿En qué municipios hubo al menos 20 rescates en la calle?

SQL: [archivo](consultas/09-agrupacion-filtro.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:09:inicio -->
# practica9-12/consultas/09-agrupacion-filtro.sql / 1

¿En qué municipios hubo al menos 20 rescates en la calle?

```sql

SELECT z.municipio, COUNT(*) AS rescates_en_calle
FROM rescate r
JOIN zona z ON z.id_zona = r.id_zona
WHERE r.tipo_ingreso = 'rescate_en_calle'
GROUP BY z.municipio
HAVING COUNT(*) >= 20
ORDER BY rescates_en_calle DESC, z.municipio;

```

Filas: 6
| municipio | rescates_en_calle |
| --- | --- |
| Cuauhtémoc | 27 |
| Coyoacán | 22 |
| Álvaro Obregón | 22 |
| Benito Juárez | 21 |
| Gustavo A. Madero | 21 |
| Miguel Hidalgo | 21 |

<!-- resultado:09:fin -->

Comprobación manual del resultado: WHERE quita primero los rescates que no son en la calle, fila por fila; HAVING quita después los municipios con menos de 20. Bajando el límite a 10 salen 9 municipios, así que el filtro sí actúa sobre los grupos.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 10. agrupacion-compuesta

Requisito: GROUP BY con varias columnas y HAVING.

Pregunta: ¿Cuántos animales hay por especie y estado, mostrando solo las combinaciones con al menos 20?

SQL: [archivo](consultas/10-agrupacion-compuesta.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:10:inicio -->
# practica9-12/consultas/10-agrupacion-compuesta.sql / 1

¿Cuántos animales hay por especie y estado, mostrando solo las combinaciones con al menos 20?

```sql

SELECT especie, estado_actual, COUNT(*) AS animales
FROM animal
GROUP BY especie, estado_actual
HAVING COUNT(*) >= 20
ORDER BY especie, animales DESC;

```

Filas: 8
| especie | estado_actual | animales |
| --- | --- | --- |
| perro | adoptado | 131 |
| perro | disponible_adopcion | 42 |
| perro | rescatado | 20 |
| perro | en_atencion | 20 |
| gato | adoptado | 101 |
| gato | disponible_adopcion | 28 |
| gato | en_atencion | 21 |
| otro | adoptado | 28 |

<!-- resultado:10:fin -->

Comprobación manual del resultado: De los 75 disponibles de la consulta 02, se muestran 42 perros y 28 gatos. Los otros 5 no alcanzan el umbral. Las combinaciones con menos de 20 animales no aparecen por el HAVING.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 11. reunion-interna

Requisito: INNER JOIN.

Pregunta: ¿Qué gatos dieron positivo a leucemia felina (FeLV) y en qué estado están?

SQL: [archivo](consultas/11-reunion-interna.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:11:inicio -->
# practica9-12/consultas/11-reunion-interna.sql / 1

¿Qué gatos dieron positivo a leucemia felina (FeLV) y en qué estado están?

```sql

SELECT a.id_animal, a.nombre, a.estado_actual, g.resultado_fiv
FROM animal a
INNER JOIN gato g ON g.id_animal = a.id_animal
WHERE g.resultado_felv = TRUE
ORDER BY a.id_animal;

```

Filas: 9
| id_animal | nombre | estado_actual | resultado_fiv |
| --- | --- | --- | --- |
| 70 | Osito | adoptado | False |
| 72 | Canela | adoptado | False |
| 91 | NULL | adoptado | False |
| 198 | NULL | en_atencion | False |
| 270 | Max | rescatado | False |
| 300 | Toby | adoptado | False |
| 335 | Mocha | adoptado | NULL |
| 392 | Lola | fallecido | NULL |
| 436 | NULL | adoptado | False |

<!-- resultado:11:fin -->

Comprobación manual del resultado: `SELECT COUNT(*) FROM gato WHERE resultado_felv` da 9, igual que la consulta. El INNER JOIN no pierde gatos, porque cada fila de gato tiene su animal.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 12. reunion-externa

Requisito: LEFT JOIN; identificar filas que perdería INNER JOIN.

Pregunta: ¿Cuántas estancias ha recibido cada hogar temporal, incluidos los que nunca han recibido un animal?

SQL: [archivo](consultas/12-reunion-externa.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:12:inicio -->
# practica9-12/consultas/12-reunion-externa.sql / 1

¿Cuántas estancias ha recibido cada hogar temporal, incluidos los que nunca han recibido un animal?

```sql

SELECT h.id_hogar, h.alias, h.activo, COUNT(e.id_animal) AS estancias
FROM hogar_temporal h
LEFT JOIN estancia e ON e.id_hogar = h.id_hogar
GROUP BY h.id_hogar, h.alias, h.activo
ORDER BY estancias, h.id_hogar;

```

Filas: 60
| id_hogar | alias | activo | estancias |
| --- | --- | --- | --- |
| 4 | NULL | False | 0 |
| 14 | Hogar Alejandro 14 | False | 0 |
| 27 | NULL | False | 0 |
| 36 | Hogar Mauricio 36 | False | 0 |
| 46 | Hogar Fernanda 46 | False | 0 |
| 11 | Hogar Luis 11 | True | 1 |
| 26 | Hogar Eduardo 26 | True | 1 |
| 32 | Hogar Laura 32 | True | 1 |
| 38 | NULL | True | 1 |
| 43 | Hogar Daniela 43 | True | 1 |
| 52 | Hogar Emilio 52 | True | 1 |
| 57 | Hogar Emilio 57 | True | 1 |
| 3 | NULL | True | 2 |
| 8 | Hogar Karla 8 | True | 2 |
| 17 | Hogar Alejandro 17 | True | 2 |
| 18 | NULL | True | 2 |
| 23 | Hogar Iván 23 | True | 2 |
| 24 | Hogar Elena 24 | True | 2 |
| 29 | NULL | True | 2 |
| 34 | Hogar María 34 | True | 2 |
| 44 | Hogar Laura 44 | True | 2 |
| 50 | Hogar Claudia 50 | True | 2 |
| 9 | Hogar Fernanda 9 | True | 3 |
| 13 | NULL | True | 3 |
| 19 | NULL | True | 3 |
| 33 | Hogar Daniela 33 | True | 3 |
| 40 | Hogar Gabriela 40 | True | 3 |
| 47 | Hogar Alejandro 47 | True | 3 |
| 2 | Hogar Rosa 2 | True | 4 |
| 7 | NULL | True | 4 |
| 16 | Hogar Diego 16 | True | 4 |
| 41 | NULL | True | 4 |
| 42 | Hogar Luis 42 | True | 4 |
| 53 | Hogar Mauricio 53 | True | 4 |
| 21 | Hogar Iván 21 | True | 5 |
| 25 | Hogar Claudia 25 | True | 5 |
| 30 | NULL | True | 5 |
| 54 | NULL | True | 5 |
| 15 | Hogar Óscar 15 | True | 6 |
| 22 | Hogar Gabriela 22 | True | 6 |
| 35 | Hogar Alejandro 35 | True | 6 |
| 48 | NULL | True | 6 |
| 51 | Hogar Claudia 51 | True | 6 |
| 55 | Hogar Pablo 55 | True | 6 |
| 58 | Hogar Eduardo 58 | True | 6 |
| 59 | Hogar Mauricio 59 | True | 6 |
| 6 | NULL | True | 7 |
| 12 | Hogar Alejandro 12 | True | 7 |
| 28 | Hogar Jorge 28 | True | 7 |
| 37 | Hogar Jorge 37 | True | 7 |
| 39 | NULL | True | 7 |
| 60 | NULL | True | 7 |
| 1 | Hogar Paola 1 | True | 8 |
| 5 | Hogar Miguel 5 | True | 8 |
| 31 | Hogar Ricardo 31 | True | 8 |
| 56 | NULL | True | 8 |
| 10 | Hogar Verónica 10 | True | 9 |
| 20 | NULL | True | 9 |
| 45 | Hogar Diego 45 | True | 9 |
| 49 | NULL | True | 9 |

<!-- resultado:12:fin -->

Comprobación manual del resultado: Hay 60 hogares, pero solo 55 aparecen en estancia. Los 5 hogares con 0 estancias (4, 14, 27, 36 y 46) **se perderían con INNER JOIN**; el LEFT JOIN los deja con conteo 0.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 13. autorreunion

Requisito: Self join con alias.

Pregunta: ¿Qué animales son hermanos porque comparten la misma madre registrada?

SQL: [archivo](consultas/13-autorreunion.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:13:inicio -->
# practica9-12/consultas/13-autorreunion.sql / 1

¿Qué animales son hermanos porque comparten la misma madre registrada?

```sql

SELECT a.id_madre, a.id_animal AS hermano_1, a.nombre AS nombre_1,
       b.id_animal AS hermano_2, b.nombre AS nombre_2
FROM animal a
JOIN animal b ON b.id_madre = a.id_madre AND a.id_animal < b.id_animal
ORDER BY a.id_madre, a.id_animal, b.id_animal;

```

Filas: 14
| id_madre | hermano_1 | nombre_1 | hermano_2 | nombre_2 |
| --- | --- | --- | --- | --- |
| 8 | 17 | NULL | 20 | Manchas |
| 11 | 16 | NULL | 194 | NULL |
| 11 | 16 | NULL | 229 | Luna |
| 11 | 194 | NULL | 229 | Luna |
| 19 | 29 | NULL | 156 | NULL |
| 22 | 31 | NULL | 106 | Lola |
| 22 | 31 | NULL | 123 | NULL |
| 22 | 106 | Lola | 123 | NULL |
| 79 | 169 | NULL | 347 | NULL |
| 84 | 247 | Tizón | 468 | Nube |
| 92 | 179 | Duque | 218 | Kira |
| 131 | 297 | Lola | 308 | NULL |
| 132 | 233 | Princesa | 300 | Toby |
| 153 | 154 | Michi | 176 | Luna |

<!-- resultado:13:fin -->

Comprobación manual del resultado: Hay 43 madres registradas. Si una madre tiene n crías, salen n·(n−1)/2 parejas, y en total dan 14, igual que la consulta. La condición `a.id_animal < b.id_animal` evita parejas repetidas (A,B y B,A) y que un animal salga como hermano de sí mismo.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 14. reunion-multiple

Requisito: JOIN de tres o más tablas.

Pregunta: ¿Qué cirugías tuvieron complicaciones, quién las hizo y en qué clínica?

SQL: [archivo](consultas/14-reunion-multiple.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:14:inicio -->
# practica9-12/consultas/14-reunion-multiple.sql / 1

¿Qué cirugías tuvieron complicaciones, quién las hizo y en qué clínica?

```sql

SELECT c.id_animal, c.tipo_cirugia, c.complicaciones, am.fecha,
       p.nombres || ' ' || p.ap_paterno AS veterinario, cl.nombre AS clinica
FROM cirugia c
JOIN atencion_medica am ON am.id_animal = c.id_animal AND am.num_atencion = c.num_atencion
LEFT JOIN persona p ON p.id_persona = am.id_persona
LEFT JOIN clinica cl ON cl.id_clinica = am.id_clinica
WHERE c.complicaciones IS NOT NULL
ORDER BY am.fecha, c.id_animal;

```

Filas: 19
| id_animal | tipo_cirugia | complicaciones | fecha | veterinario | clinica |
| --- | --- | --- | --- | --- | --- |
| 66 | Amputación | Hemorragia leve controlada | 2024-03-23 | Javier Silva | Veterinaria Polanco |
| 317 | Limpieza de herida | Hemorragia leve controlada | 2024-06-20 | Laura Ruiz | Hospital Veterinario Huellitas |
| 252 | Castración | Hemorragia leve controlada | 2024-08-21 | Verónica José Juárez | Clínica Veterinaria Satélite |
| 182 | Limpieza de herida | Hemorragia leve controlada | 2024-08-22 | Verónica José Juárez | Hospital Veterinario Huellitas |
| 115 | Castración | Hemorragia leve controlada | 2024-12-05 | Óscar Fernanda García | NULL |
| 326 | Amputación | Hemorragia leve controlada | 2024-12-25 | NULL | Centro de Atención Animal Portales |
| 83 | Extracción de cuerpo extraño | Hemorragia leve controlada | 2025-03-21 | Paola Jiménez | Veterinaria Pedregal |
| 132 | Reducción de fractura | Hemorragia leve controlada | 2025-05-01 | Fernanda Fernanda Romero | Hospital Veterinario Zaragoza |
| 323 | Amputación | Hemorragia leve controlada | 2025-08-16 | Jorge Chávez | Clínica Veterinaria Tlalpan |
| 480 | Extracción dental | Hemorragia leve controlada | 2025-08-29 | Fernanda Chávez | Hospital Veterinario Mascotas Felices |
| 257 | Extracción dental | Hemorragia leve controlada | 2025-09-13 | Óscar Eduardo Ramírez | NULL |
| 451 | Amputación | Hemorragia leve controlada | 2026-02-22 | Eduardo Torres | Centro de Atención Animal Portales |
| 471 | Castración | Hemorragia leve controlada | 2026-04-22 | Emilio Rodríguez | Clínica Veterinaria San Francisco |
| 409 | Extracción de cuerpo extraño | Hemorragia leve controlada | 2026-05-08 | Jorge Chávez | Veterinaria Pedregal |
| 184 | Reducción de fractura | Hemorragia leve controlada | 2026-06-24 | Fernanda Vega | Clínica Veterinaria Satélite |
| 212 | Reducción de fractura | Hemorragia leve controlada | 2026-07-02 | Laura Ruiz | Veterinaria Narvarte |
| 98 | Amputación | Hemorragia leve controlada | 2026-08-28 | Javier Silva | Clínica Veterinaria Satélite |
| 472 | Reducción de fractura | Hemorragia leve controlada | 2026-09-05 | Gabriela Luis González | NULL |
| 11 | Extracción de cuerpo extraño | Hemorragia leve controlada | 2026-10-20 | Miguel Castillo | Hospital Veterinario Lindavista |

<!-- resultado:14:fin -->

Comprobación manual del resultado: `SELECT COUNT(*) FROM cirugia WHERE complicaciones IS NOT NULL` da 19, igual que la consulta. Se usa LEFT JOIN con persona y clínica para no perder cirugías que no tengan registrado el veterinario o la clínica.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 15. conjuntos-union

Requisito: UNION y duplicados.

Pregunta: ¿Qué personas colaboran con la red rescatando animales o prestando un hogar temporal?

SQL: [archivo](consultas/15-conjuntos-union.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:15:inicio -->
# practica9-12/consultas/15-conjuntos-union.sql / 1

¿Qué personas colaboran con la red rescatando animales o prestando un hogar temporal?

```sql

SELECT id_persona FROM rescatista
UNION
SELECT id_persona FROM hogar_temporal
ORDER BY id_persona;

```

Filas: 134
| id_persona |
| --- |
| 1 |
| 2 |
| 3 |
| 4 |
| 5 |
| 6 |
| 7 |
| 8 |
| 9 |
| 10 |
| 11 |
| 12 |
| 13 |
| 14 |
| 15 |
| 16 |
| 17 |
| 18 |
| 19 |
| 20 |
| 21 |
| 22 |
| 23 |
| 24 |
| 25 |
| 26 |
| 27 |
| 28 |
| 29 |
| 30 |
| 31 |
| 32 |
| 33 |
| 34 |
| 35 |
| 36 |
| 37 |
| 38 |
| 39 |
| 40 |
| 41 |
| 42 |
| 43 |
| 44 |
| 45 |
| 46 |
| 47 |
| 48 |
| 49 |
| 50 |
| 51 |
| 52 |
| 53 |
| 54 |
| 55 |
| 56 |
| 57 |
| 58 |
| 59 |
| 60 |
| 61 |
| 62 |
| 63 |
| 64 |
| 65 |
| 66 |
| 67 |
| 68 |
| 69 |
| 70 |
| 71 |
| 72 |
| 73 |
| 74 |
| 75 |
| 76 |
| 77 |
| 78 |
| 79 |
| 80 |
| 81 |
| 82 |
| 83 |
| 84 |
| 85 |
| 86 |
| 87 |
| 88 |
| 89 |
| 90 |
| 93 |
| 107 |
| 115 |
| 120 |
| 124 |
| 127 |
| 132 |
| 138 |
| 144 |
| 145 |
| 150 |
| 167 |
| 176 |
| 197 |
| 199 |
| 201 |
| 210 |
| 222 |
| 229 |
| 234 |
| 235 |
| 240 |
| 241 |
| 255 |
| 259 |
| 275 |
| 282 |
| 285 |
| 288 |
| 293 |
| 297 |
| 302 |
| 305 |
| 312 |
| 318 |
| 342 |
| 345 |
| 381 |
| 395 |
| 398 |
| 400 |
| 403 |
| 409 |
| 415 |

<!-- resultado:15:fin -->

Comprobación manual del resultado: Hay 90 rescatistas y 54 personas distintas responsables de un hogar; 10 personas son las dos cosas. 90 + 54 − 10 = 134. UNION quitó los duplicados (con UNION ALL serían 150 filas).

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 16. conjuntos-interseccion

Requisito: INTERSECT o EXCEPT.

Pregunta: ¿Qué personas son adoptantes y también rescatistas?

SQL: [archivo](consultas/16-conjuntos-interseccion.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:16:inicio -->
# practica9-12/consultas/16-conjuntos-interseccion.sql / 1

¿Qué personas son adoptantes y también rescatistas?

```sql

SELECT id_persona FROM adoptante
INTERSECT
SELECT id_persona FROM rescatista
ORDER BY id_persona;

```

Filas: 20
| id_persona |
| --- |
| 71 |
| 72 |
| 73 |
| 74 |
| 75 |
| 76 |
| 77 |
| 78 |
| 79 |
| 80 |
| 81 |
| 82 |
| 83 |
| 84 |
| 85 |
| 86 |
| 87 |
| 88 |
| 89 |
| 90 |

<!-- resultado:16:fin -->

Comprobación manual del resultado: De 260 adoptantes y 90 rescatistas, 20 personas aparecen en las dos tablas. Se comprobó con un JOIN entre adoptante y rescatista, que da las mismas 20.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 17. subconsulta-escalar

Requisito: WHERE con subconsulta de una sola fila.

Pregunta: ¿Qué vacunas requieren refuerzo antes que la vacuna de rabia para perro?

SQL: [archivo](consultas/17-subconsulta-escalar.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:17:inicio -->
# practica9-12/consultas/17-subconsulta-escalar.sql / 1

¿Qué vacunas requieren refuerzo antes que la vacuna de rabia para perro?

```sql

SELECT id_vacuna, nombre, especie_destino, intervalo_refuerzo_dias
FROM vacuna
WHERE intervalo_refuerzo_dias < (
    SELECT intervalo_refuerzo_dias FROM vacuna
    WHERE nombre = 'Rabia' AND especie_destino = 'perro')
ORDER BY intervalo_refuerzo_dias, id_vacuna;

```

Filas: 2
| id_vacuna | nombre | especie_destino | intervalo_refuerzo_dias |
| --- | --- | --- | --- |
| 4 | Bordetella | perro | 180 |
| 10 | Mixomatosis | otro | 180 |

<!-- resultado:17:fin -->

Comprobación manual del resultado: La subconsulta devuelve una sola fila: la rabia para perro se refuerza cada 365 días. Solo Bordetella y Mixomatosis tienen un intervalo menor (180 días). La vacuna sin intervalo (NULL) no sale, porque NULL < 365 no es verdadero.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 18. subconsulta-in

Requisito: WHERE IN con varias filas.

Pregunta: ¿Qué animales fueron rescatados en colonias de Coyoacán?

SQL: [archivo](consultas/18-subconsulta-in.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:18:inicio -->
# practica9-12/consultas/18-subconsulta-in.sql / 1

¿Qué animales fueron rescatados en colonias de Coyoacán?

```sql

SELECT id_animal, nombre, especie, id_rescate
FROM animal
WHERE id_rescate IN (
    SELECT id_rescate FROM rescate
    WHERE id_zona IN (SELECT id_zona FROM zona WHERE municipio = 'Coyoacán'))
ORDER BY id_animal;

```

Filas: 43
| id_animal | nombre | especie | id_rescate |
| --- | --- | --- | --- |
| 11 | Gordo | perro | 11 |
| 15 | Nala | perro | 15 |
| 18 | Maya | gato | 18 |
| 34 | Gordo | perro | 34 |
| 41 | NULL | otro | 41 |
| 46 | Coco | perro | 46 |
| 74 | NULL | perro | 74 |
| 82 | NULL | perro | 82 |
| 104 | Nala | perro | 104 |
| 105 | Max | gato | 105 |
| 119 | NULL | perro | 119 |
| 128 | Lola | gato | 128 |
| 134 | Duque | perro | 134 |
| 157 | Princesa | perro | 157 |
| 164 | Bella | perro | 164 |
| 168 | Osito | perro | 168 |
| 185 | Lola | perro | 185 |
| 193 | Pinto | gato | 193 |
| 206 | Luna | perro | 206 |
| 211 | Firulais | perro | 211 |
| 219 | NULL | gato | 219 |
| 220 | NULL | perro | 220 |
| 237 | NULL | gato | 237 |
| 240 | Galleta | gato | 240 |
| 260 | NULL | gato | 260 |
| 265 | Bella | perro | 265 |
| 276 | Osito | gato | 276 |
| 288 | Gordo | perro | 288 |
| 298 | Pinto | perro | 298 |
| 317 | NULL | perro | 317 |
| 347 | NULL | perro | 347 |
| 350 | Michi | otro | 350 |
| 356 | Nube | perro | 356 |
| 376 | NULL | gato | 376 |
| 377 | Mocha | perro | 377 |
| 378 | Simba | gato | 378 |
| 379 | NULL | perro | 379 |
| 402 | Galleta | perro | 402 |
| 420 | Tizón | perro | 420 |
| 422 | Coco | otro | 15 |
| 441 | NULL | perro | 105 |
| 450 | Max | otro | 377 |
| 478 | NULL | perro | 206 |

<!-- resultado:18:fin -->

Comprobación manual del resultado: Con JOIN animal → rescate → zona y el filtro municipio = 'Coyoacán' también salen 43 animales.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 19. subconsulta-any-all

Requisito: WHERE ANY o ALL.

Pregunta: ¿Qué tratamientos de sarna duraron más que todos los tratamientos de otitis?

SQL: [archivo](consultas/19-subconsulta-any-all.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:19:inicio -->
# practica9-12/consultas/19-subconsulta-any-all.sql / 1

¿Qué tratamientos de sarna duraron más que todos los tratamientos de otitis?

```sql

SELECT id_animal, num_atencion, duracion_dias
FROM tratamiento
WHERE diagnostico = 'Sarna sarcóptica'
  AND duracion_dias > ALL (
    SELECT duracion_dias FROM tratamiento WHERE diagnostico = 'Otitis')
ORDER BY duracion_dias DESC, id_animal;

```

Filas: 1
| id_animal | num_atencion | duracion_dias |
| --- | --- | --- |
| 469 | 2 | 60 |

<!-- resultado:19:fin -->

Comprobación manual del resultado: El tratamiento de otitis más largo duró 58 días. Solo un tratamiento de sarna supera esa cifra: el del animal 469, con 60 días. `> ALL` equivale a ser mayor que el máximo.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 20. derivada

Requisito: Subconsulta en FROM que requiera una etapa intermedia.

Pregunta: ¿Cuántos animales llegaron en promedio por rescate según el tipo de ingreso?

SQL: [archivo](consultas/20-derivada.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:20:inicio -->
# practica9-12/consultas/20-derivada.sql / 1

¿Cuántos animales llegaron en promedio por rescate según el tipo de ingreso?

```sql

SELECT r.tipo_ingreso, COUNT(*) AS rescates,
       ROUND(AVG(t.animales), 2) AS animales_por_rescate, MAX(t.animales) AS maximo
FROM (SELECT id_rescate, COUNT(*) AS animales
      FROM animal GROUP BY id_rescate) AS t
JOIN rescate r ON r.id_rescate = t.id_rescate
GROUP BY r.tipo_ingreso
ORDER BY animales_por_rescate DESC, r.tipo_ingreso;

```

Filas: 3
| tipo_ingreso | rescates | animales_por_rescate | maximo |
| --- | --- | --- | --- |
| rescate_en_calle | 218 | 1.15 | 3 |
| entrega_voluntaria | 72 | 1.14 | 2 |
| reporte_ciudadano | 130 | 1.13 | 4 |

<!-- resultado:20:fin -->

Comprobación manual del resultado: Los rescates de las tres filas suman 218 + 72 + 130 = 420, todos los rescates de la base. También 480 animales / 420 rescates ≈ 1.14, que queda dentro de los tres promedios.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 21. derivada-agregada

Requisito: Tabla derivada; justificar por qué un SELECT simple no basta.

Pregunta: ¿Cuántas atenciones médicas recibe en promedio cada animal atendido, por especie?

SQL: [archivo](consultas/21-derivada-agregada.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:21:inicio -->
# practica9-12/consultas/21-derivada-agregada.sql / 1

¿Cuántas atenciones médicas recibe en promedio cada animal atendido, por especie?

```sql

SELECT a.especie, COUNT(*) AS animales_atendidos,
       ROUND(AVG(t.atenciones), 2) AS atenciones_por_animal, MAX(t.atenciones) AS maximo
FROM (SELECT id_animal, COUNT(*) AS atenciones
      FROM atencion_medica GROUP BY id_animal) AS t
JOIN animal a ON a.id_animal = t.id_animal
GROUP BY a.especie
ORDER BY a.especie;

```

Filas: 3
| especie | animales_atendidos | atenciones_por_animal | maximo |
| --- | --- | --- | --- |
| perro | 240 | 3.38 | 6 |
| gato | 187 | 3.30 | 6 |
| otro | 53 | 3.42 | 6 |

<!-- resultado:21:fin -->

Comprobación manual del resultado: Hace falta la tabla derivada porque primero se cuentan las atenciones de cada animal y luego se promedian esos conteos por especie, es decir, un agregado sobre otro agregado, y SQL no permite `AVG(COUNT(*))` en un solo nivel. Los animales atendidos suman 240 + 187 + 53 = 480.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 22. correlacion-exists

Requisito: EXISTS correlacionado.

Pregunta: ¿Qué veterinarios han vacunado al menos a un ave contra Newcastle?

SQL: [archivo](consultas/22-correlacion-exists.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:22:inicio -->
# practica9-12/consultas/22-correlacion-exists.sql / 1

¿Qué veterinarios han vacunado al menos a un ave contra Newcastle?

```sql

SELECT v.id_persona, p.nombres, p.ap_paterno, v.especialidad
FROM veterinario v
JOIN persona p ON p.id_persona = v.id_persona
WHERE EXISTS (
    SELECT 1
    FROM atencion_medica am
    JOIN vacunacion x ON x.id_animal = am.id_animal AND x.num_atencion = am.num_atencion
    JOIN vacuna va ON va.id_vacuna = x.id_vacuna
    WHERE am.id_persona = v.id_persona AND va.nombre = 'Newcastle (aves)')
ORDER BY v.id_persona;

```

Filas: 12
| id_persona | nombres | ap_paterno | especialidad |
| --- | --- | --- | --- |
| 331 | Paola | Jiménez | Cirugía |
| 336 | Miguel | Castillo | NULL |
| 338 | Óscar Eduardo | Ramírez | Cirugía |
| 341 | Jorge Isabel | Reyes | Medicina felina |
| 342 | Óscar Fernanda | García | Medicina felina |
| 343 | Laura | Ruiz | Dermatología |
| 344 | Andrea | Pérez | Cirugía |
| 345 | Raúl | Torres | Medicina general |
| 346 | Fernando | Gómez | NULL |
| 351 | Paola Antonio | Salazar | Dermatología |
| 352 | Fernanda | Chávez | NULL |
| 355 | Jorge | Chávez | Dermatología |

<!-- resultado:22:fin -->

Comprobación manual del resultado: Al agrupar las vacunaciones por vacuna, Newcastle (aves) tiene 12 veterinarios distintos, igual que la consulta. La subconsulta está correlacionada porque usa `v.id_persona`, que viene de la consulta de afuera.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 23. correlacion-not-exists

Requisito: NOT EXISTS correlacionado.

Pregunta: ¿Qué adopciones vigentes todavía no tienen ninguna visita de seguimiento?

SQL: [archivo](consultas/23-correlacion-not-exists.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:23:inicio -->
# practica9-12/consultas/23-correlacion-not-exists.sql / 1

¿Qué adopciones vigentes todavía no tienen ninguna visita de seguimiento?

```sql

SELECT d.id_animal, d.id_persona, d.fecha_adopcion
FROM adopcion d
WHERE d.fecha_devolucion IS NULL
  AND NOT EXISTS (
    SELECT 1 FROM seguimiento s
    WHERE s.id_animal = d.id_animal AND s.id_persona = d.id_persona
      AND s.fecha_adopcion = d.fecha_adopcion)
ORDER BY d.fecha_adopcion, d.id_animal;

```

Filas: 89
| id_animal | id_persona | fecha_adopcion |
| --- | --- | --- |
| 387 | 132 | 2024-03-11 |
| 150 | 128 | 2024-03-12 |
| 330 | 269 | 2024-03-18 |
| 383 | 142 | 2024-04-14 |
| 307 | 77 | 2024-04-18 |
| 474 | 251 | 2024-05-14 |
| 393 | 91 | 2024-05-26 |
| 328 | 323 | 2024-06-04 |
| 142 | 214 | 2024-06-05 |
| 369 | 165 | 2024-07-08 |
| 214 | 206 | 2024-07-15 |
| 215 | 171 | 2024-08-19 |
| 175 | 134 | 2024-09-20 |
| 352 | 79 | 2024-09-28 |
| 49 | 190 | 2024-10-03 |
| 243 | 135 | 2024-10-18 |
| 256 | 72 | 2024-10-21 |
| 311 | 121 | 2024-12-10 |
| 193 | 252 | 2024-12-11 |
| 293 | 73 | 2025-01-06 |
| 407 | 249 | 2025-01-07 |
| 386 | 224 | 2025-01-24 |
| 467 | 280 | 2025-02-18 |
| 316 | 231 | 2025-03-03 |
| 104 | 146 | 2025-03-14 |
| 380 | 176 | 2025-03-19 |
| 329 | 132 | 2025-03-20 |
| 43 | 220 | 2025-03-29 |
| 70 | 306 | 2025-04-25 |
| 171 | 79 | 2025-04-26 |
| 39 | 127 | 2025-04-30 |
| 122 | 195 | 2025-06-09 |
| 107 | 155 | 2025-06-26 |
| 109 | 153 | 2025-07-06 |
| 28 | 174 | 2025-07-12 |
| 414 | 219 | 2025-07-13 |
| 124 | 323 | 2025-07-25 |
| 284 | 146 | 2025-07-25 |
| 238 | 265 | 2025-08-03 |
| 217 | 272 | 2025-08-08 |
| 189 | 126 | 2025-09-02 |
| 433 | 269 | 2025-09-02 |
| 59 | 290 | 2025-09-06 |
| 52 | 99 | 2025-09-13 |
| 358 | 302 | 2025-09-20 |
| 136 | 330 | 2025-10-07 |
| 412 | 273 | 2025-10-14 |
| 174 | 219 | 2025-10-25 |
| 29 | 117 | 2025-11-01 |
| 37 | 305 | 2025-12-17 |
| 341 | 73 | 2025-12-20 |
| 197 | 315 | 2025-12-26 |
| 299 | 316 | 2026-01-14 |
| 13 | 329 | 2026-01-17 |
| 400 | 309 | 2026-01-20 |
| 227 | 254 | 2026-02-10 |
| 446 | 112 | 2026-02-17 |
| 229 | 154 | 2026-02-25 |
| 353 | 305 | 2026-02-26 |
| 112 | 272 | 2026-03-17 |
| 385 | 179 | 2026-03-31 |
| 152 | 327 | 2026-04-16 |
| 290 | 187 | 2026-04-20 |
| 245 | 300 | 2026-04-29 |
| 451 | 80 | 2026-05-12 |
| 377 | 108 | 2026-05-29 |
| 420 | 210 | 2026-06-01 |
| 223 | 264 | 2026-07-02 |
| 372 | 297 | 2026-07-02 |
| 395 | 302 | 2026-07-07 |
| 212 | 265 | 2026-07-20 |
| 213 | 248 | 2026-07-21 |
| 331 | 208 | 2026-08-02 |
| 315 | 300 | 2026-08-20 |
| 370 | 115 | 2026-08-28 |
| 298 | 114 | 2026-09-11 |
| 426 | 227 | 2026-09-26 |
| 399 | 286 | 2026-09-27 |
| 388 | 121 | 2026-10-10 |
| 421 | 79 | 2026-10-10 |
| 294 | 282 | 2026-10-14 |
| 304 | 301 | 2026-10-14 |
| 357 | 286 | 2026-10-16 |
| 210 | 213 | 2026-10-18 |
| 439 | 319 | 2026-10-20 |
| 69 | 325 | 2026-10-23 |
| 319 | 122 | 2026-10-23 |
| 40 | 194 | 2026-10-29 |
| 251 | 207 | 2026-10-30 |

<!-- resultado:23:fin -->

Comprobación manual del resultado: Hay 260 adopciones vigentes (sin fecha de devolución) y 171 de ellas tienen al menos un seguimiento: 260 − 171 = 89.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 24. correlacion-todos

Requisito: Pregunta con todos y doble NOT EXISTS.

Pregunta: ¿Qué animales han recibido todas las vacunas del catálogo para su especie?

SQL: [archivo](consultas/24-correlacion-todos.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:24:inicio -->
# practica9-12/consultas/24-correlacion-todos.sql / 1

¿Qué animales han recibido todas las vacunas del catálogo para su especie?

```sql

SELECT a.id_animal, a.nombre, a.especie
FROM animal a
WHERE NOT EXISTS (
    SELECT 1 FROM vacuna v
    WHERE v.especie_destino = a.especie
      AND NOT EXISTS (
        SELECT 1 FROM vacunacion x
        WHERE x.id_animal = a.id_animal AND x.id_vacuna = v.id_vacuna))
  AND EXISTS (SELECT 1 FROM vacuna v WHERE v.especie_destino = a.especie)
ORDER BY a.id_animal;

```

Filas: 4
| id_animal | nombre | especie |
| --- | --- | --- |
| 22 | Pinto | gato |
| 32 | Kira | otro |
| 306 | Rocky | otro |
| 350 | Michi | otro |

<!-- resultado:24:fin -->

Comprobación manual del resultado: Se contaron, para cada animal, sus vacunas distintas de su especie y se compararon con el catálogo (perro 5, gato 4, otro 3). Solo el gato 22 (4 de 4) y los animales 32, 306 y 350 (3 de 3) las tienen todas; ningún perro tiene las 5. El `EXISTS` final evita que salga un animal de una especie sin vacunas en el catálogo.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 25. cte

Requisito: WITH.

Pregunta: ¿Qué municipios concentran más rescates que el promedio por municipio, y qué porcentaje del total representan?

SQL: [archivo](consultas/25-cte.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:25:inicio -->
# practica9-12/consultas/25-cte.sql / 1

¿Qué municipios concentran más rescates que el promedio por municipio, y qué porcentaje del total representan?

```sql

WITH por_municipio AS (
    SELECT z.municipio, COUNT(*) AS rescates
    FROM rescate r JOIN zona z ON z.id_zona = r.id_zona
    GROUP BY z.municipio
), totales AS (
    SELECT SUM(rescates) AS total, AVG(rescates) AS promedio FROM por_municipio
)
SELECT m.municipio, m.rescates,
       ROUND(100.0 * m.rescates / t.total, 1) AS porcentaje
FROM por_municipio m CROSS JOIN totales t
WHERE m.rescates > t.promedio
ORDER BY m.rescates DESC, m.municipio;

```

Filas: 7
| municipio | rescates | porcentaje |
| --- | --- | --- |
| Cuauhtémoc | 61 | 14.5 |
| Benito Juárez | 46 | 11.0 |
| Gustavo A. Madero | 40 | 9.5 |
| Coyoacán | 39 | 9.3 |
| Miguel Hidalgo | 37 | 8.8 |
| Álvaro Obregón | 35 | 8.3 |
| Iztapalapa | 27 | 6.4 |

<!-- resultado:25:fin -->

Comprobación manual del resultado: Hay 420 rescates en 16 municipios, un promedio de 26.25 por municipio. Los 7 municipios que salen tienen más de 26, y Cuauhtémoc (61) representa 61/420 = 14.5 %.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 26. ventana-ranking

Requisito: Función de ventana de clasificación y empates.

Pregunta: ¿Cuáles son las tres clínicas con más atenciones dentro de cada tipo de clínica, conservando empates?

SQL: [archivo](consultas/26-ventana-ranking.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:26:inicio -->
# practica9-12/consultas/26-ventana-ranking.sql / 1

¿Cuáles son las tres clínicas con más atenciones dentro de cada tipo de clínica, conservando empates?

```sql

SELECT tipo, nombre, atenciones, lugar
FROM (
    SELECT c.tipo, c.nombre, COUNT(am.id_animal) AS atenciones,
           DENSE_RANK() OVER (PARTITION BY c.tipo ORDER BY COUNT(am.id_animal) DESC) AS lugar
    FROM clinica c
    LEFT JOIN atencion_medica am ON am.id_clinica = c.id_clinica
    GROUP BY c.id_clinica, c.tipo, c.nombre
) AS t
WHERE lugar <= 3
ORDER BY tipo, lugar, nombre;

```

Filas: 12
| tipo | nombre | atenciones | lugar |
| --- | --- | --- | --- |
| asociacion_civil | Hospital Veterinario Mascotas Felices | 68 | 1 |
| asociacion_civil | Hospital Veterinario Coyoacán | 58 | 2 |
| asociacion_civil | Centro de Atención Animal Centro | 55 | 3 |
| privada | Centro de Atención Animal Portales | 68 | 1 |
| privada | Hospital Veterinario Lindavista | 68 | 1 |
| privada | Veterinaria Iztapalapa | 66 | 2 |
| privada | Veterinaria Polanco | 63 | 3 |
| publica | Clínica Veterinaria Sur | 69 | 1 |
| publica | Hospital Veterinario Huellitas | 68 | 2 |
| universitaria | Hospital Veterinario Patitas | 59 | 1 |
| universitaria | Clínica Veterinaria Tlalpan | 57 | 2 |
| universitaria | Clínica Veterinaria San Francisco | 53 | 3 |

<!-- resultado:26:fin -->

Comprobación manual del resultado: DENSE_RANK deja empates: en privada, Portales y Lindavista tienen 68 atenciones y las dos quedan en 1.er lugar, y el siguiente es 2.º, sin saltar números. Por el empate, privada tiene 4 filas, y pública solo tiene 2 clínicas: 3 + 4 + 2 + 3 = 12 filas.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).

## 27. ventana-acumulado

Requisito: Segunda función de ventana y marco explícito.

Pregunta: ¿Cuántas adopciones hubo cada año y cuántas acumuladas lleva la red?

SQL: [archivo](consultas/27-ventana-acumulado.sql). El ejecutor genera el bloque SQL y el resultado en salida/consultas/.

<!-- resultado:27:inicio -->
# practica9-12/consultas/27-ventana-acumulado.sql / 1

¿Cuántas adopciones hubo cada año y cuántas acumuladas lleva la red?

```sql

SELECT EXTRACT(YEAR FROM fecha_adopcion)::int AS anio,
       COUNT(*) AS adopciones,
       SUM(COUNT(*)) OVER (ORDER BY EXTRACT(YEAR FROM fecha_adopcion)
                           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS acumuladas
FROM adopcion
GROUP BY EXTRACT(YEAR FROM fecha_adopcion)
ORDER BY anio;

```

Filas: 4
| anio | adopciones | acumuladas |
| --- | --- | --- |
| 2023 | 1 | 1 |
| 2024 | 85 | 86 |
| 2025 | 112 | 198 |
| 2026 | 96 | 294 |

<!-- resultado:27:fin -->

Comprobación manual del resultado: Por año salen 1 + 85 + 112 + 96 = 294 adopciones, igual que `SELECT COUNT(*) FROM adopcion`. El marco `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW` suma desde el primer año hasta el actual.

Evidencia adicional: reporte del ejecutor en `salida/consultas/` (CSV y MD).
