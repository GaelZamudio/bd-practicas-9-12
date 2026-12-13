-- Gael, 3.3. Solo se ejecuta mediante medir.py; esquema aislado.
CREATE SCHEMA IF NOT EXISTS rendimiento;
CREATE TABLE rendimiento.rescate (
 id_rescate INT PRIMARY KEY,
 id_zona INT NOT NULL,
 fecha_hora TIMESTAMP NOT NULL,
 tipo_ingreso TEXT NOT NULL,
 descripcion_lugar TEXT NOT NULL
);
INSERT INTO rendimiento.rescate
SELECT g, 1+(g%1000), TIMESTAMP '2024-01-01' + (g%730)*INTERVAL '1 day',
 CASE g%3 WHEN 0 THEN 'rescate_en_calle' WHEN 1 THEN 'reporte_ciudadano' ELSE 'entrega_voluntaria' END,
 'Rescate sintético de rendimiento '||g
FROM generate_series(1,100000) g;
