"""Ayuda para ejecutar consultas SQL sin repetir código.

ejecutar() abre la conexión, corre la consulta y siempre la cierra.
Siempre pasa los valores en `params` (con %s), nunca los pegues en el texto SQL.
"""
from app.db.connection import get_connection


def ejecutar(sql: str, params: tuple = (), *, uno=False, todos=False, escribir=False):
    conn = get_connection()
    try:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, params)
        if escribir:
            conn.commit()
            return cur.lastrowid if cur.lastrowid else cur.rowcount
        if uno:
            return cur.fetchone()
        if todos:
            return cur.fetchall()
    finally:
        conn.close()
