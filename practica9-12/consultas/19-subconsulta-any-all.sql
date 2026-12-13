-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: WHERE ANY o ALL
-- Pregunta: ¿Qué tratamientos de sarna duraron más que todos los tratamientos de otitis?
SELECT id_animal, num_atencion, duracion_dias
FROM tratamiento
WHERE diagnostico = 'Sarna sarcóptica'
  AND duracion_dias > ALL (
    SELECT duracion_dias FROM tratamiento WHERE diagnostico = 'Otitis')
ORDER BY duracion_dias DESC, id_animal;
