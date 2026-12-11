-- Responsable: Alejandro
-- Ejercicio: 1.1
-- Requisitos: EXISTS y cuantificación existencial
-- Pregunta: ¿Qué animales han tenido al menos una cirugía?
-- TRC (RelaX): { a.id_animal, a.nombre | animal(a) and exists m ( atencion_medica(m) and m.id_animal = a.id_animal and m.tipo = 'cirugia' ) }
SELECT a.id_animal, a.nombre
FROM animal a
WHERE EXISTS (
    SELECT 1 FROM atencion_medica m
    WHERE m.id_animal = a.id_animal AND m.tipo = 'cirugia')
ORDER BY a.id_animal;
