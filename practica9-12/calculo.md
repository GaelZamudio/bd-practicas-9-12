# Cálculo relacional — 1.1, 1.2, 1.3

Responsable: Alejandro.

Se escribió el TRC antes del SQL. RelaX: grupo heredado de la práctica 6-8, pestaña de cálculo relacional de tuplas (TRC). El "para todos" se escribe como `not exists ... not exists`. El SQL se comparó con la misma muestra temporal (`--muestra`), no con `public`: la muestra tiene 30 animales, 11 hogares temporales, 10 tratamientos, 10 rescatistas y 10 adoptantes.

Comando para cada consulta: `docker compose run --rm tareas consulta --archivo practica9-12/calculo/0N-tuplas.sql --muestra`.

## 1.1.1 — Pregunta, TRC, SQL, captura, filas y equivalencia

Pregunta: ¿Qué animales han tenido al menos una cirugía?

TRC (RelaX):

```text
{ a.id_animal, a.nombre | animal(a) and exists m ( atencion_medica(m) and m.id_animal = a.id_animal and m.tipo = 'cirugia' ) }
```

SQL: [calculo/01-tuplas.sql](calculo/01-tuplas.sql)

```sql
SELECT a.id_animal, a.nombre
FROM animal a
WHERE EXISTS (
    SELECT 1 FROM atencion_medica m
    WHERE m.id_animal = a.id_animal AND m.tipo = 'cirugia')
ORDER BY a.id_animal;
```

Resultado en la muestra: **10 filas**, iguales en RelaX y en SQL.

| id_animal | nombre |
| --- | --- |
| 24 | Rocky |
| 75 | NULL |
| 140 | Osito |
| 170 | Rufo |
| 186 | Nube |
| 194 | NULL |
| 281 | NULL |
| 348 | Rufo |
| 391 | Tizón |
| 466 | Tizón |

Captura RelaX: ![TRC 1](evidencias/alejandro/1.1-consulta-01.png)

Por qué es correcta y segura: `a` es la única variable libre y está atada a `animal`; `m` está ligada por `exists`. La expresión es segura porque solo devuelve tuplas que ya existen en `animal`. Comprobación a mano: en la muestra hay 10 atenciones de tipo cirugía, de 10 animales distintos.

## 1.1.2 — Pregunta, TRC, SQL, captura, filas y equivalencia

Pregunta: ¿Qué adoptantes adoptaron todos los animales que solicitaron?

TRC (RelaX):

```text
{ d.id_persona | adoptante(d) and exists s ( solicitud_adopcion(s) and s.id_persona = d.id_persona ) and not exists s2 ( solicitud_adopcion(s2) and s2.id_persona = d.id_persona and not exists x ( adopcion(x) and x.id_persona = d.id_persona and x.id_animal = s2.id_animal ) ) }
```

SQL: [calculo/02-tuplas.sql](calculo/02-tuplas.sql)

```sql
SELECT d.id_persona
FROM adoptante d
WHERE EXISTS (SELECT 1 FROM solicitud_adopcion s WHERE s.id_persona = d.id_persona)
  AND NOT EXISTS (
    SELECT 1 FROM solicitud_adopcion s2
    WHERE s2.id_persona = d.id_persona
      AND NOT EXISTS (
        SELECT 1 FROM adopcion x
        WHERE x.id_persona = d.id_persona AND x.id_animal = s2.id_animal))
ORDER BY d.id_persona;
```

Resultado en la muestra: **5 filas**, iguales en RelaX y en SQL.

| id_persona |
| --- |
| 106 |
| 110 |
| 158 |
| 194 |
| 250 |

Captura RelaX: ![TRC 2](evidencias/alejandro/1.1-consulta-02.png)

Por qué es correcta y segura: El "para todos" se escribe como *no existe una solicitud de esa persona que no termine en adopción* (doble `not exists`). El primer `exists` evita que salgan adoptantes sin solicitudes, porque esos cumplirían el "todos" sin tener nada. Comprobación a mano: la persona 197 solicitó al animal 32 y no lo adoptó, así que no sale; las otras 5 (106, 110, 158, 194, 250) adoptaron todo lo que pidieron.

## 1.1.3 — Pregunta, TRC, SQL, captura, filas y equivalencia

Pregunta: ¿Qué tratamientos duraron más de 40 días?

TRC (RelaX):

```text
{ t.id_animal, t.num_atencion, t.diagnostico, t.duracion_dias | tratamiento(t) and t.duracion_dias > 40 }
```

SQL: [calculo/03-tuplas.sql](calculo/03-tuplas.sql)

```sql
SELECT t.id_animal, t.num_atencion, t.diagnostico, t.duracion_dias
FROM tratamiento t
WHERE t.duracion_dias > 40
ORDER BY t.id_animal;
```

Resultado en la muestra: **3 filas**, iguales en RelaX y en SQL.

| id_animal | num_atencion | diagnostico | duracion_dias |
| --- | --- | --- | --- |
| 315 | 2 | Desnutrición | 60 |
| 391 | 4 | Conjuntivitis | 55 |
| 422 | 1 | Desnutrición | 45 |

Captura RelaX: ![TRC 3](evidencias/alejandro/1.1-consulta-03.png)

Por qué es correcta y segura: Selección simple: la variable `t` está atada a `tratamiento` y la condición solo compara una columna con una constante. Comprobación a mano: de los 10 tratamientos de la muestra, solo 3 pasan de 40 días (60, 55 y 45).

## 1.1.4 — Pregunta, TRC, SQL, captura, filas y equivalencia

Pregunta: ¿Qué rescatistas tienen vehículo propio?

TRC (RelaX):

```text
{ p.id_persona, p.nombres, p.ap_paterno | persona(p) and exists r ( rescatista(r) and r.id_persona = p.id_persona and r.vehiculo_propio = true ) }
```

SQL: [calculo/04-tuplas.sql](calculo/04-tuplas.sql)

```sql
SELECT p.id_persona, p.nombres, p.ap_paterno
FROM persona p
WHERE EXISTS (
    SELECT 1 FROM rescatista r
    WHERE r.id_persona = p.id_persona AND r.vehiculo_propio = TRUE)
ORDER BY p.id_persona;
```

Resultado en la muestra: **2 filas**, iguales en RelaX y en SQL.

| id_persona | nombres | ap_paterno |
| --- | --- | --- |
| 30 | Fernanda | Vázquez |
| 52 | Rodrigo | Reyes |

Captura RelaX: ![TRC 4](evidencias/alejandro/1.1-consulta-04.png)

Por qué es correcta y segura: `p` recorre `persona` y `r` (ligada por `exists`) recorre `rescatista`; la condición `r.id_persona = p.id_persona` hace la reunión. Comprobación a mano: de los 10 rescatistas de la muestra, solo 2 tienen `vehiculo_propio = true`.

## 1.1.5 — Pregunta, TRC, SQL, captura, filas y equivalencia

Pregunta: ¿En qué hogares temporales ha estado cada perro?

TRC (RelaX):

```text
{ a.id_animal, a.nombre, e.id_hogar | animal(a) and estancia(e) and e.id_animal = a.id_animal and a.especie = 'perro' }
```

SQL: [calculo/05-tuplas.sql](calculo/05-tuplas.sql)

```sql
SELECT DISTINCT a.id_animal, a.nombre, e.id_hogar
FROM animal a, estancia e
WHERE e.id_animal = a.id_animal AND a.especie = 'perro'
ORDER BY a.id_animal, e.id_hogar;
```

Resultado en la muestra: **6 filas**, iguales en RelaX y en SQL.

| id_animal | nombre | id_hogar |
| --- | --- | --- |
| 21 | Toby | 48 |
| 48 | Pelusa | 28 |
| 77 | Tizón | 3 |
| 77 | Tizón | 49 |
| 170 | Rufo | 21 |
| 391 | Tizón | 28 |

Captura RelaX: ![TRC 5](evidencias/alejandro/1.1-consulta-05.png)

Por qué es correcta y segura: Dos variables libres, cada una atada a su relación (`animal(a)` y `estancia(e)`); como no se usa `exists`, el resultado combina columnas de ambas, igual que una reunión. RelaX trabaja con conjuntos, por eso el SQL lleva `DISTINCT` (el perro 170 estuvo dos veces en el hogar 21 y en RelaX sale una sola vez).

## 1.2 — Cálculo de dominios: variables y claridad

En el cálculo de dominios cada variable representa **un valor de una columna**, no una fila completa. Por eso hay que escribir los atributos de la relación en orden. Orden usado: `animal(id_animal, nombre, especie, sexo, fecha_nacimiento_aprox, color, senas, estado_actual, id_rescate, id_madre)`, `atencion_medica(id_animal, num_atencion, fecha, tipo, observaciones, id_persona, id_clinica)`, `tratamiento(id_animal, num_atencion, diagnostico, duracion_dias)`, `persona(id_persona, nombres, ap_paterno, ap_materno, telefono, correo, fecha_registro)`, `rescatista(id_persona, vehiculo_propio, disponibilidad)`, `hogar_temporal(id_hogar, alias, calle, numero, cp, capacidad_max, activo, id_persona, id_zona)`, `hogar_especie(id_hogar, especie)`.

**Tratamientos de más de 40 días (1.1.3):**

```text
{ ⟨i, n, d, du⟩ | tratamiento(i, n, d, du) ∧ du > 40 }
```

**Rescatistas con vehículo propio (1.1.4):** la misma variable `p` en `persona` y `rescatista` hace la reunión.

```text
{ ⟨p, no, ap⟩ | ∃am ∃te ∃co ∃fr ( persona(p, no, ap, am, te, co, fr) ∧ ∃di ( rescatista(p, true, di) ) ) }
```

**Animales con al menos una cirugía (1.1.1):**

```text
{ ⟨i, n⟩ | ∃e ∃s ∃fn ∃c ∃se ∃ea ∃r ∃m ( animal(i, n, e, s, fn, c, se, ea, r, m)
          ∧ ∃na ∃f ∃o ∃v ∃cl ( atencion_medica(i, na, f, 'cirugia', o, v, cl) ) ) }
```

**Hogares que aceptan todas las especies (1.3):**

```text
{ ⟨h⟩ | ∃al ∃ca ∃nu ∃cp ∃cm ∃ac ∃pe ∃zo ( hogar_temporal(h, al, ca, nu, cp, cm, ac, pe, zo)
        ∧ ¬∃i ∃n ∃e ∃s ∃fn ∃c ∃se ∃ea ∃r ∃m ( animal(i, n, e, s, fn, c, se, ea, r, m) ∧ ¬hogar_especie(h, e) ) ) }
```

Claridad: las variables libres (las que están antes de la barra) son las columnas del resultado; todas las demás quedan ligadas con ∃. Una constante dentro del predicado (`'cirugia'`, `true`) hace de selección, y repetir una variable (`i`, `p`, `h`, `e`) hace de reunión. Comparado con TRC, es más largo porque hay que nombrar todas las columnas, aunque no se usen.

## 1.3 — Álgebra, TRC, SQL, resultados y lenguaje procedimental/declarativo

Pregunta: ¿Qué hogares temporales aceptan todas las especies de animales registradas? División heredada de la práctica 6-8: [SQL de origen](../practica6-8/consultas/huellared/13-division.sql). El divisor es el mismo en los tres lenguajes: las especies que aparecen en `animal`.

**Álgebra relacional (RelaX):**

```text
π id_hogar, especie (hogar_especie) ÷ π especie (animal)
```

**TRC (RelaX):**

```text
{ h.id_hogar | hogar_temporal(h) and not exists a ( animal(a) and not exists x ( hogar_especie(x) and x.id_hogar = h.id_hogar and x.especie = a.especie ) ) }
```

**SQL (doble NOT EXISTS):** [calculo/06-tres-lenguajes.sql](calculo/06-tres-lenguajes.sql)

```sql
SELECT h.id_hogar
FROM hogar_temporal h
WHERE NOT EXISTS (
    SELECT 1 FROM animal a
    WHERE NOT EXISTS (
        SELECT 1 FROM hogar_especie x
        WHERE x.id_hogar = h.id_hogar AND x.especie = a.especie))
ORDER BY h.id_hogar;
```

Resultado en la muestra: **1 fila**, el hogar 5, igual en los tres lenguajes.

| id_hogar |
| --- |
| 5 |

Comprobación a mano: en la muestra hay 3 especies (gato, otro, perro). Por hogar: 4 → gato; **5 → gato, otro, perro**; 14 → otro, perro; 21, 48 y 52 → otro; 49 → gato. Solo el hogar 5 tiene las 3.

Procedimental o declarativo: el **álgebra es procedimental**, porque dice *cómo* obtener el resultado paso a paso (primero proyectar, luego dividir). El **TRC y el SQL son declarativos**: describen *qué condición* debe cumplir el hogar ("no existe una especie que no acepte") y el gestor decide cómo calcularlo. En SQL no existe el operador ÷, por eso se escribe con doble `NOT EXISTS`, igual que el "para todos" del TRC.
