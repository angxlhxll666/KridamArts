import customtkinter as ctk

from app.ui import theme
from app.ui.components.imagenes import foto
from app.ui.components.widgets import boton_secundario, dinero


class ProductoCard(ctk.CTkFrame):
    """Tarjeta del catálogo: foto, datos, alerta de stock bajo y botón Editar."""

    def __init__(self, master, producto, stock_bajo, on_editar=None):
        super().__init__(master, fg_color=theme.BLANCO, corner_radius=12,
                         border_width=1, border_color=theme.BORDE)

        foto(self, producto.imagen, (140, 60)).pack(padx=12, pady=(12, 6))

        ctk.CTkLabel(
            self, text=producto.nombre, text_color=theme.TEXTO,
            font=theme.fuente(14, bold=True), anchor="w", justify="left",
            wraplength=140).pack(fill="x", padx=12)
        ctk.CTkLabel(
            self, text=f"{producto.categoria} · {dinero(producto.precio)}",
            text_color=theme.TEXTO_SUAVE, font=theme.fuente(12), anchor="w",
            wraplength=140, justify="left").pack(fill="x", padx=12)

        fila = ctk.CTkFrame(self, fg_color="transparent")
        fila.pack(fill="x", padx=12, pady=(4, 0))
        ctk.CTkLabel(fila, text=f"Stock: {producto.existencias}",
                     text_color=theme.TEXTO_SUAVE, font=theme.fuente(12),
                     ).pack(side="left")
        if producto.agotado or stock_bajo:
            ctk.CTkLabel(
                fila, text=" Agotado " if producto.agotado else " Stock bajo ",
                corner_radius=6, fg_color=theme.ETIQUETA_FONDO,
                text_color=theme.ETIQUETA_TEXTO, font=theme.fuente(12),
            ).pack(side="left", padx=(8, 0))

        if on_editar is not None:
            boton_secundario(self, "Editar", lambda: on_editar(producto)).pack(
                fill="x", padx=12, pady=(8, 12))
        else:
            ctk.CTkFrame(self, height=8, fg_color="transparent").pack()
