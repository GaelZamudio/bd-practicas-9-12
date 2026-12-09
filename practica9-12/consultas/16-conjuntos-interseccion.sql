-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: INTERSECT o EXCEPT
-- Pregunta: ¿Qué personas son adoptantes y también rescatistas?
SELECT id_persona FROM adoptante
INTERSECT
SELECT id_persona FROM rescatista
ORDER BY id_persona;
