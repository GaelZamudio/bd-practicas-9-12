-- Responsable: alejandro
-- Ejercicio: Individual
-- Requisitos: Consulta propia distinta de colectivas; debe ser correlacionada
-- Pregunta: ¿Qué animales fueron devueltos por un adoptante y después los adoptó otra persona?
SELECT d.id_animal, a.nombre, a.especie, d.id_persona AS adoptante_actual, d.fecha_adopcion
FROM adopcion d
JOIN animal a ON a.id_animal = d.id_animal
WHERE EXISTS (
    SELECT 1 FROM adopcion p
    WHERE p.id_animal = d.id_animal
      AND p.id_persona <> d.id_persona
      AND p.fecha_devolucion IS NOT NULL
      AND p.fecha_devolucion <= d.fecha_adopcion)
ORDER BY d.fecha_adopcion, d.id_animal;
