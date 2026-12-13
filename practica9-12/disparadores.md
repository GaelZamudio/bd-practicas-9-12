# Disparadores — 4.1 y 4.2

Responsable: José.

Explicar por qué no basta una restricción declarativa.

## 4.1 universidad_avanzada: recálculo, altas, bajas, cambios y experimento d

**Pendiente por material fuente:** el repositorio no contiene `base/universidad/esquema.sql`, `datos.sql` ni el enunciado del experimento d. No se escribió el trigger ni la prueba porque el esquema de 2027-1 y la conducta exacta solicitada no están disponibles. Al recibirlos, la prueba debe operar solo sobre `universidad_pruebas_p912`, contrastar el conteo almacenado con un recálculo y cubrir alta, baja, cambio de grupo y cascada al borrar estudiante.

## 4.2 BEFORE validación

La migración [030](migraciones/huellared/030-trigger-validacion.sql) instala un `BEFORE INSERT OR UPDATE` en `atencion_medica`. Rechaza una atención cuya fecha antecede al rescate del animal, comparando con `rescate.fecha_hora`. Un `CHECK` solo puede validar columnas de la fila; no puede asegurar esta regla entre `atencion_medica`, `animal` y `rescate`. La prueba [03](pruebas/03-validacion.sql) incluye una fecha aceptada y un rechazo explícito.

## 4.2 AFTER auditoría

La migración [031](migraciones/huellared/031-trigger-auditoria.sql) añade auditoría para cambios de `animal.estado_actual`. El `AFTER UPDATE` conserva el identificador, estados anterior/nuevo, `session_user` y hora. Solo registra si el valor realmente cambió (`IS DISTINCT FROM`); la prueba [04](pruebas/04-auditoria.sql) comprueba cambio y no cambio.

## 4.2 Dato derivado

La migración [032](migraciones/huellared/032-trigger-derivado.sql) calcula `vacunacion.fecha_proxima_dosis` como fecha de atención más el intervalo de refuerzo de `vacuna`; si el catálogo no define intervalo, deja el resultado NULL. También recalcula cuando cambia la fecha de atención o el catálogo. Guardar el dato facilita recordatorios, pero duplica información: los triggers mantienen las copias en la misma transacción. La prueba [05](pruebas/05-derivado.sql) comprueba el alta y la modificación del intervalo.

## Por fila/sentencia e impacto de cien mil operaciones

Las tres reglas usan triggers por fila porque necesitan inspeccionar `OLD` y `NEW` y actuar sobre el registro individual. En una carga de 100,000 filas, la validación añade hasta 100,000 búsquedas de la fecha de rescate y la auditoría puede insertar otras 100,000 filas si cambia el estado; el cálculo derivado hace joins adicionales. El costo no se midió aquí y no se presenta como benchmark. Para cargas masivas conviene medir índices de FK, volumen real de cambios y costo de WAL, y considerar una validación por lotes si la regla permite diferirla.

## Resultado en PostgreSQL 17

Pasaron las pruebas 03–05. Se verificaron las fechas históricas, el cambio de fecha de atención y el intervalo. La auditoría necesita insertar en otra tabla y el dato derivado necesita consultar otras dos. CHECK, UNIQUE y FK no realizan esas escrituras ni mantienen copias actualizadas.

[Registro de pruebas](evidencias/jose/huellared.txt)
