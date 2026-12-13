-- Responsable: José
-- Ejercicio: 2.2
-- Requisitos: Comprobar reporte, directorio en 01b; UPDATE y restauración
DO $$
DECLARE v_id integer; v_nombre text; v_antes text; v_reporte bigint; v_esperado bigint;
BEGIN
    SELECT count(*) INTO v_reporte FROM public.v_reporte_rescates;
    SELECT count(*) INTO v_esperado FROM public.rescate;
    IF v_reporte <> v_esperado THEN RAISE EXCEPTION 'Reporte: %, rescates: %',v_reporte,v_esperado; END IF;

    SELECT id_animal, nombre INTO v_id,v_antes FROM public.animal
    WHERE estado_actual <> 'fallecido' ORDER BY id_animal LIMIT 1;
    IF v_id IS NULL THEN RAISE EXCEPTION 'No hay animal de prueba'; END IF;
    UPDATE public.v_animales_seguimiento SET nombre = coalesce(v_antes,'') || ' prueba'
    WHERE id_animal = v_id;
    SELECT nombre INTO v_nombre FROM public.animal WHERE id_animal=v_id;
    IF v_nombre IS DISTINCT FROM coalesce(v_antes,'') || ' prueba' THEN
        RAISE EXCEPTION 'La vista no propagó UPDATE al animal';
    END IF;
    BEGIN
        UPDATE public.v_animales_seguimiento SET estado_actual='fallecido' WHERE id_animal=v_id;
        RAISE EXCEPTION 'WITH CHECK OPTION aceptó una fila fuera de la vista';
    EXCEPTION WHEN with_check_option_violation THEN NULL;
    END;
    UPDATE public.animal SET nombre=v_antes WHERE id_animal=v_id;
END;
$$;
