-- Responsable: José
-- Ejercicio: 2.4
-- Requisitos: Objetos auxiliares para edición por lotes; no ejecutar aquí el lote
-- Archivo de solicitudes terminales retiradas en una operación por lote.
CREATE TABLE public.solicitud_adopcion_historico (
    id_animal integer NOT NULL,
    id_persona integer NOT NULL,
    fecha_solicitud date NOT NULL,
    estado varchar(20) NOT NULL,
    observaciones varchar(200),
    archivada_en timestamptz NOT NULL DEFAULT clock_timestamp(),
    PRIMARY KEY (id_animal, id_persona, fecha_solicitud)
);
ALTER TABLE public.solicitud_adopcion_historico OWNER TO hr_admin;
REVOKE ALL ON public.solicitud_adopcion_historico FROM PUBLIC, hr_app, hr_consulta;
