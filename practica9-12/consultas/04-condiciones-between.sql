-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: BETWEEN
-- Pregunta: ¿Qué tratamientos duraron entre 30 y 45 días, ambos incluidos?
SELECT id_animal, num_atencion, diagnostico, duracion_dias
FROM tratamiento
WHERE duracion_dias BETWEEN 30 AND 45
ORDER BY duracion_dias, id_animal, num_atencion;
