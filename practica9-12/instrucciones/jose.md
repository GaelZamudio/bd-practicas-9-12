# José — instrucciones

Rama: feat/practica9-12-jose. Leer referencias/huellared.md, permisos-heredados.md y universidad_avanzada.md.

| Ejercicio | Archivos | Requisito |
|---|---|---|
| 2.2 | migraciones/huellared/010–012; pruebas/01-vistas.sql; vistas.md | Vista reporte JOIN ≥3 tablas; vista seguridad sin columnas sensibles y sin acceso a tabla; vista que intente UPDATE y explicación |
| 2.4 | migraciones/huellared/020; pruebas/02-transacciones.sql; transacciones.md | Operación real con INSERT SELECT, UPDATE, DELETE con subconsulta; conteos y comprobación de no pérdida/duplicación |
| 3.2 | cuestionario/31-40.sql y .md | Preguntas oficiales, empates; 36 utiliza grupos.inscritos original |
| 4.1 | migraciones/universidad/010; pruebas/08-universidad.sql; disparadores.md | Copia universitaria: recalcular inscritos, altas/bajas/cambio, experimento d y cascadas; comprobar cero diferencias |
| 4.2 | migraciones/huellared/030–032; pruebas/03–05; disparadores.md | BEFORE validación, AFTER auditoría, derivado; explicar por qué no basta CHECK/UNIQUE/FK; acción/no acción y 100 mil filas |
| 4.3 | migraciones/huellared/040–041; pruebas/06; procedimientos.md | Dos procedimientos; uno con parámetros y ≥2 tablas; éxito/rechazo, conteos, sin cambios parciales; diferencias para SQLite |
| 4.4 | migraciones/huellared/050; pruebas/07; permisos.md | SECURITY DEFINER seguro, revocar escritura directa, EXECUTE y matriz actualizada; probar como huellared_app |
| Individual | integrantes/jose.md y jose/01–03 | Tres consultas distintas, una correlacionada, álgebra/cálculo, resultados y explicación personal de trigger |

## Orden y aislamiento

Empezar vistas, lote y reglas de HuellaRed. Universidad 3.2/4.1 necesita los archivos oficiales.
Crear tablas de auditoría/histórico dentro de sus migraciones, no a mano. Crear objetos bajo
propiedad hr_admin usando SET LOCAL ROLE hr_admin cuando proceda; luego RESET ROLE.
No incluir BEGIN/COMMIT/ROLLBACK externos: el ejecutor maneja la transacción y las pruebas
se ejecutan sobre una copia, no sobre la base de las consultas. En bloques DO, capturar solo
la excepción esperada y lanzar RAISE EXCEPTION si la operación inválida fue aceptada.
Una prueba debe fallar si falta el objeto o la regla; no limitarse a imprimir resultados.

```sh
docker compose run --rm tareas migrar
docker compose run --rm tareas pruebas --archivo practica9-12/pruebas/01-vistas.sql
docker compose run --rm tareas pruebas --archivo practica9-12/pruebas/07-permisos.sql
docker compose run --rm tareas pruebas
docker compose run --rm tareas consultas --grupo 3.2
docker compose run --rm tareas consultas --grupo individual-jose
docker compose run --rm tareas documentar
```

La prueba 07 conecta como huellared_app; no debe cambiar a administrador. Para vista de seguridad,
probar con SET LOCAL ROLE hr_consulta dentro de la prueba 01; evitar que permisos heredados
sigan concediendo SELECT directo. Un procedimiento SECURITY INVOKER no sustituye escritura
revocada; usar SECURITY DEFINER, propietario hr_admin, search_path fijo y nombres calificados.
No conceder ejecución a PUBLIC. Documentar quién puede invocarlo y qué operaciones permite.

## Checklist

- [ ] Tres vistas y comprobación de permisos/UPDATE.
- [ ] Lote con conservación de filas demostrada.
- [ ] Cuestionario 31–40 con enunciados oficiales y empates.
- [ ] Universidad: alta, baja, cambio de grupo, borrado de estudiante y cascadas.
- [ ] Tres triggers con pruebas de acción y no acción y explicación de costo.
- [ ] Dos procedimientos con éxito, rechazo y atomicidad.
- [ ] Matriz actualizada y prueba de aplicación real.
- [ ] Individual, evidencias, commits en días distintos y PR a practica9-12.

## Inicio y entrega

Seguir CONTRIBUTING desde la raíz: clonar y cambiar a la rama existente `feat/practica9-12-jose`. Las ramas las crea y publica Gael; no es necesario crear otra.
Arrancar `docker compose run --build --rm tareas desarrollo`. PostgreSQL queda en 127.0.0.1:5435.
No editar base/, Compose, scripts compartidos ni archivos de otro integrante sin coordinación.
Cada archivo incluye el ejercicio y requisito. Sustituir TODO por implementación y evidencia comprobada.
Guardar imágenes/textos en evidencias/<nombre>/ y enlazarlos desde el documento.
Hacer commits propios en días distintos. Fecha interna: 9 de diciembre por la noche.
PR personal hacia practica9-12; nunca directamente a master. Revisar los resultados de Actions.
