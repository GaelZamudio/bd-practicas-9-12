-- Responsable: Alejandro
-- Ejercicio: 3.1
-- Requisitos: WHERE con subconsulta de una sola fila
-- Pregunta: ¿Qué vacunas requieren refuerzo antes que la vacuna de rabia para perro?
SELECT id_vacuna, nombre, especie_destino, intervalo_refuerzo_dias
FROM vacuna
WHERE intervalo_refuerzo_dias < (
    SELECT intervalo_refuerzo_dias FROM vacuna
    WHERE nombre = 'Rabia' AND especie_destino = 'perro')
ORDER BY intervalo_refuerzo_dias, id_vacuna;
