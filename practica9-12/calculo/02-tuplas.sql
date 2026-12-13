-- Responsable: Alejandro
-- Ejercicio: 1.1
-- Requisitos: Todos; NOT EXISTS / negación de existencia
-- Pregunta: ¿Qué adoptantes adoptaron todos los animales que solicitaron?
-- TRC (RelaX): { d.id_persona | adoptante(d) and exists s ( solicitud_adopcion(s) and s.id_persona = d.id_persona ) and not exists s2 ( solicitud_adopcion(s2) and s2.id_persona = d.id_persona and not exists x ( adopcion(x) and x.id_persona = d.id_persona and x.id_animal = s2.id_animal ) ) }
SELECT d.id_persona
FROM adoptante d
WHERE EXISTS (SELECT 1 FROM solicitud_adopcion s WHERE s.id_persona = d.id_persona)
  AND NOT EXISTS (
    SELECT 1 FROM solicitud_adopcion s2
    WHERE s2.id_persona = d.id_persona
      AND NOT EXISTS (
        SELECT 1 FROM adopcion x
        WHERE x.id_persona = d.id_persona AND x.id_animal = s2.id_animal))
ORDER BY d.id_persona;
