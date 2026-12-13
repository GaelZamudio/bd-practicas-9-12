-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: Self join con alias
-- Pregunta: ¿Qué animales son hermanos porque comparten la misma madre registrada?
SELECT a.id_madre, a.id_animal AS hermano_1, a.nombre AS nombre_1,
       b.id_animal AS hermano_2, b.nombre AS nombre_2
FROM animal a
JOIN animal b ON b.id_madre = a.id_madre AND a.id_animal < b.id_animal
ORDER BY a.id_madre, a.id_animal, b.id_animal;
