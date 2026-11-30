"""Conexión a MySQL.

Este archivo es de Luis Ángel. Si todavía no lo sube, esta versión mínima
sirve para que auth_service funcione. Configura los datos con variables de
entorno (DB_HOST, DB_USER, DB_PASSWORD, DB_NAME).
"""
import os

import mysql.connector


def get_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "localhost"),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD", ""),
        database=os.getenv("DB_NAME", "kridamarts"),
    )
