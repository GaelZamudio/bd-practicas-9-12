-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: EXISTS correlacionado
-- Pregunta: ¿Qué veterinarios han vacunado al menos a un ave contra Newcastle?
SELECT v.id_persona, p.nombres, p.ap_paterno, v.especialidad
FROM veterinario v
JOIN persona p ON p.id_persona = v.id_persona
WHERE EXISTS (
    SELECT 1
    FROM atencion_medica am
    JOIN vacunacion x ON x.id_animal = am.id_animal AND x.num_atencion = am.num_atencion
    JOIN vacuna va ON va.id_vacuna = x.id_vacuna
    WHERE am.id_persona = v.id_persona AND va.nombre = 'Newcastle (aves)')
ORDER BY v.id_persona;
