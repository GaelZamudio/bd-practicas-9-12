-- Responsable: José
-- Ejercicio: 4.2
-- Requisitos: AFTER; tabla auxiliar, quién, qué y cuándo
CREATE TABLE public.auditoria_estado_animal (
    id_auditoria bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_animal integer NOT NULL,
    estado_anterior varchar(30) NOT NULL,
    estado_nuevo varchar(30) NOT NULL,
    usuario text NOT NULL,
    ocurrido_en timestamptz NOT NULL DEFAULT clock_timestamp()
);
ALTER TABLE public.auditoria_estado_animal OWNER TO hr_admin;
REVOKE ALL ON public.auditoria_estado_animal FROM PUBLIC, hr_app, hr_consulta;

CREATE OR REPLACE FUNCTION public.auditar_estado_animal()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = pg_catalog, public
AS $$
BEGIN
    IF NEW.estado_actual IS DISTINCT FROM OLD.estado_actual THEN
        INSERT INTO public.auditoria_estado_animal
            (id_animal, estado_anterior, estado_nuevo, usuario)
        VALUES (NEW.id_animal, OLD.estado_actual, NEW.estado_actual, session_user);
    END IF;
    RETURN NEW;
END;
$$;
ALTER FUNCTION public.auditar_estado_animal() OWNER TO hr_admin;
CREATE TRIGGER trg_auditar_estado_animal
AFTER UPDATE OF estado_actual ON public.animal
FOR EACH ROW EXECUTE FUNCTION public.auditar_estado_animal();
