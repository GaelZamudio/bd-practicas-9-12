-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: JOIN de tres o más tablas
-- Pregunta: ¿Qué cirugías tuvieron complicaciones, quién las hizo y en qué clínica?
SELECT c.id_animal, c.tipo_cirugia, c.complicaciones, am.fecha,
       p.nombres || ' ' || p.ap_paterno AS veterinario, cl.nombre AS clinica
FROM cirugia c
JOIN atencion_medica am ON am.id_animal = c.id_animal AND am.num_atencion = c.num_atencion
LEFT JOIN persona p ON p.id_persona = am.id_persona
LEFT JOIN clinica cl ON cl.id_clinica = am.id_clinica
WHERE c.complicaciones IS NOT NULL
ORDER BY am.fecha, c.id_animal;
