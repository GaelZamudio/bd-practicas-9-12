-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: IN e IS NULL / IS NOT NULL
-- Pregunta: ¿Qué animales en atención o en hogar temporal todavía no tienen nombre registrado?
SELECT id_animal, especie, estado_actual, color
FROM animal
WHERE estado_actual IN ('en_atencion', 'en_hogar_temporal')
  AND nombre IS NULL
ORDER BY estado_actual, id_animal;
