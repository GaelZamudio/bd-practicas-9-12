# Matriz heredada — Práctica 4, 1.6

Fuente: roles.sql y documento de prácticas 4–5.

| Rol | Usuario | Permisos iniciales |
|---|---|---|
| hr_admin | huellared_admin | Propietario tablas/tipos; administración del esquema |
| hr_app | huellared_app | SELECT INSERT UPDATE en 23 tablas; DELETE solo hogar_especie, rescate_rescatista, solicitud_adopcion |
| hr_consulta | huellared_consulta | SELECT en las 23 tablas |

Usuarios sin superusuario ni creación de bases/roles. Las tablas futuras no reciben permisos automáticamente. 2.2 deberá revocar SELECT de la tabla sensible a hr_consulta; 4.4 deberá retirar la escritura directa a hr_app. La carga inicial se ejecuta antes de estas revocaciones. Pruebas con conexiones reales, no con postgres.
