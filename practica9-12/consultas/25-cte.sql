-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: WITH
-- Pregunta: ¿Qué municipios concentran más rescates que el promedio por municipio, y qué porcentaje del total representan?
WITH por_municipio AS (
    SELECT z.municipio, COUNT(*) AS rescates
    FROM rescate r JOIN zona z ON z.id_zona = r.id_zona
    GROUP BY z.municipio
), totales AS (
    SELECT SUM(rescates) AS total, AVG(rescates) AS promedio FROM por_municipio
)
SELECT m.municipio, m.rescates,
       ROUND(100.0 * m.rescates / t.total, 1) AS porcentaje
FROM por_municipio m CROSS JOIN totales t
WHERE m.rescates > t.promedio
ORDER BY m.rescates DESC, m.municipio;
