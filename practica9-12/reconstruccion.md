# Reconstrucción completa — 2.1

Responsable: Gael Zamudio. Comprobación: 5 de diciembre de 2026, PostgreSQL 17.11 del
servicio Docker dedicado; ejecutor Python desde el equipo, conexión 127.0.0.1:5435.

```sh
docker compose run --rm tareas reconstruir --veces 2
```

El único punto de entrada es scripts/ejecutar.py. Valida nombres fijos y la marca del clúster
en postgres, ejecuta DROP DATABASE y CREATE DATABASE, aplica esquema/001, configura roles,
carga como huellared_app, aplica 002–003 y las migraciones nuevas implementadas en orden.
Una operación fallida produce código distinto de cero. Las plantillas aún no se aplican ni
se registran como migraciones completas; el modo entrega las rechaza antes de reconstruir.

Dos reconstrucciones consecutivas finalizaron con código 0, cada una con 7,205 filas
operativas y cero rechazos. Las tablas didácticas normalizadas contienen además 420 rescates
y 92 zonas; no se suman al total operativo. La comprobación de reunión de 003 dio cero diferencias.

Salida original: [dos corridas](evidencias/gael/2.1-dos-reconstrucciones.txt).
Segunda corrida completa: [terminal](evidencias/gael/2.1-segunda-corrida.txt).
Conteos: [JSON](evidencias/gael/2.1-conteos.json).

| Tabla | Filas tras la reconstrucción |
|---|---:|
| normalizacion.rescate | 420 |
| normalizacion.zona | 92 |
| public.adopcion | 294 |
| public.adoptante | 260 |
| public.animal | 480 |
| public.atencion_medica | 1609 |
| public.cirugia | 178 |
| public.clinica | 25 |
| public.estancia | 247 |
| public.gato | 187 |
| public.hogar_especie | 102 |
| public.hogar_temporal | 60 |
| public.otro | 53 |
| public.perro | 240 |
| public.persona | 420 |
| public.rescate | 420 |
| public.rescate_rescatista | 742 |
| public.rescatista | 90 |
| public.seguimiento | 449 |
| public.solicitud_adopcion | 399 |
| public.tratamiento | 340 |
| public.vacuna | 12 |
| public.vacunacion | 479 |
| public.veterinario | 25 |
| public.zona | 94 |
