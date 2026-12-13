-- Responsable: Gael. Ejercicio 2.3.
-- Pregunta: ¿Qué clínicas no tienen atenciones registradas?
SELECT c.id_clinica, c.nombre FROM clinica c WHERE NOT EXISTS (SELECT 1 FROM atencion_medica a WHERE a.id_clinica=c.id_clinica) ORDER BY c.id_clinica;
