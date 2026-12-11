-- Responsable: alejandro
-- Ejercicio: Individual
-- Requisitos: Consulta propia distinta de colectivas; álgebra o cálculo y resultado documentados
-- Pregunta: ¿Qué animales han pasado por más de un hogar temporal?
SELECT a.id_animal, a.nombre, a.especie, COUNT(DISTINCT e.id_hogar) AS hogares
FROM animal a
JOIN estancia e ON e.id_animal = a.id_animal
GROUP BY a.id_animal, a.nombre, a.especie
HAVING COUNT(DISTINCT e.id_hogar) > 1
ORDER BY hogares DESC, a.id_animal;
