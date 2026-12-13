-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: INNER JOIN
-- Pregunta: ¿Qué gatos dieron positivo a leucemia felina (FeLV) y en qué estado están?
SELECT a.id_animal, a.nombre, a.estado_actual, g.resultado_fiv
FROM animal a
INNER JOIN gato g ON g.id_animal = a.id_animal
WHERE g.resultado_felv = TRUE
ORDER BY a.id_animal;
