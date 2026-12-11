-- Responsable: Gael. Ejercicio 2.3.
-- Pregunta: ¿Qué animales tienen vacunación y cirugía?
SELECT id_animal FROM vacunacion INTERSECT SELECT id_animal FROM cirugia ORDER BY id_animal;
