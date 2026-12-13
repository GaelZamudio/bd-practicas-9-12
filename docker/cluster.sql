CREATE TABLE public.p912_cluster (identidad text PRIMARY KEY CHECK (identidad='bd-practicas-9-12'));
INSERT INTO public.p912_cluster VALUES ('bd-practicas-9-12');
REVOKE ALL ON public.p912_cluster FROM PUBLIC;
