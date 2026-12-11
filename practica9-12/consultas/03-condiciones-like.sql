-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: LIKE
-- Pregunta: ¿Qué rescates ocurrieron afuera de una escuela?
SELECT id_rescate, descripcion_lugar, fecha_hora, tipo_ingreso
FROM rescate
WHERE descripcion_lugar LIKE 'Afuera de una escuela%'
ORDER BY fecha_hora, id_rescate;
