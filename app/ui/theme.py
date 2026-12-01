"""Colores y fuentes de KridamArts (tomados de las maquetas)."""
import customtkinter as ctk

VINO = "#722F37"
VINO_OSCURO = "#6D0814"
VINO_CLARO = "#F1DDE0"
CAFE = "#984C23"
CAFE_HOVER = "#7E3E1B"
FONDO = "#F6F7F5"
BLANCO = "#FFFFFF"
TEXTO = "#1D2B2A"
TEXTO_SUAVE = "#4A5B59"
BORDE = "#D9DEDB"
BORDE_CAMPO = "#8C9A97"
ACENTO_SECUNDARIO = "#14595B"   # botones con borde (como en la maqueta)
FOTO_FONDO = "#E6E9E7"
ETIQUETA_FONDO = "#FCE9D9"
ETIQUETA_TEXTO = "#8A3B0E"
ERROR = "#B3261E"

FUENTE = "Segoe UI"


def fuente(size=14, bold=False):
    """Crea una fuente. Es función porque CTkFont necesita que la ventana ya exista."""
    return ctk.CTkFont(family=FUENTE, size=size, weight="bold" if bold else "normal")
