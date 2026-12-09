-- Responsable: Alejandro
-- Ejercicio: 1.1
-- Requisitos: Variable atada a su relación; expresión segura
-- Pregunta: ¿Qué tratamientos duraron más de 40 días?
-- TRC (RelaX): { t.id_animal, t.num_atencion, t.diagnostico, t.duracion_dias | tratamiento(t) and t.duracion_dias > 40 }
SELECT t.id_animal, t.num_atencion, t.diagnostico, t.duracion_dias
FROM tratamiento t
WHERE t.duracion_dias > 40
ORDER BY t.id_animal;
