"""Crea el primer administrador: python crear_admin.py"""
import getpass

from app.services.auth_service import crear_usuario
from app.models.usuario import ROL_ADMIN

usuario = input("Usuario administrador: ").strip()
password = getpass.getpass("Contraseña: ")
crear_usuario(usuario, password, ROL_ADMIN, "Administrador")
print("Administrador creado.")
