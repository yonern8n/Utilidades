CREATE TABLE public.empresa (
	id serial4 NOT NULL,
	nombre varchar(150) NOT NULL,
	codigo varchar(50) NOT NULL,
	grupo_id int4 NULL,
	CONSTRAINT empresa_codigo_key UNIQUE (codigo),
	CONSTRAINT empresa_codigo_not_null NOT NULL codigo,
	CONSTRAINT empresa_id_not_null NOT NULL id,
	CONSTRAINT empresa_nombre_not_null NOT NULL nombre,
	CONSTRAINT empresa_pkey PRIMARY KEY (id)
);


-- public.empresa foreign keys

ALTER TABLE public.empresa ADD CONSTRAINT empresa_grupo_id_fkey FOREIGN KEY (grupo_id) REFERENCES public.grupo(id) ON DELETE RESTRICT;


-- public.grupo definition

-- Drop table

-- DROP TABLE public.grupo;

CREATE TABLE public.grupo (
	id int8 NOT NULL,
	nombre varchar NULL,
	codigo int8 NULL,
	CONSTRAINT grupo_id_not_null NOT NULL id,
	CONSTRAINT grupo_pk PRIMARY KEY (id)
);


-- public.utilidades definition

-- Drop table

-- DROP TABLE public.utilidades;

CREATE TABLE public.utilidades (
	id int4 DEFAULT nextval('presupuesto_anual_id_seq'::regclass) NOT NULL,
	grupo_id int4 NOT NULL,
	empresa_id int4 NOT NULL,
	anio int4 NOT NULL,
	enero numeric(15, 2) DEFAULT 0 NULL,
	febrero numeric(15, 2) DEFAULT 0 NULL,
	marzo numeric(15, 2) DEFAULT 0 NULL,
	abril numeric(15, 2) DEFAULT 0 NULL,
	mayo numeric(15, 2) DEFAULT 0 NULL,
	junio numeric(15, 2) DEFAULT 0 NULL,
	julio numeric(15, 2) DEFAULT 0 NULL,
	agosto numeric(15, 2) DEFAULT 0 NULL,
	septiembre numeric(15, 2) DEFAULT 0 NULL,
	octubre numeric(15, 2) DEFAULT 0 NULL,
	noviembre numeric(15, 2) DEFAULT 0 NULL,
	diciembre numeric(15, 2) DEFAULT 0 NULL,
	CONSTRAINT presupuesto_anual_anio_not_null NOT NULL anio,
	CONSTRAINT presupuesto_anual_empresa_id_not_null NOT NULL empresa_id,
	CONSTRAINT presupuesto_anual_grupo_id_not_null NOT NULL grupo_id,
	CONSTRAINT presupuesto_anual_id_not_null NOT NULL id,
	CONSTRAINT presupuesto_anual_pkey PRIMARY KEY (id),
	CONSTRAINT uq_grupo_empresa_anio UNIQUE (grupo_id, empresa_id, anio)
);


-- public.utilidades foreign keys

ALTER TABLE public.utilidades ADD CONSTRAINT presupuesto_anual_empresa_id_fkey FOREIGN KEY (empresa_id) REFERENCES public.empresa(id);

