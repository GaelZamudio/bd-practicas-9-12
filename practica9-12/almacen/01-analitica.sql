-- Responsable: Alejandro
-- Ejercicio: 3.4
-- Requisitos: Agrupar por dimensiones, comparar con tablero/artículo; explicar diferencias
-- Pregunta: ¿Cuántos sismos registró el catálogo cada año de 2015 a 2024, cuál fue la magnitud máxima y cuánto cambió frente al año anterior?
SELECT t.anio,
       COUNT(*) AS sismos,
       MAX(s.magnitud) AS magnitud_maxima,
       COUNT(*) - LAG(COUNT(*)) OVER (ORDER BY t.anio) AS cambio_vs_anio_anterior
FROM dim_sismos s
JOIN dim_tiempo t ON t.id_tiempo = s.id_sismo
WHERE t.anio BETWEEN 2015 AND 2024
GROUP BY t.anio
ORDER BY t.anio;
