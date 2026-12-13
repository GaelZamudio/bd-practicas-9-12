-- Responsable: José
-- Ejercicio: 2.4
-- Requisitos: INSERT SELECT, UPDATE, DELETE con subconsulta; conteos y conjuntos antes/después; no pérdida ni duplicación
CREATE TEMP TABLE lote_original ON COMMIT DROP AS
SELECT id_animal,id_persona,fecha_solicitud,estado,observaciones
FROM public.solicitud_adopcion
WHERE estado IN ('rechazada','cancelada')
  AND fecha_solicitud < CURRENT_DATE - 30;
DO $$
DECLARE n bigint;
BEGIN
    SELECT count(*) INTO n FROM lote_original;
    IF n=0 THEN RAISE EXCEPTION 'No hay solicitudes terminales antiguas para demostrar el lote'; END IF;
END;
$$;

-- 1) Copia en bloque con INSERT ... SELECT; la PK evita duplicados históricos.
INSERT INTO public.solicitud_adopcion_historico
    (id_animal,id_persona,fecha_solicitud,estado,observaciones)
SELECT id_animal,id_persona,fecha_solicitud,estado,observaciones FROM lote_original;

-- 2) UPDATE condicionado por subconsulta sobre el conjunto seleccionado.
UPDATE public.solicitud_adopcion AS s
SET observaciones = concat_ws(' | ',NULLIF(s.observaciones,''),'archivada por lote')
WHERE (s.id_animal,s.id_persona,s.fecha_solicitud) IN (
    SELECT o.id_animal,o.id_persona,o.fecha_solicitud FROM lote_original AS o
);

-- 3) DELETE con subconsulta; la copia se conserva en la tabla histórica.
DELETE FROM public.solicitud_adopcion AS s
WHERE (s.id_animal,s.id_persona,s.fecha_solicitud) IN (
    SELECT h.id_animal,h.id_persona,h.fecha_solicitud
    FROM public.solicitud_adopcion_historico AS h
    JOIN lote_original AS o USING (id_animal,id_persona,fecha_solicitud)
);

DO $$
DECLARE n_origen bigint; n_hist bigint; n_restantes bigint; n_mismatch bigint;
BEGIN
    SELECT count(*) INTO n_origen FROM lote_original;
    SELECT count(*) INTO n_hist FROM public.solicitud_adopcion_historico h
    JOIN lote_original o USING (id_animal,id_persona,fecha_solicitud);
    SELECT count(*) INTO n_restantes FROM public.solicitud_adopcion s
    JOIN lote_original o USING (id_animal,id_persona,fecha_solicitud);
    SELECT count(*) INTO n_mismatch FROM (
        (SELECT id_animal,id_persona,fecha_solicitud,estado,observaciones FROM lote_original
         EXCEPT ALL
         SELECT id_animal,id_persona,fecha_solicitud,estado,observaciones
         FROM public.solicitud_adopcion_historico)
        UNION ALL
        (SELECT id_animal,id_persona,fecha_solicitud,estado,observaciones
         FROM public.solicitud_adopcion_historico
         WHERE (id_animal,id_persona,fecha_solicitud) IN
             (SELECT id_animal,id_persona,fecha_solicitud FROM lote_original)
         EXCEPT ALL
         SELECT id_animal,id_persona,fecha_solicitud,estado,observaciones FROM lote_original)
    ) AS diferencias;
    IF n_origen <> n_hist OR n_restantes <> 0 OR n_mismatch <> 0 THEN
        RAISE EXCEPTION 'Lote no conservó datos: original %, histórico %, restantes %, diferencias %',
            n_origen,n_hist,n_restantes,n_mismatch;
    END IF;
    RAISE NOTICE 'Filas archivadas y retiradas: %; sin diferencias ni duplicados',n_origen;
END;
$$;
