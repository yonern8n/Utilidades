-- =============================================================================
-- VISTAS SQL: TIPO 'mostrar_consulta.py'
-- Compatible con PostgreSQL y DBeaver
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. VISTA DETALLADA: public.consulta_full
--    Incluye todos los meses más el campo calculado 'total_anual'
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW public.consulta_full AS
SELECT 
    g.codigo,
    g.nombre AS grupo,
    e.nombre AS empresa,
    u.anio,
    u.enero,
    u.febrero,
    u.marzo,
    u.abril,
    u.mayo,
    u.junio,
    u.julio,
    u.agosto,
    u.septiembre,
    u.octubre,
    u.noviembre,
    u.diciembre,
    ROUND(
        COALESCE(u.enero, 0) + COALESCE(u.febrero, 0) + COALESCE(u.marzo, 0) +
        COALESCE(u.abril, 0) + COALESCE(u.mayo, 0) + COALESCE(u.junio, 0) +
        COALESCE(u.julio, 0) + COALESCE(u.agosto, 0) + COALESCE(u.septiembre, 0) +
        COALESCE(u.octubre, 0) + COALESCE(u.noviembre, 0) + COALESCE(u.diciembre, 0),
        2
    ) AS total_anual
FROM public.utilidades u
JOIN public.empresa e ON e.id = u.empresa_id
JOIN public.grupo g ON g.id = e.grupo_id
ORDER BY (g.codigo::numeric), u.anio, e.id;

COMMENT ON VIEW public.consulta_full IS 'Vista detallada tipo mostrar_consulta.py con meses y total_anual calculado';


-- -----------------------------------------------------------------------------
-- 2. VISTA RESUMIDA POR EMPRESA: public.vista_resumen_empresa
--    Ideal para tableros ejecutivos: muestra solo Grupo, Empresa, Año y Total
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW public.vista_resumen_empresa AS
SELECT 
    g.codigo,
    g.nombre AS grupo,
    e.nombre AS empresa,
    u.anio,
    ROUND(
        COALESCE(u.enero, 0) + COALESCE(u.febrero, 0) + COALESCE(u.marzo, 0) +
        COALESCE(u.abril, 0) + COALESCE(u.mayo, 0) + COALESCE(u.junio, 0) +
        COALESCE(u.julio, 0) + COALESCE(u.agosto, 0) + COALESCE(u.septiembre, 0) +
        COALESCE(u.octubre, 0) + COALESCE(u.noviembre, 0) + COALESCE(u.diciembre, 0),
        2
    ) AS total_anual
FROM public.utilidades u
JOIN public.empresa e ON e.id = u.empresa_id
JOIN public.grupo g ON g.id = e.grupo_id
ORDER BY (g.codigo::numeric), u.anio, e.id;

COMMENT ON VIEW public.vista_resumen_empresa IS 'Vista resumida con total anual por empresa';


-- -----------------------------------------------------------------------------
-- 3. VISTA CONSOLIDADA POR GRUPO: public.vista_resumen_grupo
--    Agrupa y totaliza por Holding / Grupo y Año
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW public.vista_resumen_grupo AS
SELECT 
    g.codigo,
    g.nombre AS grupo,
    u.anio,
    ROUND(SUM(
        COALESCE(u.enero, 0) + COALESCE(u.febrero, 0) + COALESCE(u.marzo, 0) +
        COALESCE(u.abril, 0) + COALESCE(u.mayo, 0) + COALESCE(u.junio, 0) +
        COALESCE(u.julio, 0) + COALESCE(u.agosto, 0) + COALESCE(u.septiembre, 0) +
        COALESCE(u.octubre, 0) + COALESCE(u.noviembre, 0) + COALESCE(u.diciembre, 0)
    ), 2) AS total_consolidado
FROM public.utilidades u
JOIN public.empresa e ON e.id = u.empresa_id
JOIN public.grupo g ON g.id = e.grupo_id
GROUP BY g.codigo, g.nombre, u.anio
ORDER BY (g.codigo::numeric), u.anio;

COMMENT ON VIEW public.vista_resumen_grupo IS 'Vista con totales consolidados por grupo y año';
