-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: DISTINCT
-- Pregunta: ¿Qué diagnósticos distintos se han registrado en los tratamientos?
SELECT DISTINCT diagnostico
FROM tratamiento
ORDER BY diagnostico;
