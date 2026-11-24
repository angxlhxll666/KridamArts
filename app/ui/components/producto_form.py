import customtkinter as ctk

from app.ui import theme
from app.ui.components.widgets import (
    boton_primario, boton_secundario, campo_lista, campo_texto,
)


class ProductoForm(ctk.CTkFrame):
    """Formulario para dar de alta o editar un producto (solo diseño)."""

    def __init__(self, master, categorias):
        super().__init__(
            master, fg_color=theme.BLANCO, corner_radius=12,
            border_width=1, border_color=theme.BORDE,
        )
        self.titulo = ctk.CTkLabel(
            self, text="Alta de producto", text_color=theme.TEXTO,
            font=theme.fuente(16, bold=True), anchor="w",
        )
        self.titulo.pack(fill="x", padx=16, pady=(16, 0))

        cuerpo = ctk.CTkFrame(self, fg_color="transparent")
        cuerpo.pack(fill="x", padx=16)

        self.nombre = campo_texto(cuerpo, "Nombre", width=258)
        self.categoria = campo_lista(cuerpo, "Categoría", categorias, width=258)

        fila = ctk.CTkFrame(cuerpo, fg_color="transparent")
        fila.pack(fill="x")
        fila.grid_columnconfigure((0, 1), weight=1, uniform="campos")
        izq = ctk.CTkFrame(fila, fg_color="transparent")
        izq.grid(row=0, column=0, sticky="ew", padx=(0, 6))
        der = ctk.CTkFrame(fila, fg_color="transparent")
        der.grid(row=0, column=1, sticky="ew", padx=(6, 0))
        self.precio = campo_texto(izq, "Precio", "$", width=110)
        self.stock = campo_texto(der, "Stock", "0", width=110)

        self.codigo = campo_texto(cuerpo, "Código de barras", width=258)

        boton_secundario(cuerpo, "Subir foto").pack(fill="x", pady=(12, 0))

        botones = ctk.CTkFrame(self, fg_color="transparent")
        botones.pack(fill="x", padx=16, pady=(12, 16))
        boton_secundario(botones, "Cancelar", self.limpiar, width=120).pack(
            side="left", expand=True, fill="x", padx=(0, 6))
        boton_primario(botones, "Guardar", width=120).pack(   # TODO: guardar en la BD
            side="left", expand=True, fill="x", padx=(6, 0))

    def limpiar(self):
        self.titulo.configure(text="Alta de producto")
        for campo in (self.nombre, self.precio, self.stock, self.codigo):
            campo.delete(0, "end")

    def cargar(self, producto):
        """Llena el formulario con un producto para editarlo."""
        self.limpiar()
        self.titulo.configure(text="Edición de producto")
        self.nombre.insert(0, producto["nombre"])
        self.categoria.set(producto["categoria"])
        self.precio.insert(0, str(producto["precio"]))
        self.stock.insert(0, str(producto["stock"]))
        self.codigo.insert(0, producto["codigo"])