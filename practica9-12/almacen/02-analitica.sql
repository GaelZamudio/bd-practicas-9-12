-- Responsable: Alejandro
-- Ejercicio: 3.4
-- Requisitos: Agrupar por dimensiones, comparar con tablero/artículo; explicar diferencias
-- Pregunta: ¿Qué estados concentraron más epicentros en 2017 y qué porcentaje del total del año representa cada uno?
SELECT RANK() OVER (ORDER BY COUNT(*) DESC) AS lugar,
       COALESCE(NULLIF(s.nombre_estado, ''), '(sin estado: mar o frontera)') AS estado,
       COUNT(*) AS sismos,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS porcentaje
FROM dim_sismos s
JOIN dim_tiempo t ON t.id_tiempo = s.id_sismo
WHERE t.anio = 2017
GROUP BY COALESCE(NULLIF(s.nombre_estado, ''), '(sin estado: mar o frontera)')
ORDER BY lugar, estado
LIMIT 8;
