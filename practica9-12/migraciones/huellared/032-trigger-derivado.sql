-- Responsable: José
-- Ejercicio: 4.2
-- Requisitos: Dato derivado: justificar almacenamiento y mantenimiento
-- fecha_proxima_dosis se deriva de la fecha de atención y el intervalo del catálogo.
CREATE OR REPLACE FUNCTION public.calcular_fecha_proxima_dosis()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = pg_catalog, public
AS $$
DECLARE fecha_base date; dias integer;
BEGIN
    SELECT a.fecha, v.intervalo_refuerzo_dias INTO fecha_base, dias
    FROM public.atencion_medica a
    JOIN public.vacuna v ON v.id_vacuna = NEW.id_vacuna
    WHERE a.id_animal = NEW.id_animal AND a.num_atencion = NEW.num_atencion;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'La atención o vacuna no existe para animal %, atención %',
            NEW.id_animal, NEW.num_atencion;
    END IF;
    NEW.fecha_proxima_dosis := CASE WHEN dias IS NULL THEN NULL ELSE fecha_base + dias END;
    RETURN NEW;
END;
$$;
ALTER FUNCTION public.calcular_fecha_proxima_dosis() OWNER TO hr_admin;
CREATE TRIGGER trg_calcular_proxima_dosis
BEFORE INSERT OR UPDATE OF id_animal, num_atencion, id_vacuna, fecha_proxima_dosis
ON public.vacunacion FOR EACH ROW
EXECUTE FUNCTION public.calcular_fecha_proxima_dosis();

CREATE OR REPLACE FUNCTION public.recalcular_proximas_dosis()
RETURNS trigger LANGUAGE plpgsql SET search_path = pg_catalog, public AS $$
BEGIN
    UPDATE public.vacunacion SET fecha_proxima_dosis = fecha_proxima_dosis
    WHERE (id_animal, num_atencion) IN (
        SELECT id_animal, num_atencion FROM public.atencion_medica
        WHERE id_animal = NEW.id_animal AND num_atencion = NEW.num_atencion
    );
    RETURN NEW;
END;
$$;
ALTER FUNCTION public.recalcular_proximas_dosis() OWNER TO hr_admin;
CREATE TRIGGER trg_recalcular_dosis_por_fecha
AFTER UPDATE OF fecha ON public.atencion_medica
FOR EACH ROW WHEN (NEW.fecha IS DISTINCT FROM OLD.fecha)
EXECUTE FUNCTION public.recalcular_proximas_dosis();

CREATE OR REPLACE FUNCTION public.recalcular_dosis_por_catalogo()
RETURNS trigger LANGUAGE plpgsql SET search_path = pg_catalog, public AS $$
BEGIN
    UPDATE public.vacunacion SET fecha_proxima_dosis = fecha_proxima_dosis
    WHERE id_vacuna = NEW.id_vacuna;
    RETURN NEW;
END;
$$;
ALTER FUNCTION public.recalcular_dosis_por_catalogo() OWNER TO hr_admin;
CREATE TRIGGER trg_recalcular_dosis_por_catalogo
AFTER UPDATE OF intervalo_refuerzo_dias ON public.vacuna
FOR EACH ROW WHEN (NEW.intervalo_refuerzo_dias IS DISTINCT FROM OLD.intervalo_refuerzo_dias)
EXECUTE FUNCTION public.recalcular_dosis_por_catalogo();

-- Aplicar la misma regla a las vacunaciones cargadas antes de instalar el trigger.
UPDATE public.vacunacion SET fecha_proxima_dosis = fecha_proxima_dosis;
