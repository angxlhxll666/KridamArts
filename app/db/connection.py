import os
from pathlib import Path

import mysql.connector

RAIZ = Path(__file__).resolve().parents[2]
_cargado = False


def _cargar_env():
    global _cargado
    if _cargado:
        return
    _cargado = True
    ruta = RAIZ / ".env"
    if not ruta.is_file():
        return
    for linea in ruta.read_text(encoding="utf-8-sig").splitlines():
        linea = linea.strip()
        if not linea or linea.startswith("#") or "=" not in linea:
            continue
        clave, valor = linea.split("=", 1)
        clave, valor = clave.strip(), valor.strip()
        if len(valor) >= 2 and valor[0] == valor[-1] and valor[0] in "\"'":
            valor = valor[1:-1]
        os.environ.setdefault(clave, valor)


def get_connection(con_base_datos=True):
    _cargar_env()
    parametros = {
        "host": os.getenv("DB_HOST", "127.0.0.1"),
        "user": os.getenv("DB_USER", "root"),
        "password": os.getenv("DB_PASSWORD", ""),
    }
    if con_base_datos:
        parametros["database"] = os.getenv("DB_NAME", "kridamarts")
    return mysql.connector.connect(**parametros)
