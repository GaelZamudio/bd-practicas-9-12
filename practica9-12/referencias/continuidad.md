# Continuidad y limpieza

Base: rama principal registrada como `anterior/master`, commit `f5cc1` (Merge practica6-8).
El master local anterior estaba atrasado en `8a6af`; la copia nueva parte del cierre integrado.
El repositorio anterior permanece en practica6-8, commit ee2f4e5571032cc01b9b0c1994d64e3d0fde313d. La comparación de sus archivos versionados contra ese commit no encontró diferencias (normalizando CRLF). El repositorio anterior no se modifica. Se copió su historial de forma independiente porque
la clonación local falló al iniciar el transporte Git en este entorno. No se copiaron cambios sin commit.
El remoto `anterior` conserva la URL de consulta y tiene deshabilitado el push.

Se conservan base/huellared, base/sismos y su licencia, migraciones 001–003,
normalizacion.md, grupo/muestra/exportador RelaX y la división 13. Los scripts de
inicialización y carga de sismos se reutilizan. La ejecución anterior completa sigue
disponible en el repositorio original y en master; practica9-12 incorpora un ejecutor nuevo.

Se retiran capturas y entregas de consultas anteriores que no requiere este bloque.
El ejecutor antiguo dependía de esos documentos; se reemplaza por el de practica9-12.
No se eliminan objetos Git: los archivos permanecen recuperables en el historial.

## Ajustes mínimos a lo heredado

El exportador conserva su algoritmo y ahora limita explícitamente tablas y FK al modelo
operativo original para que futuras tablas de auditoría no rompan el grupo compartido.
Su README se actualiza al servicio tareas. Esquema, dominios, roles, generador, cargador
y migraciones 002–003 se mantienen; la infraestructura nueva los invoca.

## Archivos retirados del árbol de trabajo
- `docker/ejecutar_consultas.py`
- `docker/preparar_base.py`
- `practica6-8/algebra-sismos.md`
- `practica6-8/algebra.md`
- `practica6-8/almacen-y-formas-normales.md`
- `practica6-8/consultas/huellared/01-seleccion.sql`
- `practica6-8/consultas/huellared/02-proyeccion.sql`
- `practica6-8/consultas/huellared/03-composicion.sql`
- `practica6-8/consultas/huellared/04-union.sql`
- `practica6-8/consultas/huellared/05-diferencia.sql`
- `practica6-8/consultas/huellared/06-interseccion.sql`
- `practica6-8/consultas/huellared/07-producto-cartesiano.sql`
- `practica6-8/consultas/huellared/08-reunion-natural.sql`
- `practica6-8/consultas/huellared/09-reunion-theta.sql`
- `practica6-8/consultas/huellared/10-reunion-externa.sql`
- `practica6-8/consultas/huellared/11-agrupacion-a.sql`
- `practica6-8/consultas/huellared/12-agrupacion-b.sql`
- `practica6-8/consultas/huellared/resultados.json`
- `practica6-8/consultas/sismos/01-consulta.sql`
- `practica6-8/consultas/sismos/02-consulta.sql`
- `practica6-8/consultas/sismos/03-consulta.sql`
- `practica6-8/evidencias/huellared/2.2/01-relax.png`
- `practica6-8/evidencias/huellared/2.2/02-relax-parte-1.png`
- `practica6-8/evidencias/huellared/2.2/02-relax-parte-2.png`
- `practica6-8/evidencias/huellared/2.2/03-relax-parte-1.png`
- `practica6-8/evidencias/huellared/2.2/03-relax-parte-2.png`
- `practica6-8/evidencias/huellared/2.2/04-relax-parte-1.png`
- `practica6-8/evidencias/huellared/2.2/04-relax-parte-2.png`
- `practica6-8/evidencias/huellared/2.2/05-relax-parte-1.png`
- `practica6-8/evidencias/huellared/2.2/05-relax-parte-2.png`
- `practica6-8/evidencias/huellared/2.2/06-relax.png`
- `practica6-8/evidencias/huellared/2.2/07-relax-parte-1.png`
- `practica6-8/evidencias/huellared/2.2/07-relax-parte-2.png`
- `practica6-8/evidencias/huellared/2.2/08-relax-parte-1.png`
- `practica6-8/evidencias/huellared/2.2/08-relax-parte-2.png`
- `practica6-8/evidencias/huellared/2.2/09-relax-parte-1.png`
- `practica6-8/evidencias/huellared/2.2/09-relax-parte-2.png`
- `practica6-8/evidencias/huellared/2.2/10-relax-parte-1.png`
- `practica6-8/evidencias/huellared/2.2/10-relax-parte-2.png`
- `practica6-8/evidencias/huellared/2.2/11-relax-parte-1.png`
- `practica6-8/evidencias/huellared/2.2/11-relax-parte-2.png`
- `practica6-8/evidencias/huellared/2.2/12-relax-parte-1.png`
- `practica6-8/evidencias/huellared/2.2/12-relax-parte-2.png`
- `practica6-8/evidencias/huellared/2.2/13-relax.png`
- `practica6-8/evidencias/integrantes/GaelZamudio/01-relax-parte-1.png`
- `practica6-8/evidencias/integrantes/GaelZamudio/01-relax-parte-2.png`
- `practica6-8/evidencias/integrantes/GaelZamudio/02-relax-parte-1.png`
- `practica6-8/evidencias/integrantes/GaelZamudio/02-relax-parte-2.png`
- `practica6-8/evidencias/integrantes/GaelZamudio/03-relax-parte-1.png`
- `practica6-8/evidencias/integrantes/GaelZamudio/03-relax-parte-2.png`
- `practica6-8/evidencias/sismos/2.3/01-resultado.png`
- `practica6-8/evidencias/sismos/2.3/02-resultado.png`
- `practica6-8/evidencias/sismos/2.3/03-resultado-final.png`
- `practica6-8/evidencias/sismos/2.3/03-resultado.png`
- `practica6-8/integrantes/GaelZamudio.md`
- `practica6-8/integrantes/GaelZamudio.sql`
- `practica6-8/integrantes/alejandro-rojas.md`
- `practica6-8/integrantes/alejandro-rojas.sql`
- `practica6-8/integrantes/jose.md`
- `practica6-8/integrantes/jose.sql`
