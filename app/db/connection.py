import os

import mysql.connector


def get_connection(con_base_datos=True):
    parametros = {
        "host": os.getenv("DB_HOST", "localhost"),
        "user": os.getenv("DB_USER", "root"),
        "password": os.getenv("DB_PASSWORD", ""),
    }
    if con_base_datos:
        parametros["database"] = os.getenv("DB_NAME", "kridamarts")
    return mysql.connector.connect(**parametros)
