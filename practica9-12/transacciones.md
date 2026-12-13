# Edición por lotes — 2.4

Responsable: José.

El ejecutor usa una copia desechable. Sin BEGIN/COMMIT/ROLLBACK de nivel superior; la transacción la controla el ejecutor.

## Situación del dominio y objetos

La migración [020](migraciones/huellared/020-historico.sql) crea `solicitud_adopcion_historico` con la misma clave compuesta de la solicitud y una marca temporal de archivo. La operación solo toma solicitudes en estado terminal con más de 30 días; el umbral está en la prueba y corresponde a una depuración demostrativa, no a borrar solicitudes pendientes.

## INSERT SELECT, UPDATE y DELETE con subconsulta

La prueba [02-transacciones.sql](pruebas/02-transacciones.sql) guarda el conjunto candidato en una tabla temporal, copia sus filas con `INSERT ... SELECT`, actualiza observaciones mediante una subconsulta y elimina las filas operativas con otra subconsulta. La tabla auxiliar conserva los valores previos a la modificación.

## Conteos, conservación de conjuntos y atomicidad

La prueba compara el conteo de candidatos con el de filas archivadas, comprueba que ninguna fila siga en la tabla activa y compara ambos conjuntos con `EXCEPT ALL` en las dos direcciones. La PK compuesta del histórico impide duplicados. Todo se ejecuta dentro de la transacción que controla el ejecutor y termina en rollback sobre una copia; así la prueba no cambia la base fuente.

## Resultado en PostgreSQL 17

Se archivaron 57 solicitudes. En la tabla operativa quedaron cero filas del lote y la diferencia en ambos sentidos fue vacía.

[Registro de pruebas](evidencias/jose/huellared.txt)
