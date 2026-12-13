# Vistas — 2.2

Responsable: José.

Tres propósitos: reporte, seguridad y actualización. Probar el rol real, no solo el superusuario.

## Reporte de tres tablas

`v_reporte_rescates` combina rescate y zona, y agrega los animales por rescate; conserva rescates sin animales mediante LEFT JOIN. La llave de agrupación es `id_rescate` junto con la fecha y los nombres de zona. La migración es [010](migraciones/huellared/010-vista-reporte.sql).

## Seguridad y revocación del acceso original

`v_persona_directorio` expone identificador, nombre y fecha de registro, omitiendo teléfono y correo. La migración [011](migraciones/huellared/011-vista-seguridad.sql) revoca SELECT de `persona` a `hr_consulta` y concede SELECT en la vista. La vista pertenece a `hr_admin`, por lo que PostgreSQL comprueba el acceso a la tabla base con el propietario de la vista; la prueba vuelve a usar el rol de consulta y verifica que el acceso directo falle.

## Actualización: aceptación o rechazo razonado

`v_animales_seguimiento` es una vista de una sola tabla con filtro y `WITH LOCAL CHECK OPTION`. La consulta es actualizable en PostgreSQL: un cambio de nombre se refleja en `animal`; el check option impide cambiar el estado a `fallecido`, que excluiría la fila de la vista. La prueba actualiza y restaura el valor en una copia desechable. Implementación: [012](migraciones/huellared/012-vista-actualizable.sql), prueba: [01-vistas.sql](pruebas/01-vistas.sql).

## Resultado en PostgreSQL 17

El reporte cubrió todos los rescates. La actualización se reflejó en animal y el filtro rechazó el estado excluido. En una conexión independiente, huellared_consulta pudo leer el directorio y recibió denegación sobre persona ([prueba 01b](pruebas/01b-directorio.sql)).

[Registro de pruebas](evidencias/jose/huellared.txt)
