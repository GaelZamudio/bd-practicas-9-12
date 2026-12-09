-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: COUNT(*) frente a COUNT(columna) y NULL
-- Pregunta: ¿Cuántas atenciones médicas hay en total y cuántas tienen registrados veterinario, clínica y observaciones?
SELECT COUNT(*) AS atenciones,
       COUNT(id_persona) AS con_veterinario,
       COUNT(id_clinica) AS con_clinica,
       COUNT(observaciones) AS con_observaciones
FROM atencion_medica;
