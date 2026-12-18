-- =============================================================================
-- ESQUEMA DE BASE DE DATOS Y SCRIPTS DE INSERCIÓN NORMALIZADOS (2025)
-- PostgreSQL / DBeaver Compatible
-- Generado por: Arquitecto de Bases de Datos PostgreSQL
-- =============================================================================

BEGIN;

-- -----------------------------------------------------------------------------
-- 1. DDL: DEFINICIÓN DE TABLAS, RESTRICCIONES E ÍNDICES
-- -----------------------------------------------------------------------------

-- Eliminar tablas si existen (orden inverso a dependencias)
DROP TABLE IF EXISTS public.presupuesto_anual CASCADE;
DROP TABLE IF EXISTS public.empresa CASCADE;
DROP TABLE IF EXISTS public.grupo CASCADE;

-- Tabla 1: grupo
CREATE TABLE public.grupo (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    codigo VARCHAR(50) NULL
);

COMMENT ON TABLE public.grupo IS 'Catálogo de grupos o unidades de negocio consolidadas';
COMMENT ON COLUMN public.grupo.id IS 'Identificador único autoincremental del grupo';
COMMENT ON COLUMN public.grupo.nombre IS 'Nombre descriptivo del grupo corporativo';
COMMENT ON COLUMN public.grupo.codigo IS 'Código alfanumérico identificador del grupo';


-- Tabla 2: empresa (Un grupo tiene muchas empresas)
CREATE TABLE public.empresa (
    id SERIAL PRIMARY KEY,
    grupo_id INTEGER NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    codigo VARCHAR(50) NOT NULL UNIQUE,
    CONSTRAINT fk_empresa_grupo FOREIGN KEY (grupo_id) 
        REFERENCES public.grupo(id) ON DELETE RESTRICT
);

COMMENT ON TABLE public.empresa IS 'Catálogo de empresas filiales pertenecientes a los grupos';
COMMENT ON COLUMN public.empresa.id IS 'Identificador único autoincremental de la empresa';
COMMENT ON COLUMN public.empresa.grupo_id IS 'Clave foránea hacia la tabla grupo';
COMMENT ON COLUMN public.empresa.nombre IS 'Razón social o denominación comercial de la empresa';
COMMENT ON COLUMN public.empresa.codigo IS 'Código único identificador de la empresa';

CREATE INDEX idx_empresa_grupo_id ON public.empresa(grupo_id);


-- Tabla 3: presupuesto_anual (o movimientos_mensuales)
CREATE TABLE public.presupuesto_anual (
    id SERIAL PRIMARY KEY,
    grupo_id INTEGER NOT NULL,
    empresa_id INTEGER NOT NULL,
    anio INTEGER NOT NULL DEFAULT 2025,
    enero NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    febrero NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    marzo NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    abril NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    mayo NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    junio NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    julio NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    agosto NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    septiembre NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    octubre NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    noviembre NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    diciembre NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_presupuesto_grupo FOREIGN KEY (grupo_id) 
        REFERENCES public.grupo(id) ON DELETE RESTRICT,
    CONSTRAINT fk_presupuesto_empresa FOREIGN KEY (empresa_id) 
        REFERENCES public.empresa(id) ON DELETE RESTRICT,
    CONSTRAINT uq_presupuesto_grupo_empresa_anio UNIQUE (grupo_id, empresa_id, anio)
);

COMMENT ON TABLE public.presupuesto_anual IS 'Movimientos mensuales presupuestados/utilidades por empresa y año';
COMMENT ON COLUMN public.presupuesto_anual.anio IS 'Año contable o fiscal al que corresponden los valores';

CREATE INDEX idx_presupuesto_anio ON public.presupuesto_anual(anio);
CREATE INDEX idx_presupuesto_empresa ON public.presupuesto_anual(empresa_id);
CREATE INDEX idx_presupuesto_grupo ON public.presupuesto_anual(grupo_id);

-- -----------------------------------------------------------------------------
-- 2. DML: INSERCIÓN DE DATOS NORMALIZADOS
-- -----------------------------------------------------------------------------

-- Paso A: Poblar tabla public.grupo
INSERT INTO public.grupo (id, nombre, codigo) VALUES
(1, 'APL', 'APL'),
(2, 'COMERCIALIZADORA', 'COMERCIALIZADORA'),
(3, 'BELFICA', 'BELFICA'),
(4, 'REPUESTOS Y LUBRICANTES', 'REPUESTOS_Y_LUBRICANTES'),
(5, 'MUNDO BEL', 'MUNDO_BEL'),
(6, 'CONCESIONARIOS', 'CONCESIONARIOS'),
(7, 'ALQUILER DE FLOTA', 'ALQUILER_DE_FLOTA'),
(8, 'TRANSPORTE', 'TRANSPORTE'),
(9, 'GRUPO CARNICO', 'GRUPO_CARNICO'),
(10, 'AGROINDUSTRIAL', 'AGROINDUSTRIAL'),
(11, 'INMOBILIARIA Y CONSTRUCCION', 'INMOBILIARIA_Y_CONSTRUCCION'),
(12, 'OTROS NEGOCIOS', 'OTROS_NEGOCIOS');

-- Sincronizar secuencia de tabla grupo
SELECT setval('public.grupo_id_seq', (SELECT MAX(id) FROM public.grupo));

-- Paso B: Poblar tabla public.empresa (vinculada a grupo_id)
INSERT INTO public.empresa (id, grupo_id, nombre, codigo) VALUES
(1, 1, 'JAC', 'JAC'),
(2, 2, 'COMERCIALIZADORA', 'COMERCIALIZADORA'),
(3, 3, 'BELFICA', 'BELFICA'),
(4, 4, 'REPUESTOS', 'REPUESTOS'),
(5, 4, 'PROPARTS', 'PROPARTS'),
(6, 5, 'MOTOS', 'MOTOS'),
(7, 5, 'TRACTORES', 'TRACTORES'),
(8, 5, 'MONTACARGAS', 'MONTACARGAS'),
(9, 5, 'MAQUINARIA', 'MAQUINARIA'),
(10, 5, 'ENERGY', 'ENERGY'),
(11, 5, 'BEL PROJEC', 'BEL_PROJEC'),
(12, 5, 'BELBUS', 'BELBUS'),
(13, 5, 'BEL MARINE', 'BEL_MARINE'),
(14, 6, 'CONCESIONARIOS', 'CONCESIONARIOS'),
(15, 7, 'Inversiones Motors Lara', 'INVERSIONES_MOTORS_LARA'),
(16, 8, 'Transporte Don Lino', 'TRANSPORTE_DON_LINO'),
(17, 8, 'Transporte Mega Motors', 'TRANSPORTE_MEGA_MOTORS'),
(18, 9, 'Ganaderia', 'GANADERIA'),
(19, 9, 'Matadero Industrial Paraguana', 'MATADERO_INDUSTRIAL_PARAGUANA'),
(20, 9, 'Coma Carne', 'COMA_CARNE'),
(21, 9, 'Alimentos La Natera', 'ALIMENTOS_LA_NATERA'),
(22, 10, 'Agricultura', 'AGRICULTURA'),
(23, 10, 'Agropecuaria San Marino & Anprocave', 'AGROPECUARIA_SAN_MARINO_ANPROCAVE'),
(24, 10, 'Alimentos Campo lindo', 'ALIMENTOS_CAMPO_LINDO'),
(25, 11, 'INMOBILIARIA', 'INMOBILIARIA'),
(26, 11, 'HORMIGONES', 'HORMIGONES'),
(27, 12, 'PARQUE JARDIN', 'PARQUE_JARDIN'),
(28, 12, 'HOTEL', 'HOTEL');

-- Sincronizar secuencia de tabla empresa
SELECT setval('public.empresa_id_seq', (SELECT MAX(id) FROM public.empresa));

-- Paso C: Poblar tabla public.presupuesto_anual (Año 2025)
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES
(1, 1, 2025, 570.30, 224.50, -208.00, 1202.70, 2040.30, 554.20, 2818.60, 5276.00, 6532.60, 4700.40, 3956.20, 2383.10),
(2, 2, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(3, 3, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(4, 4, 2025, 35.80, 36.00, 35.90, -20.50, 70.40, 62.00, 89.20, 47.70, 78.00, 97.60, 41.60, -24.80),
(4, 5, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(5, 6, 2025, -8.80, 8.90, 10.50, 12.40, 7.10, 8.20, 11.10, 40.10, 24.90, -4.60, 19.90, 44.00),
(5, 7, 2025, 0.00, -0.60, -2.40, -2.00, -6.70, -9.50, -5.40, -3.00, -7.10, -8.30, -12.60, -4.10),
(5, 8, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(5, 9, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(5, 10, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(5, 11, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(5, 12, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(5, 13, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(6, 14, 2025, 216.10, 202.40, 250.90, 86.70, 168.80, 69.60, 28.50, 140.50, 165.00, 316.10, 284.80, 293.00),
(7, 15, 2025, 50.50, 39.50, 83.80, 59.80, 92.50, 55.90, 89.90, 92.50, 79.40, 99.00, 48.30, 62.70),
(8, 16, 2025, -4.30, 0.10, 5.90, -3.30, -23.40, -23.40, -3.90, 1.20, 2.70, -4.60, -4.10, -15.10),
(8, 17, 2025, -13.20, -23.20, -17.60, -4.40, 0.50, -0.30, 14.00, 47.10, 52.60, 42.70, 38.50, 7.60),
(9, 18, 2025, -0.30, 3.50, -1.50, -21.00, -14.80, 23.10, 32.80, -15.10, 79.00, 40.40, -1.60, 4.70),
(9, 19, 2025, -0.30, 0.40, -2.30, 7.40, 15.00, 14.70, 16.30, 1.40, 2.40, -0.30, -3.10, -5.30),
(9, 20, 2025, -12.70, -13.10, -13.50, -0.80, -8.00, 4.90, -12.50, -13.50, -16.40, -13.30, -12.40, -13.60),
(9, 21, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, -2.80, -0.50, -2.50, -2.40, -9.10),
(10, 22, 2025, -84.50, -24.60, -36.10, 291.20, 338.30, 28.20, 108.50, 40.10, -59.80, -75.50, -317.70, 56.40),
(10, 23, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(10, 24, 2025, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00),
(11, 25, 2025, 21.60, 28.10, 22.70, 12.70, 22.10, 23.30, 33.90, 25.50, 45.40, 28.30, 7.20, -18.60),
(11, 26, 2025, 18.40, 16.30, 17.30, 27.60, 57.70, 70.00, 38.00, 77.50, 54.40, 53.00, 40.60, 14.70),
(12, 27, 2025, 6.40, 6.30, 12.80, 1.70, -2.30, 7.60, 15.10, 9.10, 31.60, 5.00, 9.80, -5.60),
(12, 28, 2025, 0.30, 2.60, 3.80, 1.20, 2.20, -1.90, 2.20, 3.20, 3.30, 3.50, 2.20, 1.00);

-- Sincronizar secuencia de tabla presupuesto_anual
SELECT setval('public.presupuesto_anual_id_seq', (SELECT COALESCE(MAX(id), 1) FROM public.presupuesto_anual));

COMMIT;

-- =============================================================================
-- CONSULTA DE VERIFICACIÓN
-- =============================================================================
-- SELECT 
--     g.nombre AS grupo,
--     e.nombre AS empresa,
--     p.anio,
--     p.enero, p.febrero, p.marzo, p.abril, p.mayo, p.junio,
--     p.julio, p.agosto, p.septiembre, p.octubre, p.noviembre, p.diciembre,
--     (p.enero + p.febrero + p.marzo + p.abril + p.mayo + p.junio + 
--      p.julio + p.agosto + p.septiembre + p.octubre + p.noviembre + p.diciembre) AS total_anual
-- FROM public.presupuesto_anual p
-- JOIN public.empresa e ON p.empresa_id = e.id
-- JOIN public.grupo g ON p.grupo_id = g.id
-- ORDER BY g.id, e.id;
