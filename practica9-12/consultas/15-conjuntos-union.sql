-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: UNION y duplicados
-- Pregunta: ¿Qué personas colaboran con la red rescatando animales o prestando un hogar temporal?
SELECT id_persona FROM rescatista
UNION
SELECT id_persona FROM hogar_temporal
ORDER BY id_persona;
