-- Responsable: José
-- Ejercicio: 4.4
-- Requisitos: session_user=huellared_app; llamada permitida y escritura directa denegada; capturar insufficient_privilege
DO $$
DECLARE v_animal integer; v_persona integer;
BEGIN
    IF session_user <> 'huellared_app' THEN
        RAISE EXCEPTION 'La prueba debe conectarse como huellared_app; session_user=%',session_user;
    END IF;
    SELECT a.id_animal INTO v_animal FROM public.animal a
    WHERE a.estado_actual='disponible_adopcion'
      AND NOT EXISTS(SELECT 1 FROM public.adopcion d WHERE d.id_animal=a.id_animal AND d.fecha_devolucion IS NULL)
    ORDER BY a.id_animal LIMIT 1;
    SELECT id_persona INTO v_persona FROM public.adoptante ORDER BY id_persona LIMIT 1;
    IF v_animal IS NULL OR v_persona IS NULL THEN RAISE EXCEPTION 'Faltan datos para llamar al procedimiento'; END IF;
    CALL public.registrar_adopcion(v_animal,v_persona,CURRENT_DATE);
    IF NOT EXISTS(SELECT 1 FROM public.adopcion WHERE id_animal=v_animal AND id_persona=v_persona
                  AND fecha_adopcion=CURRENT_DATE AND fecha_devolucion IS NULL) THEN
        RAISE EXCEPTION 'La aplicación no pudo ejecutar el procedimiento autorizado';
    END IF;
    BEGIN
        UPDATE public.animal SET estado_actual='rescatado' WHERE id_animal=v_animal;
        RAISE EXCEPTION 'La aplicación conservó UPDATE directo';
    EXCEPTION WHEN insufficient_privilege THEN NULL;
    END;
    BEGIN
        INSERT INTO public.rescate(id_rescate,descripcion_lugar,fecha_hora,condicion_inicial,tipo_ingreso,id_zona)
        VALUES(-999999,'prueba',CURRENT_TIMESTAMP,'prueba','reporte_ciudadano',
               (SELECT id_zona FROM public.zona ORDER BY id_zona LIMIT 1));
        RAISE EXCEPTION 'La aplicación conservó INSERT directo';
    EXCEPTION WHEN insufficient_privilege THEN NULL;
    END;
END;
$$;
