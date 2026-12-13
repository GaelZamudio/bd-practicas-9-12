-- Responsable: Gael Zamudio. Trabajo individual.
-- Pregunta: ¿Qué hogares aceptan perros pero no gatos?
SELECT id_hogar FROM hogar_especie WHERE especie='perro'
EXCEPT
SELECT id_hogar FROM hogar_especie WHERE especie='gato'
ORDER BY id_hogar;
