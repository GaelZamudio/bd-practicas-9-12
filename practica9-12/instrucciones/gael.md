# Gael — infraestructura e integración

Rama personal: feat/practica9-12-gael; preparación común en practica9-12.
Responsable de 2.1, 2.3, 3.3 y Parte 5; no tiene consultas colectivas 3.1 ni cuestionario asignados.

- Reconstrucción: scripts/ejecutar.py; ejecutar reconstruir --veces 2, conservar segunda salida y conteos en reconstruccion.md.
- Portabilidad: scripts/portar.py y portabilidad/; cinco consultas verificadas en PostgreSQL y SQLite; registrar diferencias reales.
- Rendimiento: scripts/medir.py y rendimiento/060–061; 100 mil filas, planes antes/después, ANALYZE, operadores, factor, consulta sin índice, tamaño e INSERT masivo comparable.
- Integración: Compose, Dockerfile, manifest, scripts y workflow; incorporar las contribuciones sin completar ficticiamente sus pruebas.
- Individual: tres consultas en integrantes/gael/; explicación personal del disparador cuando esté integrado.

Comandos y conexiones en CONTRIBUTING. Estado de ejecuciones en verificacion.md.
Para publicar la preparación una vez revisada: git add -A; git commit -m "feat(practica9-12): prepare reproducible environment and team exercises";
git push -u origin master; git push -u origin practica9-12. Revisar diff antes de stage y no incluir secretos.
El remoto anterior tiene push deshabilitado. No fusionar practica9-12 a master antes de completar y revisar el PR final.

## Checklist

- [x] Revisar resultados de dos reconstrucciones y comparación entre gestores.
- [x] Conservar mediciones y planes reales de rendimiento.
- [ ] Incorporar universidad_avanzada y cuestionario/experimento d oficiales cuando se reciban.
- [ ] Obtener evidencia real de CI fallido y aprobado mediante PR.
- [ ] Explicar personalmente uno de los disparadores integrados.
- [ ] Validar entrega estricta, revisar aportaciones y obtener revisión de otro integrante.
## Inicio y entrega

Seguir CONTRIBUTING desde la raíz: clonar y cambiar a la rama existente `feat/practica9-12-gael`. Las ramas las crea y publica Gael; no es necesario crear otra.
Arrancar `docker compose run --build --rm tareas desarrollo`. PostgreSQL queda en 127.0.0.1:5435.
No editar base/, Compose, scripts compartidos ni archivos de otro integrante sin coordinación.
Cada archivo incluye el ejercicio y requisito. Sustituir TODO por implementación y evidencia comprobada.
Guardar imágenes/textos en evidencias/<nombre>/ y enlazarlos desde el documento.
Hacer commits propios en días distintos. Fecha interna: 9 de diciembre por la noche.
PR personal hacia practica9-12; nunca directamente a master. Revisar los resultados de Actions.

## Cierre de integración

1. Incorporar los recursos oficiales de Universidad cuando estén disponibles.
2. Revisar cada PR hacia practica9-12: archivos asignados, preguntas, resultados y Actions.
   Las rutas existentes del manifiesto se ejecutan automáticamente al implementar las plantillas;
   solo registrar rutas nuevas si se acuerdan archivos adicionales.
3. Completar la explicación del disparador en integrantes/gael.md sobre la implementación real.
4. Conservar las capturas auténticas de Actions en evidencias/gael/5-ci-fallo.png y 5-ci-exito.png,
   con las URLs de las ejecuciones en verificacion.md.
5. Con las contribuciones integradas, ejecutar desde la raíz:

```sh
docker compose run --build --rm tareas desarrollo
docker compose run --rm tareas documentar
docker compose run --rm tareas validar
docker compose run --rm tareas entrega
```

`documentar` reúne el cuestionario e incorpora los resultados ejecutados en consultas.md;
revisar los cambios antes de confirmarlos. `validar` comprueba los entregables sin reconstruir.
`entrega` reconstruye y ejecuta el conjunto con exigencias estrictas. Un fallo debe corregirse,
no omitirse. Los resultados quedan en salida/; las evidencias seleccionadas se conservan en evidencias/.
6. Abrir el PR practica9-12 → master, obtener revisión de otro integrante y comprobar Actions.

La integración y las evidencias remotas requieren comprobar las contribuciones finales;
no quedan acreditadas por la ejecución de desarrollo con plantillas.
