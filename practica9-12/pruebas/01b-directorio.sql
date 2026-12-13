-- 2.2 Acceso al directorio con la cuenta de consulta.
DO $$
BEGIN
    IF session_user <> 'huellared_consulta' THEN RAISE EXCEPTION 'Se requiere huellared_consulta'; END IF;
    PERFORM count(*) FROM public.v_persona_directorio;
    BEGIN
        PERFORM 1 FROM public.persona LIMIT 1;
        RAISE EXCEPTION 'hr_consulta todavía puede leer persona directamente';
    EXCEPTION WHEN insufficient_privilege THEN NULL;
    END;
END;
$$;
