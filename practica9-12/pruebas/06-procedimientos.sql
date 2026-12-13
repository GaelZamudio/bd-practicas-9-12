-- Responsable: José
-- Ejercicio: 4.3
-- Requisitos: Llamadas exitosas y rechazadas de ambos procedimientos; verificar atomicidad
DO $$
DECLARE v_animal integer; v_otro integer; v_persona integer; v_estado text; v_adopciones bigint; v_estancia integer;
BEGIN
    SELECT a.id_animal INTO v_animal FROM public.animal a
    WHERE a.estado_actual='disponible_adopcion'
      AND NOT EXISTS(SELECT 1 FROM public.adopcion d WHERE d.id_animal=a.id_animal AND d.fecha_devolucion IS NULL)
    ORDER BY a.id_animal LIMIT 1;
    SELECT id_persona INTO v_persona FROM public.adoptante ORDER BY id_persona LIMIT 1;
    IF v_animal IS NULL OR v_persona IS NULL THEN RAISE EXCEPTION 'Faltan fixtures para adoptar'; END IF;
    RAISE NOTICE 'adopción antes: %', (SELECT count(*) FROM public.adopcion WHERE id_animal=v_animal AND fecha_devolucion IS NULL);
    CALL public.registrar_adopcion(v_animal,v_persona,CURRENT_DATE);
    RAISE NOTICE 'adopción después: %', (SELECT count(*) FROM public.adopcion WHERE id_animal=v_animal AND fecha_devolucion IS NULL);
    SELECT estado_actual INTO v_estado FROM public.animal WHERE id_animal=v_animal;
    SELECT count(*) INTO v_adopciones FROM public.adopcion WHERE id_animal=v_animal AND fecha_devolucion IS NULL;
    IF v_estado<>'adoptado' OR v_adopciones<>1 THEN RAISE EXCEPTION 'Adopción no completó sus dos cambios'; END IF;
    BEGIN
        CALL public.registrar_adopcion(v_animal,v_persona,CURRENT_DATE);
        RAISE EXCEPTION 'Se aceptó una segunda adopción vigente';
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM='Se aceptó una segunda adopción vigente' THEN RAISE; END IF;
        IF SQLERRM NOT LIKE 'El animal % no está disponible para adopción' THEN RAISE; END IF;
    END;
    RAISE NOTICE 'adopción tras rechazo: %', (SELECT count(*) FROM public.adopcion WHERE id_animal=v_animal AND fecha_devolucion IS NULL);
    IF (SELECT count(*) FROM public.adopcion WHERE id_animal=v_animal AND fecha_devolucion IS NULL)<>1 THEN
        RAISE EXCEPTION 'El rechazo dejó una adopción parcial';
    END IF;

    SELECT a.id_animal INTO v_otro FROM public.animal a
    WHERE a.estado_actual='disponible_adopcion' AND a.id_animal<>v_animal
      AND NOT EXISTS(SELECT 1 FROM public.adopcion d WHERE d.id_animal=a.id_animal AND d.fecha_devolucion IS NULL)
    ORDER BY a.id_animal LIMIT 1;
    IF v_otro IS NULL THEN RAISE EXCEPTION 'Falta segundo animal para comprobar rollback'; END IF;
    BEGIN
        CALL public.registrar_adopcion(v_otro,-999999,CURRENT_DATE);
        RAISE EXCEPTION 'Se aceptó un adoptante inexistente';
    EXCEPTION WHEN foreign_key_violation THEN NULL;
    END;
    IF (SELECT estado_actual FROM public.animal WHERE id_animal=v_otro)<>'disponible_adopcion'
       OR EXISTS(SELECT 1 FROM public.adopcion WHERE id_animal=v_otro AND fecha_devolucion IS NULL) THEN
        RAISE EXCEPTION 'La FK fallida no revirtió el cambio parcial del procedimiento';
    END IF;

    SELECT id_animal INTO v_estancia FROM public.estancia JOIN public.animal USING(id_animal) WHERE fecha_fin IS NULL AND estado_actual='en_hogar_temporal' AND fecha_inicio<=CURRENT_DATE ORDER BY id_animal LIMIT 1;
    IF v_estancia IS NULL THEN RAISE EXCEPTION 'No hay estancia abierta para probar'; END IF;
    RAISE NOTICE 'cierre antes: %', (SELECT count(*) FROM public.estancia WHERE id_animal=v_estancia AND fecha_fin IS NULL);
    CALL public.cerrar_estancia(v_estancia,CURRENT_DATE,'fin de estancia de prueba');
    RAISE NOTICE 'cierre después: %', (SELECT count(*) FROM public.estancia WHERE id_animal=v_estancia AND fecha_fin IS NULL);
    IF NOT EXISTS(SELECT 1 FROM public.estancia WHERE id_animal=v_estancia AND fecha_fin=CURRENT_DATE
                  AND motivo_salida='fin de estancia de prueba') THEN RAISE EXCEPTION 'No se cerró la estancia'; END IF;
    BEGIN
        CALL public.cerrar_estancia(v_estancia,CURRENT_DATE,'segunda llamada');
        RAISE EXCEPTION 'Se aceptó cerrar una estancia ya cerrada';
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM='Se aceptó cerrar una estancia ya cerrada' THEN RAISE; END IF;
        IF SQLERRM NOT LIKE 'El animal % no tiene estancia abierta' THEN RAISE; END IF;
    END;
    RAISE NOTICE 'cierre tras rechazo: %', (SELECT count(*) FROM public.estancia WHERE id_animal=v_estancia AND fecha_fin IS NULL);
    IF (SELECT count(*) FROM public.estancia WHERE id_animal=v_estancia AND fecha_fin=CURRENT_DATE AND motivo_salida='fin de estancia de prueba')<>1 THEN
        RAISE EXCEPTION 'El rechazo duplicó o alteró el cierre';
    END IF;
END;
$$;
