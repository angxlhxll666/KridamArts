"""Carga de fotos de productos desde assets/images/ (con imagen de relleno)."""
import re
import shutil
import uuid
from pathlib import Path

import customtkinter as ctk
from PIL import Image, ImageDraw, ImageFont, ImageOps

from app.ui import theme

RAIZ = Path(__file__).resolve().parents[3]
CARPETA_IMAGENES = RAIZ / "assets" / "images"

_cache: dict = {}


def _placeholder(size, texto="Foto"):
    ancho, alto = size[0] * 2, size[1] * 2
    img = Image.new("RGB", (ancho, alto), theme.FOTO_FONDO)
    dibujo = ImageDraw.Draw(img)
    try:
        letra = ImageFont.load_default(size=max(14, alto // 4))
    except TypeError:                      # Pillow antiguo
        letra = ImageFont.load_default()
    dibujo.text((ancho / 2, alto / 2), texto, fill=theme.TEXTO_SUAVE,
                font=letra, anchor="mm")
    return img


def imagen(nombre_archivo, size, texto="Foto"):
    """CTkImage de assets/images/<nombre_archivo>. Si no hay archivo, un relleno gris."""
    clave = (nombre_archivo, size, texto)
    if clave in _cache:
        return _cache[clave]
    pil = None
    if nombre_archivo:
        ruta = CARPETA_IMAGENES / nombre_archivo
        if ruta.is_file():
            try:
                with Image.open(ruta) as original:
                    pil = ImageOps.fit(original.convert("RGB"),
                                       (size[0] * 2, size[1] * 2))
            except Exception:
                pil = None
    if pil is None:
        pil = _placeholder(size, texto)
    img = ctk.CTkImage(light_image=pil, size=size)
    _cache[clave] = img
    return img


def foto(padre, nombre_archivo, size):
    """Etiqueta con la foto del producto (o el relleno)."""
    return ctk.CTkLabel(padre, text="", image=imagen(nombre_archivo, size),
                        width=size[0], height=size[1])


def copiar_a_assets(ruta_origen: str) -> str:
    """Copia una imagen elegida por el usuario a assets/images/ y devuelve su nombre."""
    CARPETA_IMAGENES.mkdir(parents=True, exist_ok=True)
    limpio = re.sub(r"[^A-Za-z0-9._-]", "_", Path(ruta_origen).name)
    nombre = f"{uuid.uuid4().hex[:8]}_{limpio}"
    shutil.copy(ruta_origen, CARPETA_IMAGENES / nombre)
    return nombre
