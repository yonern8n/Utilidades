"""
Módulo de conexión a PostgreSQL
Servidor: 172.17.16.29:5432
Usuario: admin
"""

import psycopg2
from psycopg2 import OperationalError, extras
from sqlalchemy import create_engine

# Coordenadas de conexión
DB_HOST = "172.17.16.29"
DB_PORT = 5432
DB_USER = "admin"
DB_PASS = "adm2026"
DEFAULT_DB = "consolidado"  # Base de datos principal (también existe 'postgres')

CONFIG = {
    "host": DB_HOST,
    "port": DB_PORT,
    "user": DB_USER,
    "password": DB_PASS,
    "dbname": DEFAULT_DB,
}


def obtener_conexion(dbname: str = DEFAULT_DB):
    """
    Crea y retorna una conexión directa a PostgreSQL usando psycopg2.
    
    :param dbname: Nombre de la base de datos a conectar (por defecto 'consolidado').
    :return: Objeto de conexión psycopg2.
    """
    params = CONFIG.copy()
    params["dbname"] = dbname
    try:
        conn = psycopg2.connect(**params)
        return conn
    except OperationalError as err:
        print(f"[ERROR] No se pudo conectar a la base de datos '{dbname}': {err}")
        raise


def obtener_engine(dbname: str = DEFAULT_DB):
    """
    Crea un motor de conexión SQLAlchemy (ideal para pandas o consultas avanzadas).
    
    :param dbname: Nombre de la base de datos.
    :return: Objeto Engine de SQLAlchemy.
    """
    url = f"postgresql+psycopg2://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{dbname}"
    return create_engine(url)


if __name__ == "__main__":
    print("=" * 60)
    print("Probando conexión a PostgreSQL...")
    print(f"Servidor: {DB_HOST}:{DB_PORT}")
    print(f"Usuario:  {DB_USER}")
    print(f"Base:     {DEFAULT_DB}")
    print("=" * 60)

    try:
        # 1. Probar conexión básica con psycopg2
        conn = obtener_conexion()
        print("✔ Conexión establecida con éxito mediante psycopg2.")

        with conn.cursor() as cur:
            # Obtener versión de PostgreSQL
            cur.execute("SELECT version();")
            version = cur.fetchone()[0]
            print(f"\nVersión del motor:\n{version}\n")

            # Consultar tablas en el esquema 'public'
            cur.execute("""
                SELECT table_name 
                FROM information_schema.tables 
                WHERE table_schema = 'public'
                ORDER BY table_name;
            """)
            tablas = [fila[0] for fila in cur.fetchall()]
            print(f"Tablas disponibles en '{DEFAULT_DB}':")
            for t in tablas:
                print(f" - {t}")

        conn.close()
        print("\n✔ Conexión cerrada con éxito.")

    except Exception as e:
        print(f"❌ Error durante la prueba de conexión: {e}")
