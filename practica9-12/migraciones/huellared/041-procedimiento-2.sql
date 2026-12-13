-- Responsable: José
-- Ejercicio: 4.3
-- Requisitos: Segunda operación real del dominio
CREATE OR REPLACE PROCEDURE public.cerrar_estancia(
    p_id_animal integer, p_fecha_fin date, p_motivo varchar
)
LANGUAGE plpgsql
SET search_path = pg_catalog, public
AS $$
DECLARE v_inicio date; v_estado text;
BEGIN
    IF p_fecha_fin IS NULL OR p_fecha_fin > CURRENT_DATE THEN
        RAISE EXCEPTION 'La fecha de salida debe existir y no puede ser futura';
    END IF;
    SELECT fecha_inicio INTO v_inicio FROM public.estancia
    WHERE id_animal = p_id_animal AND fecha_fin IS NULL FOR UPDATE;
    IF NOT FOUND THEN RAISE EXCEPTION 'El animal % no tiene estancia abierta', p_id_animal; END IF;
    IF p_fecha_fin < v_inicio THEN
        RAISE EXCEPTION 'La fecha de salida no puede anteceder al inicio de estancia';
    END IF;
    IF p_motivo IS NULL OR btrim(p_motivo) = '' THEN
        RAISE EXCEPTION 'Debe indicarse el motivo de salida';
    END IF;
    SELECT estado_actual INTO v_estado FROM public.animal WHERE id_animal=p_id_animal FOR UPDATE;
    IF v_estado <> 'en_hogar_temporal' THEN
        RAISE EXCEPTION 'El animal % no está marcado en hogar temporal',p_id_animal;
    END IF;
    UPDATE public.estancia SET fecha_fin = p_fecha_fin, motivo_salida = p_motivo
    WHERE id_animal = p_id_animal AND fecha_fin IS NULL;
    UPDATE public.animal SET estado_actual = 'disponible_adopcion'
    WHERE id_animal = p_id_animal AND estado_actual = 'en_hogar_temporal';
END;
$$;
ALTER PROCEDURE public.cerrar_estancia(integer, date, character varying) OWNER TO hr_admin;
