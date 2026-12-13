# Alejandro — instrucciones

Rama: feat/practica9-12-alejandro. Referencias: huellared.md y almacen-asignado.md en ../referencias/.

| Ejercicio | Archivos | Trabajo y comprobación |
|---|---|---|
| 1.1 | calculo.md; calculo/01–05 | Escribir cinco TRC antes del SQL; una EXISTS, una todos con doble NOT EXISTS, variables ligadas; ejecutar grupo.txt y comparar mismas filas con --muestra; cinco capturas |
| 1.2 | calculo.md | Una consulta en cálculo de dominios, comparar variables y claridad; escrito, no requiere pestaña RelaX |
| 1.3 | calculo.md; calculo/06 | División heredada (hogares que aceptan todas las especies): álgebra, TRC y SQL; igualdad de resultados, explicar cómo/qué |
| 3.1 | consultas/01–27; consultas.md | Pregunta real, SQL, filas, resultado y comprobación manual. Cada archivo ya distribuye operadores; no saltarse categorías |
| 3.2 | cuestionario/21-30.sql y .md | Incorporar enunciados oficiales; resolver empates; no inventar preguntas |
| 3.4 | almacen/01–03; almacen.md | Tres agrupaciones por dimensiones, al menos una ventana; comparar con fuente/tablero indicando filtros y diferencias |
| Individual | integrantes/alejandro.md y alejandro/01–03 | Tres preguntas propias, mínimo una correlacionada, cálculo/álgebra, resultado y explicación personal de un trigger |

## Orden

Primero cálculo y consultas de HuellaRed: no dependen de las migraciones de José.
Después sismos; cuestionario al recibir recursos oficiales. Individual: reservar preguntas
distintas de las colectivas y de los otros integrantes. Las preguntas de Gael figuran en su documento.
No comparar resultados de base completa y muestra RelaX.

## Ejecutar y documentar

```sh
docker compose run --rm tareas consulta --archivo practica9-12/calculo/01-tuplas.sql --muestra
docker compose run --rm tareas consulta --archivo practica9-12/consultas/01-proyeccion.sql
docker compose run --rm tareas consultas --grupo 3.1
docker compose run --rm tareas consultas --grupo 3.4
docker compose run --rm tareas consultas --grupo 3.2
docker compose run --rm tareas consultas --grupo individual-alejandro
docker compose run --rm tareas documentar
docker compose run --rm tareas duplicados
```

Salida: CSV y Markdown completos en salida/consultas; documentar inserta SQL/resultados en
consultas.md. Escribir personalmente la verificación: elegir filas identificables, conteos
independientes y casos NULL; en JOIN externo indicar qué filas desaparecerían con INNER JOIN.
No es suficiente que el SQL no dé error. Para 3.4 no basta citar un artículo: contrastar cifras
de la misma población, dimensiones, periodo y filtros.

## Checklist

- [ ] 1.1–1.3 completas con cinco capturas legibles y misma muestra.
- [ ] 27 consultas ejecutadas, categorías cubiertas y comprobación razonada.
- [ ] 21–30 oficiales resueltas y resultados reales.
- [ ] Tres analíticas de sismos con comparación externa.
- [ ] Individual completo, sin duplicados.
- [ ] Commits en días distintos y PR a practica9-12 con pruebas.

## Inicio y entrega

Seguir CONTRIBUTING desde la raíz: clonar y cambiar a la rama existente `feat/practica9-12-alejandro`. Las ramas las crea y publica Gael; no es necesario crear otra.
Arrancar `docker compose run --build --rm tareas desarrollo`. PostgreSQL queda en 127.0.0.1:5435.
No editar base/, Compose, scripts compartidos ni archivos de otro integrante sin coordinación.
Cada archivo incluye el ejercicio y requisito. Sustituir TODO por implementación y evidencia comprobada.
Guardar imágenes/textos en evidencias/<nombre>/ y enlazarlos desde el documento.
Hacer commits propios en días distintos. Fecha interna: 9 de diciembre por la noche.
PR personal hacia practica9-12; nunca directamente a master. Revisar los resultados de Actions.
