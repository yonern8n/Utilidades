"""
Script para consultar y mostrar los datos de la vista 'consulta_full'
en PostgreSQL usando pandas y tabulación limpia en consola.
"""

import pandas as pd
from conexion import obtener_engine, obtener_conexion

def mostrar_datos_consulta(guardar_csv: bool = False):
    print("=" * 110)
    print("CONSULTANDO DATOS DE LA VISTA: public.consulta_full")
    print("=" * 110)

    try:
        # Usamos el engine de SQLAlchemy para cargar directamente a un DataFrame de pandas
        engine = obtener_engine()
        query = "SELECT * FROM public.consulta_full;"
        df = pd.read_sql(query, con=engine)

        if df.empty:
            print("⚠ La vista 'consulta_full' no contiene registros.")
            return

        # Lista de columnas de meses
        meses = [
            "enero", "febrero", "marzo", "abril", "mayo", "junio",
            "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre"
        ]

        # Asegurar tipo numérico en los meses y calcular el Total Anual
        for m in meses:
            df[m] = pd.to_numeric(df[m], errors="coerce").fillna(0.0)

        df["total_anual"] = df[meses].sum(axis=1)

        # Configuración de visualización en consola
        pd.set_option("display.max_columns", None)
        pd.set_option("display.max_rows", None)
        pd.set_option("display.width", 1000)
        pd.set_option("display.float_format", lambda x: f"{x:10.2f}")

        print(f"\nTotal registros obtenidos: {len(df)}\n")

        # 1. Vista resumida en consola (Grupo, Empresa, Año y Total Anual)
        resumen = df[["codigo", "grupo", "empresa", "anio", "total_anual"]].copy()
        resumen.columns = ["CÓD.", "GRUPO", "EMPRESA", "AÑO", "TOTAL ANUAL"]
        print("--- RESUMEN POR EMPRESA (TOTAL ANUAL 2025) ---")
        print(resumen.to_string(index=False))

        # 2. Vista completa detallada mes a mes
        print("\n" + "=" * 110)
        print("--- DETALLE MES A MES COMPLETO ---")
        print("=" * 110)
        print(df.to_string(index=False))

        # 3. Totales consolidados por Grupo
        print("\n" + "=" * 110)
        print("--- TOTALES CONSOLIDADOS POR GRUPO ---")
        print("=" * 110)
        totales_grupo = df.groupby(["codigo", "grupo"])["total_anual"].sum().reset_index()
        totales_grupo.columns = ["CÓD.", "GRUPO", "TOTAL CONSOLIDADO"]
        print(totales_grupo.to_string(index=False))

        # Opcional: exportar a CSV limpio
        if guardar_csv:
            archivo_salida = "consulta_full_export.csv"
            df.to_csv(archivo_salida, index=False, sep=";", decimal=",", encoding="utf-8-sig")
            print(f"\n✔ Datos exportados con éxito a '{archivo_salida}'.")

    except Exception as e:
        print(f"❌ Error al consultar la vista 'consulta_full': {e}")
        raise

if __name__ == "__main__":
    mostrar_datos_consulta(guardar_csv=True)
