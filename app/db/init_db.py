import sys
from pathlib import Path

from app.db.connection import get_connection

CARPETA = Path(__file__).resolve().parent.parent / "database"


def separar_sentencias(texto):
    return [s.strip() for s in texto.split(";") if s.strip()]


def ejecutar_archivo(cursor, ruta):
    sentencias = separar_sentencias(ruta.read_text(encoding="utf-8"))
    for sentencia in sentencias:
        cursor.execute(sentencia)
    return len(sentencias)


def inicializar(con_datos=True):
    conn = get_connection(con_base_datos=False)
    try:
        cur = conn.cursor()
        del_esquema = ejecutar_archivo(cur, CARPETA / "schema.sql")
        de_datos = ejecutar_archivo(cur, CARPETA / "seed.sql") if con_datos else 0
        conn.commit()
        cur.close()
        return del_esquema, de_datos
    finally:
        conn.close()


def main():
    con_datos = "--sin-datos" not in sys.argv
    esquema, datos = inicializar(con_datos)
    print(f"Base de datos lista: {esquema} sentencias de esquema y {datos} de datos de prueba.")


if __name__ == "__main__":
    main()
