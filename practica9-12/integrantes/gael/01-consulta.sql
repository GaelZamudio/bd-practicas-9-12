-- Responsable: Gael Zamudio. Trabajo individual.
-- Pregunta: ¿Qué madres registradas tienen alguna cría con adopción vigente?
SELECT m.id_animal, m.nombre
FROM animal m
WHERE EXISTS (
 SELECT 1 FROM animal h JOIN adopcion d ON d.id_animal=h.id_animal
 WHERE h.id_madre=m.id_animal AND d.fecha_devolucion IS NULL
)
ORDER BY m.id_animal;
