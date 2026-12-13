# Procedimientos — 4.3

Responsable: José.

Dos procedimientos del dominio; al menos uno con parámetros y dos tablas.

## Operación 1 y validaciones

`registrar_adopcion(animal, adoptante, fecha)` valida que exista el animal, esté disponible y no tenga adopción vigente. Después inserta la adopción y cambia el estado del animal; cualquier error cancela ambas escrituras dentro de la misma llamada/transacción. La validación y el bloqueo `FOR UPDATE` evitan adoptar dos veces el mismo animal concurrentemente. Véase [040](migraciones/huellared/040-procedimiento-1.sql).

## Operación 2 y validaciones

`cerrar_estancia(animal, fecha_fin, motivo)` exige una estancia abierta, una fecha no anterior al inicio y un motivo no vacío. Actualiza la estancia y marca disponible para adopción al animal que estaba en hogar temporal. Ambas tablas cambian atómicamente. Véase [041](migraciones/huellared/041-procedimiento-2.sql).

## Éxito, rechazo y conteos

La prueba [06](pruebas/06-procedimientos.sql) comprueba una adopción y un cierre exitosos; después repite cada operación y exige que se rechace sin dejar escrituras parciales. La ejecución automatizada usa una copia descartable y rollback.

## Qué reescribir en SQLite: no dispone de CREATE PROCEDURE ni roles de servidor

SQLite no tiene `CREATE PROCEDURE`, roles de servidor, `SECURITY DEFINER` ni `GRANT EXECUTE`. En una aplicación SQLite la lógica tendría que implementarse en código de aplicación dentro de una transacción explícita, validar los mismos predicados y limitar el acceso al archivo mediante permisos del sistema operativo. Los triggers SQL pueden cubrir reglas locales, pero no sustituyen el control de identidad del servidor.

## Resultado en PostgreSQL 17

Adopciones vigentes del animal elegido antes, después y tras repetir la llamada: 0 → 1 → 1. Estancias abiertas del segundo animal: 1 → 0 → 0. La llamada con adoptante inexistente revirtió el cambio de estado previo.

[Registro de pruebas](evidencias/jose/huellared.txt)
