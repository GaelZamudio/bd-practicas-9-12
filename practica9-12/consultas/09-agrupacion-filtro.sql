-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: WHERE frente a HAVING
-- Pregunta: ¿En qué municipios hubo al menos 20 rescates en la calle?
SELECT z.municipio, COUNT(*) AS rescates_en_calle
FROM rescate r
JOIN zona z ON z.id_zona = r.id_zona
WHERE r.tipo_ingreso = 'rescate_en_calle'
GROUP BY z.municipio
HAVING COUNT(*) >= 20
ORDER BY rescates_en_calle DESC, z.municipio;
