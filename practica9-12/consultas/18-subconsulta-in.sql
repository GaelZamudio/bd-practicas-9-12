-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: WHERE IN con varias filas
-- Pregunta: ¿Qué animales fueron rescatados en colonias de Coyoacán?
SELECT id_animal, nombre, especie, id_rescate
FROM animal
WHERE id_rescate IN (
    SELECT id_rescate FROM rescate
    WHERE id_zona IN (SELECT id_zona FROM zona WHERE municipio = 'Coyoacán'))
ORDER BY id_animal;
