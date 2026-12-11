-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: GROUP BY y HAVING
-- Pregunta: ¿Qué diagnósticos se han tratado al menos 40 veces y cuánto duran en promedio?
SELECT diagnostico, COUNT(*) AS tratamientos, ROUND(AVG(duracion_dias), 1) AS dias_promedio
FROM tratamiento
GROUP BY diagnostico
HAVING COUNT(*) >= 40
ORDER BY tratamientos DESC, diagnostico;
