-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: Pregunta con todos y doble NOT EXISTS
-- Pregunta: ¿Qué animales han recibido todas las vacunas del catálogo para su especie?
SELECT a.id_animal, a.nombre, a.especie
FROM animal a
WHERE NOT EXISTS (
    SELECT 1 FROM vacuna v
    WHERE v.especie_destino = a.especie
      AND NOT EXISTS (
        SELECT 1 FROM vacunacion x
        WHERE x.id_animal = a.id_animal AND x.id_vacuna = v.id_vacuna))
  AND EXISTS (SELECT 1 FROM vacuna v WHERE v.especie_destino = a.especie)
ORDER BY a.id_animal;
