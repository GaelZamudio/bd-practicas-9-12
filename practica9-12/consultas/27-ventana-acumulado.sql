-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: Segunda función de ventana y marco explícito
-- Pregunta: ¿Cuántas adopciones hubo cada año y cuántas acumuladas lleva la red?
SELECT EXTRACT(YEAR FROM fecha_adopcion)::int AS anio,
       COUNT(*) AS adopciones,
       SUM(COUNT(*)) OVER (ORDER BY EXTRACT(YEAR FROM fecha_adopcion)
                           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS acumuladas
FROM adopcion
GROUP BY EXTRACT(YEAR FROM fecha_adopcion)
ORDER BY anio;
