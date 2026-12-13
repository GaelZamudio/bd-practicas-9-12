# Verificación y estado de integración

Fecha: 5 de diciembre de 2026. Responsable de integración: Gael Zamudio.

## Ejecutado

- PostgreSQL 17.11 del servicio Docker dedicado, puerto 5435. La conexión TCP fue comprobada;
  el motor Docker se inició desde la terminal del equipo. Los scripts se ejecutaron desde
  Python 3.13 del equipo contra ese contenedor; esto no se confunde con una construcción de imagen.
- Dos reconstrucciones consecutivas de HuellaRed, ambas código 0, 7,205 filas operativas y
  cero rechazos; [evidencia](evidencias/gael/2.1-dos-reconstrucciones.txt).
- Sismos: 32 zonas, 319,592 tiempos, 319,592 eventos, 32 registros económicos y 196,576 hechos;
  [carga real](evidencias/gael/5-carga-sismos.txt).
- Portabilidad: 23 tablas operativas y dos tablas normalizadas; cinco consultas coincidentes,
  cuatro rechazos de integridad y comprobaciones SQLite; [reporte](portabilidad.md).
- Rendimiento: 100,000 filas, planes reales antes/después, estadísticas, tamaño e inserción;
  [reporte](rendimiento.md).
- Tres consultas individuales de Gael: 24, 25 y 10 filas sobre la base completa, con SQL y
  expresión formal en [su documento](integrantes/gael.md).
- Flujo desarrollo completo desde el ejecutor: carga ambas bases, consultas implementadas,
  pruebas base, portabilidad, rendimiento y autopruebas de aislamiento/fallos. Finalizó código 0;
  [consola](evidencias/gael/5-desarrollo-local.txt). Las ocho pruebas de José son plantillas,
  no se reportan como aprobadas. Las autopruebas del ejecutor son independientes de esos ejercicios.
- El validador estricto terminó código 1 por implementaciones y recursos ausentes, como corresponde;
  [salida](evidencias/gael/5-rechazo-entrega-incompleta.txt).
- Sintaxis Python, estructura de 27 consultas, rutas del manifiesto, configuración Compose y
  diff sin errores de espacios comprobados.

## Ejecución completa en Docker

La construcción de la imagen y `docker compose run --build --rm tareas desarrollo`
terminaron correctamente en la terminal del equipo; [consola completa](evidencias/gael/5-desarrollo-docker.txt).
Esta ejecución confirma las cinco comparaciones entre gestores, las tres consultas individuales
(24, 25 y 10 filas) y las autopruebas de aislamiento y propagación de errores.
La medición de esta corrida fue 4.655 ms antes y 0.169 ms después del índice (27.54 veces).
El reporte de rendimiento conserva su medición anterior y sus planes asociados; son corridas distintas.
Las plantillas omitidas no cuentan como ejercicios aprobados. Esta evidencia es de Docker local,
no de GitHub Actions.

La exportación de portabilidad se volvió a comprobar después del ajuste de columnas explícitas.
En una copia se añadió una columna a animal y se vaciaron las tablas de normalización:
las cinco comparaciones siguieron coincidiendo. La base original permaneció sin cambios
y los resultados de salida se regeneraron desde ella; [prueba de integración](evidencias/gael/2.3-integracion-columnas.txt).

## Integración del 12 de diciembre

[Resumen de la ejecución](evidencias/gael/5-integracion.txt). Con PostgreSQL 17 en Docker y el ejecutor local se reconstruyeron HuellaRed y sismos. Se ejecutaron las seis consultas de cálculo sobre la muestra, las 27 colectivas, tres analíticas y nueve individuales. Las [ocho pruebas de HuellaRed](evidencias/jose/huellared.txt) y las autopruebas terminaron correctamente. La ejecución de desarrollo omite Universidad cuando no se dispone de sus archivos oficiales. El ejercicio 4.1 requiere el esquema, los datos y el experimento d.

## Integración continua

| PR | Resultado | Registro |
|---|---|---|
| [#1](https://github.com/GaelZamudio/bd-practicas-9-12/pull/1) | Falló la validación estricta por entregables incompletos | [Actions](https://github.com/GaelZamudio/bd-practicas-9-12/actions/runs/48702355915) |
| [#2](https://github.com/GaelZamudio/bd-practicas-9-12/pull/2) | Pasó el flujo de desarrollo de Alejandro | [Actions](https://github.com/GaelZamudio/bd-practicas-9-12/actions/runs/48716635009) |

Estas ejecuciones corresponden a las ramas de los PR antes de la integración local.

## Comprobaciones finales

- Regeneración RelaX completada: 23 tablas, entre 10 y 30 filas por tabla, 29 FK comprobadas;
  [consola](evidencias/gael/1-grupo-regenerado.txt). El grupo versionado no se sobrescribió.
- Autopruebas finales: rechazo de nombre ajeno, escritura en conexión de consulta rechazada,
  aserción fallida propagada, copia/rollback y tres consultas individuales contrastadas mediante
  consultas independientes; [salida](evidencias/gael/5-autopruebas.txt).
- Se comprobó el rechazo al intentar copiar HuellaRed mientras había una exportación activa.
  CREATE DATABASE TEMPLATE requiere cerrar sesiones de la base fuente; el mensaje lo explica
  y no desconecta esas sesiones automáticamente. Al terminar la exportación, las pruebas pasaron.
- [Auditoría de archivos](evidencias/gael/5-auditoria-repositorios.json): archivos versionados del
  repositorio original sin diferencias de contenido (normalizando CRLF), ningún archivo faltante
  y enlaces Markdown de la nueva entrega existentes.

Fuente de requisitos: [enunciado oficial](referencias/enunciado.pdf).
