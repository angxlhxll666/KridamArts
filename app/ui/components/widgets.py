import customtkinter as ctk

from app.ui import theme


def boton_primario(padre, texto, comando=None, **kwargs):
    return ctk.CTkButton(
        padre, text=texto, command=comando, height=44, corner_radius=8,
        fg_color=theme.CAFE, hover_color=theme.CAFE_HOVER,
        text_color=theme.BLANCO, font=theme.fuente(14, bold=True), **kwargs,
    )


def boton_secundario(padre, texto, comando=None, **kwargs):
    return ctk.CTkButton(
        padre, text=texto, command=comando, height=44, corner_radius=8,
        fg_color=theme.BLANCO, hover_color=theme.FONDO,
        text_color=theme.ACENTO_SECUNDARIO, border_width=1,
        border_color=theme.ACENTO_SECUNDARIO,
        font=theme.fuente(14, bold=True), **kwargs,
    )


def _etiqueta(padre, texto):
    ctk.CTkLabel(
        padre, text=texto, text_color=theme.TEXTO_SUAVE,
        font=theme.fuente(12), anchor="w",
    ).pack(fill="x", pady=(8, 2))


def campo_texto(padre, etiqueta, placeholder="", width=140):
    """Etiqueta + caja de texto. Devuelve la caja."""
    _etiqueta(padre, etiqueta)
    entrada = ctk.CTkEntry(
        padre, width=width, height=44, corner_radius=8,
        placeholder_text=placeholder, fg_color=theme.BLANCO,
        border_color=theme.BORDE_CAMPO, text_color=theme.TEXTO,
        font=theme.fuente(14),
    )
    entrada.pack(fill="x")
    return entrada


def campo_lista(padre, etiqueta, valores, width=140):
    """Etiqueta + lista desplegable. Devuelve la lista."""
    _etiqueta(padre, etiqueta)
    lista = ctk.CTkComboBox(
        padre, values=valores, width=width, height=44, corner_radius=8,
        state="readonly", fg_color=theme.BLANCO,
        border_color=theme.BORDE_CAMPO, button_color=theme.VINO,
        button_hover_color=theme.VINO_OSCURO, text_color=theme.TEXTO,
        dropdown_fg_color=theme.BLANCO, dropdown_text_color=theme.TEXTO,
        font=theme.fuente(14),
    )
    lista.pack(fill="x")
    lista.set(valores[0])
    return lista