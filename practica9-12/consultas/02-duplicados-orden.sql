-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: ORDER BY con dos o más columnas
-- Pregunta: ¿Qué animales están disponibles para adopción, ordenados por especie y del más joven al más viejo?
SELECT id_animal, nombre, especie, fecha_nacimiento_aprox
FROM animal
WHERE estado_actual = 'disponible_adopcion'
ORDER BY especie, fecha_nacimiento_aprox DESC NULLS LAST, id_animal;
