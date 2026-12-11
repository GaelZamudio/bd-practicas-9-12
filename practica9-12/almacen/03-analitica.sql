-- Responsable: Alejandro
-- Ejercicio: 3.4
-- Requisitos: Agrupar por dimensiones, comparar con tablero/artículo; usar función de ventana
-- Pregunta: ¿Cuántos sismos hubo cada mes de 2017 y cuántos se habían acumulado en el año al cierre de cada mes?
SELECT t.mes,
       COUNT(*) AS sismos,
       SUM(COUNT(*)) OVER (ORDER BY t.mes
                           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS acumulado,
       MAX(s.magnitud) AS magnitud_maxima
FROM dim_sismos s
JOIN dim_tiempo t ON t.id_tiempo = s.id_sismo
WHERE t.anio = 2017
GROUP BY t.mes
ORDER BY t.mes;
