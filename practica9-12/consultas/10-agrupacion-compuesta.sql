-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: GROUP BY con varias columnas y HAVING
-- Pregunta: ¿Cuántos animales hay por especie y estado, mostrando solo las combinaciones con al menos 20?
SELECT especie, estado_actual, COUNT(*) AS animales
FROM animal
GROUP BY especie, estado_actual
HAVING COUNT(*) >= 20
ORDER BY especie, animales DESC;
