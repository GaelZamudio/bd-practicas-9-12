-- Responsable: Alejandro
-- Ejercicio: 1.1
-- Requisitos: Variable atada a su relación; expresión segura
-- Pregunta: ¿Qué rescatistas tienen vehículo propio?
-- TRC (RelaX): { p.id_persona, p.nombres, p.ap_paterno | persona(p) and exists r ( rescatista(r) and r.id_persona = p.id_persona and r.vehiculo_propio = true ) }
SELECT p.id_persona, p.nombres, p.ap_paterno
FROM persona p
WHERE EXISTS (
    SELECT 1 FROM rescatista r
    WHERE r.id_persona = p.id_persona AND r.vehiculo_propio = TRUE)
ORDER BY p.id_persona;
