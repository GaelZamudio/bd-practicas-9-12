# Trabajo individual — José

Responsable: José.

Tres consultas distintas de las colectivas; mínimo una correlacionada. Firma personal y explicación propia del disparador. Revisar duplicados con el ejecutor y también semánticamente.

## 1 — Pregunta, SQL, álgebra/cálculo, resultado, filas y comprobación

**Pregunta:** ¿Qué animales tienen atenciones médicas pero todavía no han recibido vacunación?

```text
Atendidos = π id_animal (atencion_medica)
Vacunados = π id_animal (vacunacion)
π id_animal, nombre (animal ⨝ (Atendidos − Vacunados))
```

La consulta SQL y su expresión independiente son [01-consulta.sql](jose/01-consulta.sql). `EXISTS` y `NOT EXISTS` evitan duplicar animales con varias atenciones.

```sql

SELECT a.id_animal, a.nombre
FROM animal AS a
WHERE EXISTS (SELECT 1 FROM atencion_medica AS am WHERE am.id_animal = a.id_animal)
  AND NOT EXISTS (SELECT 1 FROM vacunacion AS v WHERE v.id_animal = a.id_animal)
ORDER BY a.id_animal;

```

Filas: 177
| id_animal | nombre |
| --- | --- |
| 4 | Bella |
| 5 | Coco |
| 15 | Nala |
| 16 | NULL |
| 17 | NULL |
| 20 | Manchas |
| 21 | Toby |
| 24 | Rocky |
| 25 | NULL |
| 27 | NULL |
| 34 | Gordo |
| 39 | Galleta |
| 40 | NULL |
| 41 | NULL |
| 43 | Luna |
| 46 | Coco |
| 50 | Princesa |
| 52 | NULL |
| 54 | NULL |
| 59 | NULL |
| 60 | Gordo |
| 61 | NULL |
| 62 | Canela |
| 64 | Bella |
| 68 | NULL |
| 69 | Mocha |
| 73 | Max |
| 81 | Maya |
| 85 | Tizón |
| 88 | NULL |
| 89 | NULL |
| 90 | Canela |
| 91 | NULL |
| 94 | NULL |
| 96 | Kira |
| 100 | Pinto |
| 106 | Lola |
| 107 | NULL |
| 113 | NULL |
| 115 | NULL |
| 116 | Pinto |
| 121 | Tizón |
| 124 | Galleta |
| 127 | NULL |
| 130 | Coco |
| 132 | Nube |
| 136 | NULL |
| 140 | Osito |
| 141 | Kira |
| 146 | Luna |
| 150 | Nube |
| 153 | NULL |
| 154 | Michi |
| 164 | Bella |
| 165 | Mocha |
| 166 | Tizón |
| 168 | Osito |
| 169 | NULL |
| 179 | Duque |
| 181 | NULL |
| 183 | Coco |
| 187 | Gordo |
| 198 | NULL |
| 201 | Michi |
| 202 | Michi |
| 203 | NULL |
| 207 | Chispa |
| 208 | NULL |
| 213 | NULL |
| 215 | Canela |
| 216 | Nube |
| 218 | Kira |
| 221 | Manchas |
| 224 | NULL |
| 228 | Osito |
| 229 | Luna |
| 231 | Nala |
| 233 | Princesa |
| 238 | Canela |
| 239 | NULL |
| 240 | Galleta |
| 241 | Chispa |
| 242 | NULL |
| 245 | NULL |
| 253 | Galleta |
| 254 | NULL |
| 257 | Princesa |
| 259 | NULL |
| 260 | NULL |
| 264 | NULL |
| 265 | Bella |
| 267 | Maya |
| 268 | Simba |
| 269 | Max |
| 270 | Max |
| 271 | Kira |
| 272 | Pelusa |
| 276 | Osito |
| 277 | NULL |
| 283 | Coco |
| 286 | Rocky |
| 287 | Lola |
| 295 | Galleta |
| 296 | NULL |
| 299 | Coco |
| 305 | NULL |
| 308 | NULL |
| 315 | NULL |
| 316 | NULL |
| 318 | Canela |
| 319 | Toby |
| 322 | Manchas |
| 325 | NULL |
| 327 | NULL |
| 329 | NULL |
| 330 | Mishi |
| 332 | Michi |
| 340 | Michi |
| 341 | Princesa |
| 343 | Michi |
| 344 | NULL |
| 345 | Coco |
| 347 | NULL |
| 348 | Rufo |
| 349 | Bruno |
| 355 | Mishi |
| 356 | Nube |
| 357 | Chispa |
| 359 | Galleta |
| 360 | Toby |
| 361 | NULL |
| 362 | Coco |
| 363 | Lola |
| 364 | Galleta |
| 365 | NULL |
| 366 | Trueno |
| 376 | NULL |
| 380 | Chispa |
| 385 | Mishi |
| 387 | Canela |
| 389 | Galleta |
| 392 | Lola |
| 394 | Coco |
| 395 | NULL |
| 396 | NULL |
| 400 | Trueno |
| 402 | Galleta |
| 407 | Pinto |
| 408 | Chispa |
| 409 | NULL |
| 410 | NULL |
| 411 | NULL |
| 415 | NULL |
| 417 | Duque |
| 418 | NULL |
| 422 | Coco |
| 424 | Nube |
| 426 | Rocky |
| 427 | Simba |
| 428 | NULL |
| 437 | Mocha |
| 438 | Coco |
| 440 | Toby |
| 444 | NULL |
| 449 | Mocha |
| 452 | NULL |
| 454 | Duque |
| 456 | Princesa |
| 460 | NULL |
| 461 | Bruno |
| 467 | Michi |
| 469 | NULL |
| 471 | Chispa |
| 472 | NULL |
| 476 | NULL |
| 479 | NULL |
| 480 | NULL |

## 2 — Pregunta, SQL, álgebra/cálculo, resultado, filas y comprobación

**Pregunta:** ¿Cuántos animales hay por estado actual?

```text
γ estado_actual; count(id_animal) → total_animales (animal)
```

SQL: [02-consulta.sql](jose/02-consulta.sql). El agrupamiento produce una fila por estado.

```sql

SELECT estado_actual, count(*) AS total_animales
FROM animal
GROUP BY estado_actual
ORDER BY estado_actual;

```

Filas: 6
| estado_actual | total_animales |
| --- | --- |
| adoptado | 260 |
| disponible_adopcion | 75 |
| en_atencion | 54 |
| en_hogar_temporal | 39 |
| fallecido | 18 |
| rescatado | 34 |

## 3 — Pregunta, SQL, álgebra/cálculo, resultado, filas y comprobación

**Pregunta:** ¿Qué madres registradas tienen por lo menos dos crías?

```text
Crías = π id_madre, id_animal (σ id_madre IS NOT NULL (animal))
Conteos = γ id_madre; count(id_animal) → total_crias (Crías)
Madres = ρ madre_id ← id_animal, nombre (π id_animal, nombre (animal))
π madre_id, nombre, total_crias (Madres ⨝ madre_id = id_madre (σ total_crias ≥ 2 (Conteos)))
```

SQL: [03-consulta.sql](jose/03-consulta.sql). El autoenlace agrupa por madre; el filtro se aplica al conteo.

```sql

SELECT m.id_animal, m.nombre, count(h.id_animal) AS total_crias
FROM animal AS m
JOIN animal AS h ON h.id_madre = m.id_animal
GROUP BY m.id_animal, m.nombre
HAVING count(h.id_animal) >= 2
ORDER BY m.id_animal;

```

Filas: 10
| id_animal | nombre | total_crias |
| --- | --- | --- |
| 8 | NULL | 2 |
| 11 | Gordo | 3 |
| 19 | NULL | 2 |
| 22 | Pinto | 3 |
| 79 | Rocky | 2 |
| 84 | NULL | 2 |
| 92 | Bruno | 2 |
| 131 | Coco | 2 |
| 132 | Nube | 2 |
| 153 | NULL | 2 |

## Explicación personal de un disparador

El trigger `trg_auditar_estado_animal` es `AFTER UPDATE` por fila: compara `OLD.estado_actual` con `NEW.estado_actual` y solo inserta una fila de auditoría cuando cambiaron. Guarda el animal, los dos estados, `session_user` y la hora. La auditoría permite saber quién hizo el cambio incluso si la fila operativa cambia otra vez después. La prueba correspondiente debe verificar tanto una actualización que cambia el estado como otra que no lo cambia.

## Firma

José.
