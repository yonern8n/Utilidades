-- =============================================================================
-- INSERCIÓN DE DATOS DE PRESUPUESTO / MOVIMIENTOS MENSUALES AÑO 2026
-- Compatible con PostgreSQL y DBeaver
-- Generado por: Arquitecto de Bases de Datos PostgreSQL
-- =============================================================================

BEGIN;

-- -----------------------------------------------------------------------------
-- 1. ASEGURAR QUE TODOS LOS GRUPOS Y EMPRESAS EXISTAN
--    (Uso de INSERT ... ON CONFLICT DO NOTHING para idempotencia)
-- -----------------------------------------------------------------------------

-- Grupo: APL | Empresa: JAC
INSERT INTO public.grupo (nombre, codigo)
VALUES ('APL', 'APL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'APL'),
    'JAC',
    'JAC'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: COMERCIALIZADORA | Empresa: COMERCIALIZADORA
INSERT INTO public.grupo (nombre, codigo)
VALUES ('COMERCIALIZADORA', 'COMERCIALIZADORA')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'COMERCIALIZADORA'),
    'COMERCIALIZADORA',
    'COMERCIALIZADORA'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: BELFICA | Empresa: BELFICA
INSERT INTO public.grupo (nombre, codigo)
VALUES ('BELFICA', 'BELFICA')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'BELFICA'),
    'BELFICA',
    'BELFICA'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: REPUESTOS Y LUBRICANTES | Empresa: REPUESTOS
INSERT INTO public.grupo (nombre, codigo)
VALUES ('REPUESTOS Y LUBRICANTES', 'REPUESTOS_Y_LUBRICANTES')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'REPUESTOS Y LUBRICANTES'),
    'REPUESTOS',
    'REPUESTOS'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: REPUESTOS Y LUBRICANTES | Empresa: PROPARTS
INSERT INTO public.grupo (nombre, codigo)
VALUES ('REPUESTOS Y LUBRICANTES', 'REPUESTOS_Y_LUBRICANTES')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'REPUESTOS Y LUBRICANTES'),
    'PROPARTS',
    'PROPARTS'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: MUNDO BEL | Empresa: Tractores
INSERT INTO public.grupo (nombre, codigo)
VALUES ('MUNDO BEL', 'MUNDO_BEL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    'Tractores',
    'TRACTORES'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: MUNDO BEL | Empresa: Montacargas
INSERT INTO public.grupo (nombre, codigo)
VALUES ('MUNDO BEL', 'MUNDO_BEL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    'Montacargas',
    'MONTACARGAS'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: MUNDO BEL | Empresa: Maquinarias
INSERT INTO public.grupo (nombre, codigo)
VALUES ('MUNDO BEL', 'MUNDO_BEL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    'Maquinarias',
    'MAQUINARIA'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: MUNDO BEL | Empresa: Energy
INSERT INTO public.grupo (nombre, codigo)
VALUES ('MUNDO BEL', 'MUNDO_BEL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    'Energy',
    'ENERGY'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: MUNDO BEL | Empresa: Proyect
INSERT INTO public.grupo (nombre, codigo)
VALUES ('MUNDO BEL', 'MUNDO_BEL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    'Proyect',
    'BEL_PROJEC'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: MUNDO BEL | Empresa: Autobuses
INSERT INTO public.grupo (nombre, codigo)
VALUES ('MUNDO BEL', 'MUNDO_BEL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    'Autobuses',
    'BELBUS'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: MUNDO BEL | Empresa: Marine
INSERT INTO public.grupo (nombre, codigo)
VALUES ('MUNDO BEL', 'MUNDO_BEL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    'Marine',
    'BEL_MARINE'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: MUNDO BEL | Empresa: Motos
INSERT INTO public.grupo (nombre, codigo)
VALUES ('MUNDO BEL', 'MUNDO_BEL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    'Motos',
    'MOTOS'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: CONCESIONARIOS | Empresa: Concesionarios
INSERT INTO public.grupo (nombre, codigo)
VALUES ('CONCESIONARIOS', 'CONCESIONARIOS')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'CONCESIONARIOS'),
    'Concesionarios',
    'CONCESIONARIOS'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: ALQUILER DE FLOTA | Empresa: Inversiones Motors Lara
INSERT INTO public.grupo (nombre, codigo)
VALUES ('ALQUILER DE FLOTA', 'ALQUILER_DE_FLOTA')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'ALQUILER DE FLOTA'),
    'Inversiones Motors Lara',
    'INVERSIONES_MOTORS_LARA'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: TRANSPORTE | Empresa: Transporte Don Lino
INSERT INTO public.grupo (nombre, codigo)
VALUES ('TRANSPORTE', 'TRANSPORTE')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'TRANSPORTE'),
    'Transporte Don Lino',
    'TRANSPORTE_DON_LINO'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: TRANSPORTE | Empresa: Transporte Mega Motors
INSERT INTO public.grupo (nombre, codigo)
VALUES ('TRANSPORTE', 'TRANSPORTE')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'TRANSPORTE'),
    'Transporte Mega Motors',
    'TRANSPORTE_MEGA_MOTORS'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: GRUPO CARNICO | Empresa: Ganaderia
INSERT INTO public.grupo (nombre, codigo)
VALUES ('GRUPO CARNICO', 'GRUPO_CARNICO')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    'Ganaderia',
    'GANADERIA'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: GRUPO CARNICO | Empresa: Matadero Industrial Paraguana
INSERT INTO public.grupo (nombre, codigo)
VALUES ('GRUPO CARNICO', 'GRUPO_CARNICO')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    'Matadero Industrial Paraguana',
    'MATADERO_INDUSTRIAL_PARAGUANA'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: GRUPO CARNICO | Empresa: Coma Carne
INSERT INTO public.grupo (nombre, codigo)
VALUES ('GRUPO CARNICO', 'GRUPO_CARNICO')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    'Coma Carne',
    'COMA_CARNE'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: GRUPO CARNICO | Empresa: Alimentos La Natera
INSERT INTO public.grupo (nombre, codigo)
VALUES ('GRUPO CARNICO', 'GRUPO_CARNICO')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    'Alimentos La Natera',
    'ALIMENTOS_LA_NATERA'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: AGROINDUSTRIAL | Empresa: Agricultura
INSERT INTO public.grupo (nombre, codigo)
VALUES ('AGROINDUSTRIAL', 'AGROINDUSTRIAL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL'),
    'Agricultura',
    'AGRICULTURA'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: AGROINDUSTRIAL | Empresa: Agropecuaria San Marino & Anprocave
INSERT INTO public.grupo (nombre, codigo)
VALUES ('AGROINDUSTRIAL', 'AGROINDUSTRIAL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL'),
    'Agropecuaria San Marino & Anprocave',
    'AGROPECUARIA_SAN_MARINO_ANPROCAVE'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: AGROINDUSTRIAL | Empresa: Alimentos Campo lindo
INSERT INTO public.grupo (nombre, codigo)
VALUES ('AGROINDUSTRIAL', 'AGROINDUSTRIAL')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL'),
    'Alimentos Campo lindo',
    'ALIMENTOS_CAMPO_LINDO'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: INMOBILIARIA Y CONSTRUCCION | Empresa: INMOBILIARIA
INSERT INTO public.grupo (nombre, codigo)
VALUES ('INMOBILIARIA Y CONSTRUCCION', 'INMOBILIARIA_Y_CONSTRUCCION')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'INMOBILIARIA Y CONSTRUCCION'),
    'INMOBILIARIA',
    'INMOBILIARIA'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: INMOBILIARIA Y CONSTRUCCION | Empresa: HORMIGONES
INSERT INTO public.grupo (nombre, codigo)
VALUES ('INMOBILIARIA Y CONSTRUCCION', 'INMOBILIARIA_Y_CONSTRUCCION')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'INMOBILIARIA Y CONSTRUCCION'),
    'HORMIGONES',
    'HORMIGONES'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: OTROS NEGOCIOS | Empresa: Parque Jardin Carora
INSERT INTO public.grupo (nombre, codigo)
VALUES ('OTROS NEGOCIOS', 'OTROS_NEGOCIOS')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'OTROS NEGOCIOS'),
    'Parque Jardin Carora',
    'PARQUE_JARDIN'
)
ON CONFLICT (codigo) DO NOTHING;

-- Grupo: OTROS NEGOCIOS | Empresa: Desarrollos Integrales de Occidente
INSERT INTO public.grupo (nombre, codigo)
VALUES ('OTROS NEGOCIOS', 'OTROS_NEGOCIOS')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO public.empresa (grupo_id, nombre, codigo)
VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'OTROS NEGOCIOS'),
    'Desarrollos Integrales de Occidente',
    'DESARROLLOS_INTEGRALES_DE_OCCIDENTE'
)
ON CONFLICT (codigo) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 2. INSERCIÓN DE VALORES MENSUALES 2026 EN 'presupuesto_anual' Y 'utilidades'
--    Resolución automática de grupo_id y empresa_id mediante subconsultas
-- -----------------------------------------------------------------------------

-- Fila 2: APL -> JAC (CSV: 'JAC')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'APL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'APL') 
          AND e.nombre ILIKE 'JAC' 
        LIMIT 1
    ),
    2026,
    4087.00, 5421.00, 5414.00, 3192.00, 5535.00, 7550.00, 5960.00, 5799.00, 8079.00, 7955.00, 15520.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'APL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'APL') 
          AND e.nombre ILIKE 'JAC' 
        LIMIT 1
    ),
    2026,
    4087.00, 5421.00, 5414.00, 3192.00, 5535.00, 7550.00, 5960.00, 5799.00, 8079.00, 7955.00, 15520.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 3: COMERCIALIZADORA -> COMERCIALIZADORA (CSV: 'COMERCIALIZADORA')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'COMERCIALIZADORA'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'COMERCIALIZADORA') 
          AND e.nombre ILIKE 'COMERCIALIZADORA' 
        LIMIT 1
    ),
    2026,
    237.00, 623.00, 545.00, 436.00, 650.00, 416.00, 597.00, 756.00, 1264.00, 1322.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'COMERCIALIZADORA'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'COMERCIALIZADORA') 
          AND e.nombre ILIKE 'COMERCIALIZADORA' 
        LIMIT 1
    ),
    2026,
    237.00, 623.00, 545.00, 436.00, 650.00, 416.00, 597.00, 756.00, 1264.00, 1322.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 4: BELFICA -> BELFICA (CSV: 'Belfica')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'BELFICA'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'BELFICA') 
          AND e.nombre ILIKE 'BELFICA' 
        LIMIT 1
    ),
    2026,
    212.00, 239.00, 243.00, 291.00, 260.00, 328.00, 397.00, 451.00, 622.00, 513.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'BELFICA'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'BELFICA') 
          AND e.nombre ILIKE 'BELFICA' 
        LIMIT 1
    ),
    2026,
    212.00, 239.00, 243.00, 291.00, 260.00, 328.00, 397.00, 451.00, 622.00, 513.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 5: REPUESTOS Y LUBRICANTES -> REPUESTOS (CSV: 'Repuestos')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'REPUESTOS Y LUBRICANTES'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'REPUESTOS Y LUBRICANTES') 
          AND e.nombre ILIKE 'REPUESTOS' 
        LIMIT 1
    ),
    2026,
    69.00, 87.00, 115.00, 37.00, 98.00, 123.00, 114.00, 104.00, 146.00, 166.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'REPUESTOS Y LUBRICANTES'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'REPUESTOS Y LUBRICANTES') 
          AND e.nombre ILIKE 'REPUESTOS' 
        LIMIT 1
    ),
    2026,
    69.00, 87.00, 115.00, 37.00, 98.00, 123.00, 114.00, 104.00, 146.00, 166.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 6: REPUESTOS Y LUBRICANTES -> PROPARTS (CSV: 'Proparts')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'REPUESTOS Y LUBRICANTES'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'REPUESTOS Y LUBRICANTES') 
          AND e.nombre ILIKE 'PROPARTS' 
        LIMIT 1
    ),
    2026,
    16.00, 45.00, 26.00, 57.00, 70.00, 132.00, 113.00, 120.00, 99.00, 123.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'REPUESTOS Y LUBRICANTES'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'REPUESTOS Y LUBRICANTES') 
          AND e.nombre ILIKE 'PROPARTS' 
        LIMIT 1
    ),
    2026,
    16.00, 45.00, 26.00, 57.00, 70.00, 132.00, 113.00, 120.00, 99.00, 123.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 7: MUNDO BEL -> Tractores (CSV: 'Tractores')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Tractores%' 
        LIMIT 1
    ),
    2026,
    -23.00, 54.00, 149.00, 230.00, 51.00, 79.00, 108.00, 68.00, 65.00, 117.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Tractores%' 
        LIMIT 1
    ),
    2026,
    -23.00, 54.00, 149.00, 230.00, 51.00, 79.00, 108.00, 68.00, 65.00, 117.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 8: MUNDO BEL -> Montacargas (CSV: 'Montacargas')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Montacargas%' 
        LIMIT 1
    ),
    2026,
    5.00, 57.00, -13.00, 4.00, 164.00, 31.00, 13.00, 46.00, 85.00, 27.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Montacargas%' 
        LIMIT 1
    ),
    2026,
    5.00, 57.00, -13.00, 4.00, 164.00, 31.00, 13.00, 46.00, 85.00, 27.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 9: MUNDO BEL -> Maquinarias (CSV: 'Maquinarias')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Maquinaria%' 
        LIMIT 1
    ),
    2026,
    -4.00, -4.00, -6.00, 13.00, 94.00, -17.00, -1.00, 16.00, -7.00, -39.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Maquinaria%' 
        LIMIT 1
    ),
    2026,
    -4.00, -4.00, -6.00, 13.00, 94.00, -17.00, -1.00, 16.00, -7.00, -39.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 10: MUNDO BEL -> Energy (CSV: 'Energy')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Energy%' 
        LIMIT 1
    ),
    2026,
    -11.00, -11.00, -12.00, 8.00, -3.00, 22.00, -7.00, -2.00, 52.00, 119.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Energy%' 
        LIMIT 1
    ),
    2026,
    -11.00, -11.00, -12.00, 8.00, -3.00, 22.00, -7.00, -2.00, 52.00, 119.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 11: MUNDO BEL -> Proyect (CSV: 'Proyect')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND (e.nombre ILIKE '%Projec%' OR e.nombre ILIKE '%Proyect%') 
        LIMIT 1
    ),
    2026,
    -5.00, -4.00, -6.00, -4.00, 8.00, 0.00, -7.00, -7.00, -14.00, -15.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND (e.nombre ILIKE '%Projec%' OR e.nombre ILIKE '%Proyect%') 
        LIMIT 1
    ),
    2026,
    -5.00, -4.00, -6.00, -4.00, 8.00, 0.00, -7.00, -7.00, -14.00, -15.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 12: MUNDO BEL -> Autobuses (CSV: 'Autobuses')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND (e.nombre ILIKE '%Autobus%' OR e.nombre ILIKE '%Belbus%') 
        LIMIT 1
    ),
    2026,
    -5.00, -5.00, -5.00, 15.00, -10.00, -13.00, -10.00, 33.00, 106.00, 19.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND (e.nombre ILIKE '%Autobus%' OR e.nombre ILIKE '%Belbus%') 
        LIMIT 1
    ),
    2026,
    -5.00, -5.00, -5.00, 15.00, -10.00, -13.00, -10.00, 33.00, 106.00, 19.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 13: MUNDO BEL -> Marine (CSV: 'Marine')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Marine%' 
        LIMIT 1
    ),
    2026,
    -4.00, -4.00, -4.00, -4.00, -6.00, -7.00, -8.00, -7.00, -15.00, 2.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Marine%' 
        LIMIT 1
    ),
    2026,
    -4.00, -4.00, -4.00, -4.00, -6.00, -7.00, -8.00, -7.00, -15.00, 2.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 14: MUNDO BEL -> Motos (CSV: 'Motos')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Motos%' 
        LIMIT 1
    ),
    2026,
    -30.00, -91.00, -58.00, -159.00, -68.00, -44.00, 26.00, 98.00, 354.00, 123.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'MUNDO BEL') 
          AND e.nombre ILIKE '%Motos%' 
        LIMIT 1
    ),
    2026,
    -30.00, -91.00, -58.00, -159.00, -68.00, -44.00, 26.00, 98.00, 354.00, 123.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 15: CONCESIONARIOS -> Concesionarios (CSV: 'Concesionarios')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'CONCESIONARIOS'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'CONCESIONARIOS') 
          AND e.nombre ILIKE 'CONCESIONARIOS' 
        LIMIT 1
    ),
    2026,
    101.00, 285.00, 557.00, 705.00, 832.00, 519.00, 513.00, 829.00, 1299.00, 1438.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'CONCESIONARIOS'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'CONCESIONARIOS') 
          AND e.nombre ILIKE 'CONCESIONARIOS' 
        LIMIT 1
    ),
    2026,
    101.00, 285.00, 557.00, 705.00, 832.00, 519.00, 513.00, 829.00, 1299.00, 1438.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 16: ALQUILER DE FLOTA -> Inversiones Motors Lara (CSV: 'Inversiones Motors Lara')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'ALQUILER DE FLOTA'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'ALQUILER DE FLOTA') 
          AND e.nombre ILIKE '%Motors Lara%' 
        LIMIT 1
    ),
    2026,
    111.00, 117.00, 120.00, 123.00, 134.00, 138.00, 158.00, 163.00, 193.00, 176.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'ALQUILER DE FLOTA'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'ALQUILER DE FLOTA') 
          AND e.nombre ILIKE '%Motors Lara%' 
        LIMIT 1
    ),
    2026,
    111.00, 117.00, 120.00, 123.00, 134.00, 138.00, 158.00, 163.00, 193.00, 176.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 17: TRANSPORTE -> Transporte Don Lino (CSV: 'Transporte Don Lino')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'TRANSPORTE'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'TRANSPORTE') 
          AND e.nombre ILIKE '%Don Lino%' 
        LIMIT 1
    ),
    2026,
    -25.00, 3.00, 5.00, -2.00, -2.00, 6.00, 17.00, 30.00, 24.00, 14.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'TRANSPORTE'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'TRANSPORTE') 
          AND e.nombre ILIKE '%Don Lino%' 
        LIMIT 1
    ),
    2026,
    -25.00, 3.00, 5.00, -2.00, -2.00, 6.00, 17.00, 30.00, 24.00, 14.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 18: TRANSPORTE -> Transporte Mega Motors (CSV: 'Transporte Mega')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'TRANSPORTE'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'TRANSPORTE') 
          AND e.nombre ILIKE '%Transporte Mega%' 
        LIMIT 1
    ),
    2026,
    10.00, 51.00, 23.00, 15.00, 81.00, 30.00, 75.00, 146.00, 94.00, 187.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'TRANSPORTE'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'TRANSPORTE') 
          AND e.nombre ILIKE '%Transporte Mega%' 
        LIMIT 1
    ),
    2026,
    10.00, 51.00, 23.00, 15.00, 81.00, 30.00, 75.00, 146.00, 94.00, 187.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 19: GRUPO CARNICO -> Ganaderia (CSV: 'Ganaderia')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO') 
          AND e.nombre ILIKE '%Ganaderia%' 
        LIMIT 1
    ),
    2026,
    -9.00, -17.00, 2.00, -36.00, 10.00, -20.00, 26.00, 3.00, -78.00, -83.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO') 
          AND e.nombre ILIKE '%Ganaderia%' 
        LIMIT 1
    ),
    2026,
    -9.00, -17.00, 2.00, -36.00, 10.00, -20.00, 26.00, 3.00, -78.00, -83.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 20: GRUPO CARNICO -> Matadero Industrial Paraguana (CSV: 'Matadero Industrial Paraguana')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO') 
          AND e.nombre ILIKE '%Matadero%' 
        LIMIT 1
    ),
    2026,
    -9.00, -8.00, 5.00, 10.00, 6.00, 12.00, 8.00, 19.00, 9.00, 11.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO') 
          AND e.nombre ILIKE '%Matadero%' 
        LIMIT 1
    ),
    2026,
    -9.00, -8.00, 5.00, 10.00, 6.00, 12.00, 8.00, 19.00, 9.00, 11.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 21: GRUPO CARNICO -> Coma Carne (CSV: 'Coma Carne')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO') 
          AND e.nombre ILIKE '%Coma Carne%' 
        LIMIT 1
    ),
    2026,
    -11.00, -7.00, -11.00, -9.00, -7.00, 3.00, 2.00, 0.00, 14.00, 2.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO') 
          AND e.nombre ILIKE '%Coma Carne%' 
        LIMIT 1
    ),
    2026,
    -11.00, -7.00, -11.00, -9.00, -7.00, 3.00, 2.00, 0.00, 14.00, 2.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 22: GRUPO CARNICO -> Alimentos La Natera (CSV: 'Alimentos La Natera')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO') 
          AND e.nombre ILIKE '%La Natera%' 
        LIMIT 1
    ),
    2026,
    1.00, -19.00, -17.00, -17.00, -16.00, -15.00, -11.00, -12.00, -12.00, -9.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'GRUPO CARNICO') 
          AND e.nombre ILIKE '%La Natera%' 
        LIMIT 1
    ),
    2026,
    1.00, -19.00, -17.00, -17.00, -16.00, -15.00, -11.00, -12.00, -12.00, -9.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 23: AGROINDUSTRIAL -> Agricultura (CSV: 'Agricultura')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL') 
          AND e.nombre ILIKE '%Agricultura%' 
        LIMIT 1
    ),
    2026,
    -42.00, -46.00, 97.00, 12.00, 249.00, -55.00, -74.00, -12.00, -178.00, -146.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL') 
          AND e.nombre ILIKE '%Agricultura%' 
        LIMIT 1
    ),
    2026,
    -42.00, -46.00, 97.00, 12.00, 249.00, -55.00, -74.00, -12.00, -178.00, -146.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 24: AGROINDUSTRIAL -> Agropecuaria San Marino & Anprocave (CSV: 'Agropecuaria San Marino & Anprocave')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL') 
          AND e.nombre ILIKE '%San Marino%' 
        LIMIT 1
    ),
    2026,
    -8.00, -35.00, 115.00, 35.00, 280.00, -21.00, -47.00, 19.00, -150.00, -146.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL') 
          AND e.nombre ILIKE '%San Marino%' 
        LIMIT 1
    ),
    2026,
    -8.00, -35.00, 115.00, 35.00, 280.00, -21.00, -47.00, 19.00, -150.00, -146.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 25: AGROINDUSTRIAL -> Alimentos Campo lindo (CSV: 'Alimentos Campo lindo')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL') 
          AND e.nombre ILIKE '%Campo lindo%' 
        LIMIT 1
    ),
    2026,
    -33.00, -11.00, -18.00, -23.00, -30.00, -34.00, -27.00, -30.00, -29.00, 0.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'AGROINDUSTRIAL') 
          AND e.nombre ILIKE '%Campo lindo%' 
        LIMIT 1
    ),
    2026,
    -33.00, -11.00, -18.00, -23.00, -30.00, -34.00, -27.00, -30.00, -29.00, 0.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 26: INMOBILIARIA Y CONSTRUCCION -> INMOBILIARIA (CSV: 'INMOBILIARIA')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'INMOBILIARIA Y CONSTRUCCION'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'INMOBILIARIA Y CONSTRUCCION') 
          AND e.nombre ILIKE 'INMOBILIARIA' 
        LIMIT 1
    ),
    2026,
    42.00, 46.00, 40.00, 48.00, 48.00, 46.00, 45.00, 57.00, 65.00, 76.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'INMOBILIARIA Y CONSTRUCCION'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'INMOBILIARIA Y CONSTRUCCION') 
          AND e.nombre ILIKE 'INMOBILIARIA' 
        LIMIT 1
    ),
    2026,
    42.00, 46.00, 40.00, 48.00, 48.00, 46.00, 45.00, 57.00, 65.00, 76.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 27: INMOBILIARIA Y CONSTRUCCION -> HORMIGONES (CSV: 'HORMIGONES')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'INMOBILIARIA Y CONSTRUCCION'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'INMOBILIARIA Y CONSTRUCCION') 
          AND e.nombre ILIKE 'HORMIGONES' 
        LIMIT 1
    ),
    2026,
    36.00, 65.00, 69.00, 91.00, 57.00, 17.00, 38.00, 25.00, 35.00, 41.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'INMOBILIARIA Y CONSTRUCCION'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'INMOBILIARIA Y CONSTRUCCION') 
          AND e.nombre ILIKE 'HORMIGONES' 
        LIMIT 1
    ),
    2026,
    36.00, 65.00, 69.00, 91.00, 57.00, 17.00, 38.00, 25.00, 35.00, 41.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 28: OTROS NEGOCIOS -> Parque Jardin Carora (CSV: 'Parque Jardin Carora')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'OTROS NEGOCIOS'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'OTROS NEGOCIOS') 
          AND e.nombre ILIKE '%Parque Jardin%' 
        LIMIT 1
    ),
    2026,
    14.00, 6.00, 8.00, 2.00, 21.00, 14.00, 13.00, 8.00, 0.00, 4.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'OTROS NEGOCIOS'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'OTROS NEGOCIOS') 
          AND e.nombre ILIKE '%Parque Jardin%' 
        LIMIT 1
    ),
    2026,
    14.00, 6.00, 8.00, 2.00, 21.00, 14.00, 13.00, 8.00, 0.00, 4.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Fila 29: OTROS NEGOCIOS -> Desarrollos Integrales de Occidente (CSV: 'Desarrollos Integrales de Occidente')
INSERT INTO public.presupuesto_anual (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'OTROS NEGOCIOS'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'OTROS NEGOCIOS') 
          AND (e.nombre ILIKE '%Desarrollos Integrales%' OR e.nombre ILIKE '%HOTEL%') 
        LIMIT 1
    ),
    2026,
    2.00, 5.00, 9.00, 6.00, 8.00, 7.00, 11.00, 10.00, 18.00, 13.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;

-- Sincronizar también la tabla utilidades para consultas y vistas directas
INSERT INTO public.utilidades (
    grupo_id, empresa_id, anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre
) VALUES (
    (SELECT id FROM public.grupo WHERE nombre ILIKE 'OTROS NEGOCIOS'),
    (
        SELECT e.id FROM public.empresa e 
        WHERE e.grupo_id = (SELECT id FROM public.grupo WHERE nombre ILIKE 'OTROS NEGOCIOS') 
          AND (e.nombre ILIKE '%Desarrollos Integrales%' OR e.nombre ILIKE '%HOTEL%') 
        LIMIT 1
    ),
    2026,
    2.00, 5.00, 9.00, 6.00, 8.00, 7.00, 11.00, 10.00, 18.00, 13.00, 0.00, 0.00
)
ON CONFLICT (grupo_id, empresa_id, anio) DO UPDATE SET
    enero = EXCLUDED.enero,
    febrero = EXCLUDED.febrero,
    marzo = EXCLUDED.marzo,
    abril = EXCLUDED.abril,
    mayo = EXCLUDED.mayo,
    junio = EXCLUDED.junio,
    julio = EXCLUDED.julio,
    agosto = EXCLUDED.agosto,
    septiembre = EXCLUDED.septiembre,
    octubre = EXCLUDED.octubre,
    noviembre = EXCLUDED.noviembre,
    diciembre = EXCLUDED.diciembre;


COMMIT;

-- =============================================================================
-- CONSULTA DE VERIFICACIÓN PARA DBeaver
-- =============================================================================
-- SELECT 
--     g.codigo,
--     g.nombre AS grupo,
--     e.nombre AS empresa,
--     p.anio,
--     p.enero, p.febrero, p.marzo, p.abril, p.mayo, p.junio,
--     p.julio, p.agosto, p.septiembre, p.octubre, p.noviembre, p.diciembre,
--     (p.enero + p.febrero + p.marzo + p.abril + p.mayo + p.junio + 
--      p.julio + p.agosto + p.septiembre + p.octubre + p.noviembre + p.diciembre) AS acumulado_2026
-- FROM public.presupuesto_anual p
-- JOIN public.empresa e ON p.empresa_id = e.id
-- JOIN public.grupo g ON p.grupo_id = g.id
-- WHERE p.anio = 2026
-- ORDER BY g.id, e.id;
