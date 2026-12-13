-- Responsable: José
-- Ejercicio: 2.2
-- Requisitos: Omitir columnas sensibles; retirar SELECT de la tabla al rol hr_consulta antes de probar; conceder SELECT solo en vista
-- Evita exponer teléfono/correo y retira la lectura directa de la relación base.
CREATE OR REPLACE VIEW public.v_persona_directorio AS
SELECT id_persona, nombres, ap_paterno, ap_materno, fecha_registro
FROM public.persona;
ALTER VIEW public.v_persona_directorio OWNER TO hr_admin;
REVOKE SELECT ON public.persona FROM hr_consulta;
REVOKE ALL ON public.v_persona_directorio FROM PUBLIC;
GRANT SELECT ON public.v_persona_directorio TO hr_consulta;
