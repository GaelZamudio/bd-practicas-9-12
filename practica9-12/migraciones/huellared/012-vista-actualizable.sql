-- Responsable: José
-- Ejercicio: 2.2
-- Requisitos: CREATE VIEW; comprobar UPDATE y explicar actualizabilidad
-- Vista simple de una tabla: PostgreSQL la actualiza automáticamente.
CREATE OR REPLACE VIEW public.v_animales_seguimiento AS
SELECT id_animal, nombre, estado_actual
FROM public.animal
WHERE estado_actual <> 'fallecido'
WITH LOCAL CHECK OPTION;
ALTER VIEW public.v_animales_seguimiento OWNER TO hr_admin;
GRANT SELECT, UPDATE ON public.v_animales_seguimiento TO hr_admin;
