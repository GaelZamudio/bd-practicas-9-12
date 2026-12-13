-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: Subconsulta en FROM que requiera una etapa intermedia
-- Pregunta: ¿Cuántos animales llegaron en promedio por rescate según el tipo de ingreso?
SELECT r.tipo_ingreso, COUNT(*) AS rescates,
       ROUND(AVG(t.animales), 2) AS animales_por_rescate, MAX(t.animales) AS maximo
FROM (SELECT id_rescate, COUNT(*) AS animales
      FROM animal GROUP BY id_rescate) AS t
JOIN rescate r ON r.id_rescate = t.id_rescate
GROUP BY r.tipo_ingreso
ORDER BY animales_por_rescate DESC, r.tipo_ingreso;
