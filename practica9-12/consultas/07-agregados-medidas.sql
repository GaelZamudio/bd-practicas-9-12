-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: SUM, AVG, MIN, MAX y efecto de NULL
-- Pregunta: ¿Cuál es el intervalo de refuerzo de las vacunas del catálogo, y cómo cambia el promedio si se cuenta la vacuna sin intervalo?
SELECT COUNT(*) AS vacunas,
       COUNT(intervalo_refuerzo_dias) AS con_intervalo,
       SUM(intervalo_refuerzo_dias) AS suma_dias,
       ROUND(AVG(intervalo_refuerzo_dias), 2) AS promedio_ignora_null,
       ROUND(AVG(COALESCE(intervalo_refuerzo_dias, 0)), 2) AS promedio_null_como_cero,
       MIN(intervalo_refuerzo_dias) AS minimo,
       MAX(intervalo_refuerzo_dias) AS maximo
FROM vacuna;
