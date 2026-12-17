import json
from datetime import datetime
from pathlib import Path
from decimal import Decimal
import psycopg2
from psycopg2 import extras
from conexion import obtener_conexion

OUTPUT_JS = Path(__file__).resolve().parent / "datos_suite.js"

SQL_UTILIDADES = """
SELECT
    codigo::text AS codigo,
    grupo,
    empresa,
    anio,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre,
    total_anual
FROM public.consulta_full
ORDER BY anio, codigo::int, empresa;
"""

SQL_GYP = """
SELECT
    anio,
    codigo,
    empresa,
    division AS division_macro,
    clave_partida,
    partida_estandar,
    es_memo,
    concepto_original,
    enero, febrero, marzo, abril, mayo, junio,
    julio, agosto, septiembre, octubre, noviembre, diciembre,
    acumulado,
    periodo_ht
FROM public.vista_detalle_segmento_negocios
ORDER BY anio, codigo, clave_partida, concepto_original;
"""

MAP_HOLDING = {
    "APL-JAC": "APL",
    "APL-EXP": "APL",
    "APL-COM": "COMERCIALIZADORA",
    "APL-BEL": "BELFICA",
    "APL-PRO": "REPUESTOS Y LUBRICANTES",
    "APL-REP": "REPUESTOS Y LUBRICANTES",
    "MB-CD":   "MUNDO BEL",
    "MB-EI":   "MUNDO BEL",
    "MOT-LAR": "ALQUILER DE FLOTA",
    "MEGA":    "TRANSPORTE",
    "DLINO":   "TRANSPORTE",
    "YARACAL": "TRANSPORTE",
    "MATAD":   "GRUPO CARNICO",
    "COMA":    "GRUPO CARNICO",
    "AGROP":   "GRUPO CARNICO",
    "SMARINO": "AGROINDUSTRIAL",
    "CLINDO":  "AGROINDUSTRIAL",
    "NATERA":  "AGROINDUSTRIAL",
    "HORMIG":  "INMOBILIARIA Y CONSTRUCCION",
    "INMOB":   "INMOBILIARIA Y CONSTRUCCION",
    "HOTEL":   "OTROS NEGOCIOS",
    "PJARDIN": "OTROS NEGOCIOS",
}


def json_default(obj):
    if isinstance(obj, Decimal):
        return float(obj)
    raise TypeError(f"Tipo no serializable: {type(obj)}")


def sincronizar():
    conn = obtener_conexion("consolidado")
    if not conn:
        raise RuntimeError("No se pudo conectar a PostgreSQL (base de datos 'consolidado').")

    try:
        with conn.cursor(cursor_factory=extras.RealDictCursor) as cur:
            cur.execute(SQL_UTILIDADES)
            utilidades = [dict(row) for row in cur.fetchall()]

            cur.execute(SQL_GYP)
            gyp = []
            for row in cur.fetchall():
                item = dict(row)
                item["division_holding"] = MAP_HOLDING.get(item.get("codigo", ""), "OTROS NEGOCIOS")
                gyp.append(item)
    finally:
        conn.close()

    payload = {
        "ultima_actualizacion": datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
        "origen": "PostgreSQL (consolidado: public.consulta_full + public.vista_detalle_segmento_negocios)",
        "utilidades": utilidades,
        "gyp": gyp,
    }

    js_content = (
        "// Archivo autogenerado por actualizar_datos.py - No editar manualmente\n"
        f"window.SUITE_DATA = {json.dumps(payload, ensure_ascii=False, default=json_default)};\n"
    )
    OUTPUT_JS.write_text(js_content, encoding="utf-8")
    print(f"[OK] Sincronización completada: {len(utilidades)} filas de Utilidades y {len(gyp)} filas de GyP.")
    print(f"[OK] Archivo actualizado: {OUTPUT_JS}")


if __name__ == "__main__":
    sincronizar()
