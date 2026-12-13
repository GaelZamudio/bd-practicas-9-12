-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: Tabla derivada; justificar por qué un SELECT simple no basta
-- Pregunta: ¿Cuántas atenciones médicas recibe en promedio cada animal atendido, por especie?
SELECT a.especie, COUNT(*) AS animales_atendidos,
       ROUND(AVG(t.atenciones), 2) AS atenciones_por_animal, MAX(t.atenciones) AS maximo
FROM (SELECT id_animal, COUNT(*) AS atenciones
      FROM atencion_medica GROUP BY id_animal) AS t
JOIN animal a ON a.id_animal = t.id_animal
GROUP BY a.especie
ORDER BY a.especie;
