-- Responsable: José | Ejercicio 2.2
-- Resumen de rescates con su zona y número de animales registrados.
CREATE OR REPLACE VIEW public.v_reporte_rescates AS
SELECT r.id_rescate, r.fecha_hora, z.entidad, z.municipio, z.colonia,
       count(a.id_animal)::integer AS animales
FROM public.rescate AS r
JOIN public.zona AS z ON z.id_zona = r.id_zona
LEFT JOIN public.animal AS a ON a.id_rescate = r.id_rescate
GROUP BY r.id_rescate, r.fecha_hora, z.entidad, z.municipio, z.colonia;
ALTER VIEW public.v_reporte_rescates OWNER TO hr_admin;
GRANT SELECT ON public.v_reporte_rescates TO hr_consulta;
