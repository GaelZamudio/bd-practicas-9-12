-- Responsable: José
-- Ejercicio: 4.2
-- Requisitos: Acción y no acción; comparar valor guardado y cálculo
DO $$
DECLARE v_animal integer; v_vacuna integer; v_dias integer; v_num integer; v_base date; v_guardada date;
BEGIN
    IF EXISTS (SELECT FROM public.vacunacion x JOIN public.atencion_medica am USING(id_animal,num_atencion)
               JOIN public.vacuna v USING(id_vacuna)
               WHERE x.fecha_proxima_dosis IS DISTINCT FROM am.fecha + v.intervalo_refuerzo_dias)
    THEN RAISE EXCEPTION 'Dosis históricas inconsistentes'; END IF;
    SELECT a.id_animal, v.id_vacuna, v.intervalo_refuerzo_dias INTO v_animal,v_vacuna,v_dias
    FROM public.animal a JOIN public.vacuna v ON v.especie_destino=a.especie
    WHERE v.intervalo_refuerzo_dias IS NOT NULL AND EXISTS (SELECT FROM public.rescate r WHERE r.id_rescate=a.id_rescate AND r.fecha_hora::date<CURRENT_DATE)
      AND NOT EXISTS(SELECT 1 FROM public.vacunacion x WHERE x.id_animal=a.id_animal AND x.id_vacuna=v.id_vacuna)
    ORDER BY a.id_animal,v.id_vacuna LIMIT 1;
    IF v_animal IS NULL THEN RAISE EXCEPTION 'No hay combinación animal/vacuna disponible'; END IF;
    SELECT coalesce(max(num_atencion),0)+1 INTO v_num FROM public.atencion_medica WHERE id_animal=v_animal;
    v_base := CURRENT_DATE - 1;
    INSERT INTO public.atencion_medica(id_animal,num_atencion,fecha,tipo)
    VALUES(v_animal,v_num,v_base,'vacunacion');
    INSERT INTO public.vacunacion(id_animal,num_atencion,dosis_num,id_vacuna)
    VALUES(v_animal,v_num,1,v_vacuna);
    SELECT fecha_proxima_dosis INTO v_guardada FROM public.vacunacion
    WHERE id_animal=v_animal AND num_atencion=v_num;
    IF v_guardada IS DISTINCT FROM v_base+v_dias THEN RAISE EXCEPTION 'Cálculo inicial incorrecto'; END IF;
    UPDATE public.atencion_medica SET fecha=v_base+1 WHERE id_animal=v_animal AND num_atencion=v_num;
    IF (SELECT fecha_proxima_dosis FROM public.vacunacion WHERE id_animal=v_animal AND num_atencion=v_num)
       IS DISTINCT FROM v_base+1+v_dias THEN RAISE EXCEPTION 'Fecha sin recalcular'; END IF;
    UPDATE public.atencion_medica SET fecha=v_base WHERE id_animal=v_animal AND num_atencion=v_num;
    UPDATE public.vacuna SET intervalo_refuerzo_dias=v_dias+1 WHERE id_vacuna=v_vacuna;
    IF (SELECT fecha_proxima_dosis FROM public.vacunacion WHERE id_animal=v_animal AND num_atencion=v_num)
       IS DISTINCT FROM v_base+v_dias+1 THEN RAISE EXCEPTION 'No se recalculó al cambiar el catálogo'; END IF;
    UPDATE public.vacuna SET intervalo_refuerzo_dias=v_dias WHERE id_vacuna=v_vacuna;
    IF (SELECT fecha_proxima_dosis FROM public.vacunacion WHERE id_animal=v_animal AND num_atencion=v_num)
       IS DISTINCT FROM v_base+v_dias THEN RAISE EXCEPTION 'No se restauró el valor derivado'; END IF;
END;
$$;
