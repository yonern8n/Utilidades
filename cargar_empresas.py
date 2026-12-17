"""
Script para cargar las empresas del archivo 2025.csv en la tabla public.empresa
según la estructura definida en estructura.sql
"""

import csv
import re
import unicodedata
from conexion import obtener_conexion


def normalizar_codigo(nombre: str, grupo_nombre: str = None) -> str:
    """
    Genera un código alfanumérico limpio y único a partir del nombre.
    """
    base = nombre if nombre else (grupo_nombre or "EMP")
    # Quitar acentos y caracteres especiales
    s = unicodedata.normalize('NFKD', base).encode('ASCII', 'ignore').decode('ASCII')
    s = re.sub(r'[^A-Za-z0-9]+', '_', s).strip('_').upper()
    return s[:50]


def cargar_empresas():
    print("Iniciando proceso de carga en tabla 'public.empresa'...")
    
    conn = obtener_conexion()
    cur = conn.cursor()

    try:
        # 1. Obtener mapeo de grupos existentes en la base de datos
        cur.execute("SELECT id, UPPER(TRIM(nombre)) FROM public.grupo;")
        grupos_db = {row[1]: row[0] for row in cur.fetchall()}
        print(f"✔ Grupos cargados desde la base de datos: {len(grupos_db)}")

        # 2. Leer las empresas desde 2025.csv
        empresas_a_insertar = []
        duplicados_omitidos = []
        empresas_vistas = set()
        codigos_asignados = set()

        with open("2025.csv", mode="r", encoding="latin-1") as f:
            reader = csv.reader(f, delimiter=";")
            header = next(reader)  # encabezado

            for linea, row in enumerate(reader, start=2):
                if not row or not any(row):
                    continue

                grupo_csv = row[0].strip()
                empresa_csv = row[1].strip()

                # Si la empresa está vacía (ej. CONCESIONARIOS), se toma el nombre del grupo
                if not empresa_csv:
                    empresa_csv = grupo_csv

                grupo_id = grupos_db.get(grupo_csv.upper())

                # Control de duplicados por (grupo_id, nombre_empresa)
                clave_empresa = (grupo_id, empresa_csv.upper())
                if clave_empresa in empresas_vistas:
                    duplicados_omitidos.append((linea, grupo_csv, empresa_csv))
                    continue
                empresas_vistas.add(clave_empresa)

                # Generar código único
                codigo_base = normalizar_codigo(empresa_csv, grupo_csv)
                codigo_final = codigo_base
                idx = 2
                while codigo_final in codigos_asignados:
                    codigo_final = f"{codigo_base[:47]}_{idx}"
                    idx += 1
                codigos_asignados.add(codigo_final)

                empresas_a_insertar.append({
                    "nombre": empresa_csv,
                    "codigo": codigo_final,
                    "grupo_id": grupo_id,
                    "grupo_nombre": grupo_csv
                })

        print(f"✔ Total de empresas únicas identificadas: {len(empresas_a_insertar)}")
        if duplicados_omitidos:
            print(f"ℹ Duplicados detectados y consolidados: {len(duplicados_omitidos)}")
            for lin, grp, emp in duplicados_omitidos:
                print(f"   - Fila {lin}: '{emp}' en grupo '{grp}'")

        # 3. Insertar registros en public.empresa
        insert_query = """
            INSERT INTO public.empresa (nombre, codigo, grupo_id)
            VALUES (%s, %s, %s)
            ON CONFLICT (codigo) DO UPDATE 
            SET nombre = EXCLUDED.nombre,
                grupo_id = EXCLUDED.grupo_id
            RETURNING id, nombre, codigo, grupo_id;
        """

        registros_insertados = []
        for emp in empresas_a_insertar:
            cur.execute(insert_query, (emp["nombre"], emp["codigo"], emp["grupo_id"]))
            reg = cur.fetchone()
            registros_insertados.append(reg)

        conn.commit()
        print(f"\n✔ Inserción completada exitosamente. Total registros guardados: {len(registros_insertados)}")

        # 4. Mostrar resumen de registros guardados
        print("\n" + "=" * 80)
        print(f"{'ID':<6} | {'EMPRESA':<35} | {'CÓDIGO':<25} | {'GRUPO_ID':<8}")
        print("=" * 80)
        for r in registros_insertados:
            print(f"{r[0]:<6} | {r[1]:<35} | {r[2]:<25} | {str(r[3]):<8}")
        print("=" * 80)

    except Exception as e:
        conn.rollback()
        print(f"❌ Error al insertar empresas: {e}")
        raise
    finally:
        cur.close()
        conn.close()


if __name__ == "__main__":
    cargar_empresas()
