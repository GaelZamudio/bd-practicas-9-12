-- Responsable: alejandro
-- Ejercicio: Individual
-- Requisitos: Consulta propia distinta de colectivas; álgebra o cálculo y resultado documentados
-- Pregunta: ¿Cuántos días tarda en promedio un animal desde su rescate hasta su primera adopción, por especie?
SELECT a.especie, COUNT(*) AS adopciones,
       ROUND(AVG(d.fecha_adopcion - r.fecha_hora::date), 1) AS dias_promedio,
       MIN(d.fecha_adopcion - r.fecha_hora::date) AS dias_minimo,
       MAX(d.fecha_adopcion - r.fecha_hora::date) AS dias_maximo
FROM adopcion d
JOIN animal a ON a.id_animal = d.id_animal
JOIN rescate r ON r.id_rescate = a.id_rescate
WHERE d.fecha_adopcion = (
    SELECT MIN(x.fecha_adopcion) FROM adopcion x WHERE x.id_animal = d.id_animal)
GROUP BY a.especie
ORDER BY a.especie;
