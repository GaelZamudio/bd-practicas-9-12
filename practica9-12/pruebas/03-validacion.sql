-- Responsable: José
-- Ejercicio: 4.2
-- Requisitos: Caso válido y rechazo esperado; RAISE EXCEPTION si no se rechaza
DO $$
DECLARE v_animal integer; v_fecha_rescate date; v_num integer;
BEGIN
    SELECT a.id_animal,r.fecha_hora::date INTO v_animal,v_fecha_rescate
    FROM public.animal a JOIN public.rescate r USING(id_rescate)
    ORDER BY a.id_animal LIMIT 1;
    IF v_animal IS NULL THEN RAISE EXCEPTION 'Falta animal de prueba'; END IF;
    SELECT coalesce(max(num_atencion),0)+1 INTO v_num FROM public.atencion_medica WHERE id_animal=v_animal;
    INSERT INTO public.atencion_medica(id_animal,num_atencion,fecha,tipo)
    VALUES(v_animal,v_num,GREATEST(v_fecha_rescate,CURRENT_DATE),'consulta');
    BEGIN
        INSERT INTO public.atencion_medica(id_animal,num_atencion,fecha,tipo)
        VALUES(v_animal,v_num+1,v_fecha_rescate-1,'consulta');
        RAISE EXCEPTION 'Se aceptó una atención anterior al rescate';
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM = 'Se aceptó una atención anterior al rescate' THEN RAISE; END IF;
        IF SQLERRM NOT LIKE 'La atención (%) no puede ser anterior al rescate (%) del animal %' THEN RAISE; END IF;
    END;
    IF EXISTS(SELECT 1 FROM public.atencion_medica WHERE id_animal=v_animal AND num_atencion=v_num+1) THEN
        RAISE EXCEPTION 'La atención inválida quedó persistida';
    END IF;
END;
$$;
