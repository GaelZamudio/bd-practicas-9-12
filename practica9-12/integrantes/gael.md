# Trabajo individual — Gael Zamudio

Autor: Gael Zamudio. Base completa huellared_p912, datos sintéticos heredados.
Estas tres preguntas quedan reservadas para no repetirlas en las consultas colectivas. Las consultas 1 y 2 son correlacionadas.
El cálculo se entrega como expresión; `= null` sigue la notación de RelaX, mientras SQL usa IS NULL.

## 1. ¿Qué madres registradas tienen alguna cría con adopción vigente?

```sql
SELECT m.id_animal, m.nombre
FROM animal m
WHERE EXISTS (
 SELECT 1 FROM animal h JOIN adopcion d ON d.id_animal=h.id_animal
 WHERE h.id_madre=m.id_animal AND d.fecha_devolucion IS NULL
)
ORDER BY m.id_animal;
```

Expresión en cálculo de tuplas:

```text
{ m.id_animal, m.nombre | animal(m) and exists h (animal(h) and h.id_madre = m.id_animal and exists d (adopcion(d) and d.id_animal = h.id_animal and d.fecha_devolucion = null)) }
```

<!-- resultado:1:inicio -->
Filas: 24
| id_animal | nombre |
| --- | --- |
| 5 | Coco |
| 8 | NULL |
| 11 | Gordo |
| 19 | NULL |
| 22 | Pinto |
| 26 | Osito |
| 29 | NULL |
| 33 | Pelusa |
| 74 | NULL |
| 79 | Rocky |
| 84 | NULL |
| 92 | Bruno |
| 131 | Coco |
| 132 | Nube |
| 151 | Rufo |
| 153 | NULL |
| 167 | NULL |
| 178 | NULL |
| 194 | NULL |
| 202 | Michi |
| 208 | NULL |
| 227 | NULL |
| 283 | Coco |
| 292 | Pelusa |

<!-- resultado:1:fin -->

Comprobación: cruzar los identificadores de madres de crías con adopción vigente mediante JOIN y DISTINCT.

## 2. ¿Qué veterinarios han atendido tanto una cirugía como un tratamiento?

```sql
SELECT v.id_persona, p.nombres, p.ap_paterno
FROM veterinario v JOIN persona p ON p.id_persona=v.id_persona
WHERE EXISTS (SELECT 1 FROM atencion_medica a WHERE a.id_persona=v.id_persona AND a.tipo='cirugia')
  AND EXISTS (SELECT 1 FROM atencion_medica a WHERE a.id_persona=v.id_persona AND a.tipo='tratamiento')
ORDER BY v.id_persona;
```

Expresión en cálculo de tuplas:

```text
{ p.id_persona, p.nombres, p.ap_paterno | persona(p) and exists v (veterinario(v) and v.id_persona = p.id_persona and exists a (atencion_medica(a) and a.id_persona = v.id_persona and a.tipo = 'cirugia') and exists b (atencion_medica(b) and b.id_persona = v.id_persona and b.tipo = 'tratamiento')) }
```

<!-- resultado:2:inicio -->
Filas: 25
| id_persona | nombres | ap_paterno |
| --- | --- | --- |
| 331 | Paola | Jiménez |
| 332 | Eduardo | Torres |
| 333 | Javier | Ortiz |
| 334 | Javier | Silva |
| 335 | Ricardo | Aguilar |
| 336 | Miguel | Castillo |
| 337 | Karla | Flores |
| 338 | Óscar Eduardo | Ramírez |
| 339 | Fernanda Fernanda | Romero |
| 340 | Rosa Luis | García |
| 341 | Jorge Isabel | Reyes |
| 342 | Óscar Fernanda | García |
| 343 | Laura | Ruiz |
| 344 | Andrea | Pérez |
| 345 | Raúl | Torres |
| 346 | Fernando | Gómez |
| 347 | Fernanda | Vega |
| 348 | Alicia | Ruiz |
| 349 | Sergio | Reyes |
| 350 | Gabriela Luis | González |
| 351 | Paola Antonio | Salazar |
| 352 | Fernanda | Chávez |
| 353 | Emilio | Rodríguez |
| 354 | Verónica José | Juárez |
| 355 | Jorge | Chávez |

<!-- resultado:2:fin -->

Comprobación: intersecar los identificadores de veterinarios de atenciones de tipo cirugía y tratamiento.

## 3. ¿Qué hogares aceptan perros pero no gatos?

```sql
SELECT id_hogar FROM hogar_especie WHERE especie='perro'
EXCEPT
SELECT id_hogar FROM hogar_especie WHERE especie='gato'
ORDER BY id_hogar;
```

Expresión en álgebra:

```text
π id_hogar (σ especie = 'perro' (hogar_especie)) - π id_hogar (σ especie = 'gato' (hogar_especie))
```

<!-- resultado:3:inicio -->
Filas: 10
| id_hogar |
| --- |
| 2 |
| 3 |
| 6 |
| 10 |
| 21 |
| 28 |
| 29 |
| 39 |
| 48 |
| 51 |

<!-- resultado:3:fin -->

Comprobación: enumerar especies de cada hogar y comparar con el conjunto devuelto.

## Explicación personal de un disparador

La [validación de atenciones](../migraciones/huellared/030-trigger-validacion.sql) compara la fecha propuesta con la del rescate. Para obtenerla hay que buscar primero el animal y después su rescate. La FK solo garantiza que esos registros existen. El disparador se ejecuta antes de insertar cada atención o cambiar su fecha o animal. Acepta una atención el mismo día del rescate y rechaza una anterior con las dos fechas en el mensaje. La [prueba](../pruebas/03-validacion.sql) verifica que la fila rechazada no se guarde. El control se aplica al escribir la atención. Una corrección posterior del rescate requiere revisar también las atenciones existentes.

## Firma

Gael Zamudio.
