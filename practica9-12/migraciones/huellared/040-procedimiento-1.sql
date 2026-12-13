-- Responsable: José
-- Ejercicio: 4.3
-- Requisitos: CREATE PROCEDURE con parámetros, dos tablas, validación, atomicidad
CREATE OR REPLACE PROCEDURE public.registrar_adopcion(
    p_id_animal integer, p_id_adoptante integer, p_fecha date DEFAULT CURRENT_DATE
)
LANGUAGE plpgsql
SET search_path = pg_catalog, public
AS $$
DECLARE v_estado text;
BEGIN
    IF p_fecha IS NULL OR p_fecha > CURRENT_DATE THEN
        RAISE EXCEPTION 'La fecha de adopción debe existir y no puede ser futura';
    END IF;
    SELECT estado_actual INTO v_estado FROM public.animal
    WHERE id_animal = p_id_animal FOR UPDATE;
    IF NOT FOUND THEN RAISE EXCEPTION 'Animal % inexistente', p_id_animal; END IF;
    IF v_estado <> 'disponible_adopcion' THEN
        RAISE EXCEPTION 'El animal % no está disponible para adopción', p_id_animal;
    END IF;
    IF EXISTS (SELECT 1 FROM public.adopcion WHERE id_animal = p_id_animal AND fecha_devolucion IS NULL) THEN
        RAISE EXCEPTION 'El animal % ya tiene una adopción vigente', p_id_animal;
    END IF;
    -- La FK valida al adoptante. Se actualiza primero para que una FK inválida
    -- demuestre que el UPDATE previo se revierte junto con la llamada.
    UPDATE public.animal SET estado_actual = 'adoptado' WHERE id_animal = p_id_animal;
    INSERT INTO public.adopcion (id_animal, id_persona, fecha_adopcion)
    VALUES (p_id_animal, p_id_adoptante, p_fecha);
    UPDATE public.solicitud_adopcion SET estado = 'aprobada'
    WHERE id_animal = p_id_animal AND id_persona = p_id_adoptante AND estado = 'pendiente';
END;
$$;
ALTER PROCEDURE public.registrar_adopcion(integer, integer, date) OWNER TO hr_admin;
