-- Responsable: jose
-- Ejercicio: Individual
-- Requisitos: Consulta propia distinta de colectivas; debe ser correlacionada
-- Pregunta: ¿Qué animales tienen atenciones médicas pero todavía no han recibido vacunación?
SELECT a.id_animal, a.nombre
FROM animal AS a
WHERE EXISTS (SELECT 1 FROM atencion_medica AS am WHERE am.id_animal = a.id_animal)
  AND NOT EXISTS (SELECT 1 FROM vacunacion AS v WHERE v.id_animal = a.id_animal)
ORDER BY a.id_animal;
