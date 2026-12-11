-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: NOT EXISTS correlacionado
-- Pregunta: ¿Qué adopciones vigentes todavía no tienen ninguna visita de seguimiento?
SELECT d.id_animal, d.id_persona, d.fecha_adopcion
FROM adopcion d
WHERE d.fecha_devolucion IS NULL
  AND NOT EXISTS (
    SELECT 1 FROM seguimiento s
    WHERE s.id_animal = d.id_animal AND s.id_persona = d.id_persona
      AND s.fecha_adopcion = d.fecha_adopcion)
ORDER BY d.fecha_adopcion, d.id_animal;
