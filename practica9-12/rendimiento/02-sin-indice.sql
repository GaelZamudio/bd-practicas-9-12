-- Pregunta: ¿Cuántos rescates experimentales hay de cada tipo de ingreso?
SELECT tipo_ingreso,count(*) FROM rendimiento.rescate GROUP BY tipo_ingreso;
