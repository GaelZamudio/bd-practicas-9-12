-- Responsable: Gael Zamudio. Trabajo individual.
-- Pregunta: ¿Qué veterinarios han atendido tanto una cirugía como un tratamiento?
SELECT v.id_persona, p.nombres, p.ap_paterno
FROM veterinario v JOIN persona p ON p.id_persona=v.id_persona
WHERE EXISTS (SELECT 1 FROM atencion_medica a WHERE a.id_persona=v.id_persona AND a.tipo='cirugia')
  AND EXISTS (SELECT 1 FROM atencion_medica a WHERE a.id_persona=v.id_persona AND a.tipo='tratamiento')
ORDER BY v.id_persona;
