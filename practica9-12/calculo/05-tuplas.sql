-- Responsable: Alejandro
-- Ejercicio: 1.1
-- Requisitos: Variable atada a su relación; expresión segura
-- Pregunta: ¿En qué hogares temporales ha estado cada perro?
-- TRC (RelaX): { a.id_animal, a.nombre, e.id_hogar | animal(a) and estancia(e) and e.id_animal = a.id_animal and a.especie = 'perro' }
SELECT DISTINCT a.id_animal, a.nombre, e.id_hogar
FROM animal a, estancia e
WHERE e.id_animal = a.id_animal AND a.especie = 'perro'
ORDER BY a.id_animal, e.id_hogar;
