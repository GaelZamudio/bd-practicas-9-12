-- Responsable: José
-- Ejercicio: 4.4
-- Requisitos: Revocar escritura directa al rol hr_app; EXECUTE, SECURITY DEFINER, propietario hr_admin y search_path seguro; revocar EXECUTE de PUBLIC
-- La aplicación conserva lectura; todas las escrituras pasan por procedimientos.
DO $$ DECLARE t text; BEGIN
    FOR t IN SELECT tablename FROM pg_tables WHERE schemaname = 'public' LOOP
        EXECUTE format('REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER ON TABLE public.%I FROM hr_app', t);
    END LOOP;
END $$;
ALTER PROCEDURE public.registrar_adopcion(integer, integer, date) SECURITY DEFINER;
ALTER PROCEDURE public.registrar_adopcion(integer, integer, date) SET search_path = pg_catalog, public;
ALTER PROCEDURE public.cerrar_estancia(integer, date, character varying) SECURITY DEFINER;
ALTER PROCEDURE public.cerrar_estancia(integer, date, character varying) SET search_path = pg_catalog, public;
REVOKE ALL ON PROCEDURE public.registrar_adopcion(integer, integer, date) FROM PUBLIC, hr_app;
REVOKE ALL ON PROCEDURE public.cerrar_estancia(integer, date, character varying) FROM PUBLIC, hr_app;
GRANT EXECUTE ON PROCEDURE public.registrar_adopcion(integer, integer, date) TO hr_app;
GRANT EXECUTE ON PROCEDURE public.cerrar_estancia(integer, date, character varying) TO hr_app;
