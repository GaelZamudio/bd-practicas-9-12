-- Responsable: jose
-- Ejercicio: Individual
-- Requisitos: Consulta propia distinta de colectivas; álgebra o cálculo y resultado documentados
-- Pregunta: ¿Qué madres registradas tienen por lo menos dos crías?
SELECT m.id_animal, m.nombre, count(h.id_animal) AS total_crias
FROM animal AS m
JOIN animal AS h ON h.id_madre = m.id_animal
GROUP BY m.id_animal, m.nombre
HAVING count(h.id_animal) >= 2
ORDER BY m.id_animal;
