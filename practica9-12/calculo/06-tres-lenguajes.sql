-- Responsable: Alejandro
-- Ejercicio: 1.3
-- Requisitos: División heredada y doble NOT EXISTS; mismo divisor y muestra
-- Pregunta: ¿Qué hogares temporales aceptan todas las especies de animales registradas?
-- TRC (RelaX): { h.id_hogar | hogar_temporal(h) and not exists a ( animal(a) and not exists x ( hogar_especie(x) and x.id_hogar = h.id_hogar and x.especie = a.especie ) ) }
SELECT h.id_hogar
FROM hogar_temporal h
WHERE NOT EXISTS (
    SELECT 1 FROM animal a
    WHERE NOT EXISTS (
        SELECT 1 FROM hogar_especie x
        WHERE x.id_hogar = h.id_hogar AND x.especie = a.especie))
ORDER BY h.id_hogar;
