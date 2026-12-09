-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: LEFT JOIN; identificar filas que perdería INNER JOIN
-- Pregunta: ¿Cuántas estancias ha recibido cada hogar temporal, incluidos los que nunca han recibido un animal?
SELECT h.id_hogar, h.alias, h.activo, COUNT(e.id_animal) AS estancias
FROM hogar_temporal h
LEFT JOIN estancia e ON e.id_hogar = h.id_hogar
GROUP BY h.id_hogar, h.alias, h.activo
ORDER BY estancias, h.id_hogar;
