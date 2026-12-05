"""Botones, campos y avisos reutilizables en todas las pantallas."""
from decimal import Decimal
from tkinter import messagebox

import customtkinter as ctk
from mysql.connector import Error as ErrorBD

from app.ui import theme

MENSAJE_BD = ("No se pudo conectar con la base de datos. Revisa que MySQL esté "
              "encendido y los datos de conexión (DB_HOST, DB_USER, DB_PASSWORD).")


def error(texto):
    messagebox.showerror("KridamArts", texto)


def aviso(texto):
    messagebox.showinfo("KridamArts", texto)


def confirmar(texto) -> bool:
    return messagebox.askyesno("KridamArts", texto)


def dinero(valor) -> str:
    return f"${Decimal(str(valor)):,.2f}"


def tarjeta(padre, **kwargs):
    return ctk.CTkFrame(padre, fg_color=theme.BLANCO, corner_radius=12,
                        border_width=1, border_color=theme.BORDE, **kwargs)


def titulo(padre, texto):
    return ctk.CTkLabel(padre, text=texto, text_color=theme.TEXTO,
                        font=theme.fuente(24, bold=True), anchor="w")


def boton_primario(padre, texto, comando=None, **kwargs):
    opciones = dict(
        height=44, corner_radius=8, fg_color=theme.CAFE, hover_color=theme.CAFE_HOVER,
        text_color=theme.BLANCO, font=theme.fuente(14, bold=True))
    opciones.update(kwargs)
    return ctk.CTkButton(padre, text=texto, command=comando, **opciones)


def boton_secundario(padre, texto, comando=None, **kwargs):
    opciones = dict(
        height=44, corner_radius=8, fg_color=theme.BLANCO, hover_color=theme.FONDO,
        text_color=theme.ACENTO_SECUNDARIO, border_width=1,
        border_color=theme.ACENTO_SECUNDARIO, font=theme.fuente(14, bold=True))
    opciones.update(kwargs)
    return ctk.CTkButton(padre, text=texto, command=comando, **opciones)


def entrada(padre, placeholder="", **kwargs):
    opciones = dict(
        height=44, corner_radius=8, fg_color=theme.BLANCO,
        border_color=theme.BORDE_CAMPO, text_color=theme.TEXTO, font=theme.fuente(14))
    opciones.update(kwargs)
    return ctk.CTkEntry(padre, placeholder_text=placeholder, **opciones)


def lista(padre, valores, **kwargs):
    caja = ctk.CTkComboBox(
        padre, values=valores or [""], height=44, corner_radius=8,
        state="readonly", fg_color=theme.BLANCO, border_color=theme.BORDE_CAMPO,
        button_color=theme.VINO, button_hover_color=theme.VINO_OSCURO,
        text_color=theme.TEXTO, dropdown_fg_color=theme.BLANCO,
        dropdown_text_color=theme.TEXTO, font=theme.fuente(14), **kwargs)
    caja.set((valores or [""])[0])
    return caja


def _etiqueta(padre, texto):
    ctk.CTkLabel(padre, text=texto, text_color=theme.TEXTO_SUAVE,
                 font=theme.fuente(12), anchor="w").pack(fill="x", pady=(8, 2))


def campo_texto(padre, etiqueta, placeholder="", width=140):
    """Etiqueta + caja de texto. Devuelve la caja."""
    _etiqueta(padre, etiqueta)
    caja = entrada(padre, placeholder, width=width)
    caja.pack(fill="x")
    return caja


def campo_lista(padre, etiqueta, valores, width=140):
    """Etiqueta + lista desplegable. Devuelve la lista."""
    _etiqueta(padre, etiqueta)
    caja = lista(padre, valores, width=width)
    caja.pack(fill="x")
    return caja
