-- Responsable: Gael. Ejercicio 2.3.
-- Pregunta: ¿Cuántos animales hay de cada especie?
SELECT CAST(especie AS TEXT) AS especie, COUNT(*) AS cantidad FROM animal GROUP BY especie ORDER BY CAST(especie AS TEXT);
