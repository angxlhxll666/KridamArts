import customtkinter as ctk

from app.ui import theme
from app.ui.components.widgets import boton_secundario


class ProductoCard(ctk.CTkFrame):
    """Tarjeta de un producto: foto, datos, alerta de stock bajo y botón Editar."""

    def __init__(self, master, producto, stock_bajo, on_editar):
        super().__init__(
            master, fg_color=theme.BLANCO, corner_radius=12,
            border_width=1, border_color=theme.BORDE,
        )

        # Espacio de la foto (después se reemplaza por una imagen real)
        foto = ctk.CTkFrame(self, height=60, corner_radius=8, fg_color=theme.FOTO_FONDO)
        foto.pack(fill="x", padx=12, pady=(12, 6))
        foto.pack_propagate(False)
        ctk.CTkLabel(
            foto, text="Foto", text_color=theme.TEXTO_SUAVE, font=theme.fuente(12),
        ).pack(expand=True)

        ctk.CTkLabel(
            self, text=producto["nombre"], text_color=theme.TEXTO,
            font=theme.fuente(14, bold=True), anchor="w", justify="left",
            wraplength=150,
        ).pack(fill="x", padx=12)
        ctk.CTkLabel(
            self, text=f'{producto["categoria"]} · ${producto["precio"]:,.0f}',
            text_color=theme.TEXTO_SUAVE, font=theme.fuente(12), anchor="w",
        ).pack(fill="x", padx=12)

        fila = ctk.CTkFrame(self, fg_color="transparent")
        fila.pack(fill="x", padx=12, pady=(4, 0))
        ctk.CTkLabel(
            fila, text=f'Stock: {producto["stock"]}',
            text_color=theme.TEXTO_SUAVE, font=theme.fuente(12),
        ).pack(side="left")
        if stock_bajo:
            ctk.CTkLabel(
                fila, text=" Stock bajo ", corner_radius=6,
                fg_color=theme.ETIQUETA_FONDO, text_color=theme.ETIQUETA_TEXTO,
                font=theme.fuente(12),
            ).pack(side="left", padx=(8, 0))

        boton_secundario(
            self, "Editar", lambda: on_editar(producto),
        ).pack(fill="x", padx=12, pady=(8, 12))