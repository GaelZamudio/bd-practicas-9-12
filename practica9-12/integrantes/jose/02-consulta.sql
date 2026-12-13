-- Responsable: jose
-- Ejercicio: Individual
-- Requisitos: Consulta propia distinta de colectivas; álgebra o cálculo y resultado documentados
-- Pregunta: ¿Cuántos animales hay por estado actual?
SELECT estado_actual, count(*) AS total_animales
FROM animal
GROUP BY estado_actual
ORDER BY estado_actual;
