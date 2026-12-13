-- Responsable: Gael. Ejercicio 2.3.
-- Pregunta: ¿Qué animales están disponibles para adopción?
SELECT id_animal, nombre FROM animal WHERE estado_actual = 'disponible_adopcion' ORDER BY id_animal;
