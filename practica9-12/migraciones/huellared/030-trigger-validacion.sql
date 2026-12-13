-- Responsable: José
-- Ejercicio: 4.2
-- Requisitos: BEFORE; regla no expresable con CHECK/UNIQUE/FK; mensaje claro
-- Una atención no puede anteceder al rescate del animal; involucra dos tablas.
CREATE OR REPLACE FUNCTION public.validar_fecha_atencion_posterior_rescate()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = pg_catalog, public
AS $$
DECLARE fecha_rescate date;
BEGIN
    SELECT r.fecha_hora::date INTO fecha_rescate
    FROM public.animal a JOIN public.rescate r ON r.id_rescate = a.id_rescate
    WHERE a.id_animal = NEW.id_animal;
    IF fecha_rescate IS NULL THEN
        RAISE EXCEPTION 'No existe fecha de rescate para el animal %', NEW.id_animal;
    END IF;
    IF NEW.fecha < fecha_rescate THEN
        RAISE EXCEPTION 'La atención (%) no puede ser anterior al rescate (%) del animal %',
            NEW.fecha, fecha_rescate, NEW.id_animal;
    END IF;
    RETURN NEW;
END;
$$;
ALTER FUNCTION public.validar_fecha_atencion_posterior_rescate() OWNER TO hr_admin;
CREATE TRIGGER trg_validar_fecha_atencion
BEFORE INSERT OR UPDATE OF id_animal, fecha ON public.atencion_medica
FOR EACH ROW EXECUTE FUNCTION public.validar_fecha_atencion_posterior_rescate();
