# Permisos — 4.4

Responsable: José.

Base de partida: referencias/permisos-heredados.md.

## Matriz antes y después

La matriz inicial está descrita en [permisos heredados](referencias/permisos-heredados.md). Después de la migración 050, `hr_app` conserva SELECT en las tablas y pierde INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES y TRIGGER en las tablas de `public`; solo conserva EXECUTE en `registrar_adopcion` y `cerrar_estancia`. `hr_consulta` mantiene su lectura selectiva (salvo `persona`, revocada en 2.2).

## Propietario, SECURITY DEFINER y search_path

Los procedimientos son propiedad de `hr_admin`, usan `SECURITY DEFINER` y fijan `search_path` a `pg_catalog, public`; sus nombres de objetos están calificados con `public`. Esto limita el riesgo de que la aplicación sustituya objetos usados por el código elevado. `PUBLIC` no recibe EXECUTE.

## EXECUTE permitido como huellared_app

La prueba [07](pruebas/07-permisos.sql) debe conectarse como `huellared_app`, confirma `session_user`, ejecuta la adopción mediante el procedimiento y exige que un UPDATE directo falle con `insufficient_privilege`.

## Escritura directa rechazada como huellared_app

La misma prueba intenta un INSERT directo en `rescate` y exige rechazo de privilegios. Los cambios del procedimiento se verifican antes; el ejecutor revierte toda la prueba. No se usa la cuenta `postgres` para demostrar permisos.

## Resultado en PostgreSQL 17

La sesión huellared_app registró la adopción y recibió dos rechazos de escritura directa.

| Rol | Antes | Después |
|---|---|---|
| hr_app | SELECT, INSERT, UPDATE en las 23 tablas y DELETE en tres | SELECT en las 23 y EXECUTE en ambos procedimientos |
| hr_consulta | SELECT en las 23 | SELECT en 22, directorio y reporte |
| hr_admin | Propiedad operativa | También posee las vistas y procedimientos |

[Registro de pruebas](evidencias/jose/huellared.txt)
