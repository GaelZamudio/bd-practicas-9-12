-- Responsable: José
-- Ejercicio: 4.2
-- Requisitos: Acción y no acción; comprobar usuario, valores y fecha
DO $$
DECLARE v_id integer; v_antes text; v_nuevo text; v_count bigint; v_user text;
BEGIN
    SELECT id_animal,estado_actual INTO v_id,v_antes FROM public.animal ORDER BY id_animal LIMIT 1;
    v_nuevo := CASE WHEN v_antes='adoptado' THEN 'rescatado' ELSE 'adoptado' END;
    SELECT count(*) INTO v_count FROM public.auditoria_estado_animal;
    UPDATE public.animal SET estado_actual=v_nuevo WHERE id_animal=v_id;
    IF NOT EXISTS (SELECT 1 FROM public.auditoria_estado_animal
                   WHERE id_animal=v_id AND estado_anterior=v_antes AND estado_nuevo=v_nuevo
                     AND usuario=session_user AND ocurrido_en IS NOT NULL) THEN
        RAISE EXCEPTION 'No se registró correctamente el cambio de estado';
    END IF;
    SELECT count(*) INTO v_count FROM public.auditoria_estado_animal;
    UPDATE public.animal SET estado_actual=estado_actual WHERE id_animal=v_id;
    IF (SELECT count(*) FROM public.auditoria_estado_animal) <> v_count THEN
        RAISE EXCEPTION 'Un UPDATE sin cambio de estado generó auditoría';
    END IF;
    IF v_count=0 THEN RAISE EXCEPTION 'No se insertó fila de auditoría'; END IF;
END;
$$;
