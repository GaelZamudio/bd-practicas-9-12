-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: Función de ventana de clasificación y empates
-- Pregunta: ¿Cuáles son las tres clínicas con más atenciones dentro de cada tipo de clínica, conservando empates?
SELECT tipo, nombre, atenciones, lugar
FROM (
    SELECT c.tipo, c.nombre, COUNT(am.id_animal) AS atenciones,
           DENSE_RANK() OVER (PARTITION BY c.tipo ORDER BY COUNT(am.id_animal) DESC) AS lugar
    FROM clinica c
    LEFT JOIN atencion_medica am ON am.id_clinica = c.id_clinica
    GROUP BY c.id_clinica, c.tipo, c.nombre
) AS t
WHERE lugar <= 3
ORDER BY tipo, lugar, nombre;
