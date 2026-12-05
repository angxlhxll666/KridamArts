from tkinter import filedialog

import customtkinter as ctk

from app.ui import theme
from app.ui.components.imagenes import copiar_a_assets
from app.ui.components.widgets import (
    boton_primario, boton_secundario, campo_lista, campo_texto, error,
)


class ProductoForm(ctk.CTkFrame):
    """Formulario de alta y edición. La vista le pasa qué hacer al guardar/eliminar."""

    def __init__(self, master, categorias, on_guardar, on_eliminar):
        super().__init__(master, fg_color=theme.BLANCO, corner_radius=12,
                         border_width=1, border_color=theme.BORDE, width=290)
        self.producto = None          # producto en edición (None = alta)
        self.imagen = None            # nombre de archivo en assets/images/
        self._ids = {}

        self.titulo = ctk.CTkLabel(
            self, text="Alta de producto", text_color=theme.TEXTO,
            font=theme.fuente(16, bold=True), anchor="w")
        self.titulo.pack(fill="x", padx=16, pady=(16, 0))

        cuerpo = ctk.CTkFrame(self, fg_color="transparent")
        cuerpo.pack(fill="x", padx=16)

        self.nombre = campo_texto(cuerpo, "Nombre", width=258)
        self.descripcion = campo_texto(cuerpo, "Descripción", width=258)
        self.categoria = campo_lista(cuerpo, "Categoría", [""], width=258)

        fila = ctk.CTkFrame(cuerpo, fg_color="transparent")
        fila.pack(fill="x")
        fila.grid_columnconfigure((0, 1), weight=1, uniform="campos")
        izq = ctk.CTkFrame(fila, fg_color="transparent")
        izq.grid(row=0, column=0, sticky="ew", padx=(0, 6))
        der = ctk.CTkFrame(fila, fg_color="transparent")
        der.grid(row=0, column=1, sticky="ew", padx=(6, 0))
        self.costo = campo_texto(izq, "Costo", "$", width=126)
        self.precio = campo_texto(der, "Precio", "$", width=126)
        self.stock = campo_texto(cuerpo, "Stock", "0", width=258)

        self.codigo = campo_texto(cuerpo, "Código de barras", width=258)

        boton_secundario(cuerpo, "Subir foto", self._subir_foto).pack(
            fill="x", pady=(12, 0))
        self.lbl_foto = ctk.CTkLabel(
            cuerpo, text="Sin foto", text_color=theme.TEXTO_SUAVE,
            font=theme.fuente(12), anchor="w")
        self.lbl_foto.pack(fill="x", pady=(2, 0))

        botones = ctk.CTkFrame(self, fg_color="transparent")
        botones.pack(fill="x", padx=16, pady=(10, 0))
        boton_secundario(botones, "Cancelar", self.limpiar).pack(
            side="left", expand=True, fill="x", padx=(0, 6))
        boton_primario(botones, "Guardar", on_guardar).pack(
            side="left", expand=True, fill="x", padx=(6, 0))

        self.btn_eliminar = boton_secundario(self, "Eliminar producto", on_eliminar)
        self.btn_eliminar.pack(fill="x", padx=16, pady=(8, 16))

        self.set_categorias(categorias)
        self.limpiar()

    def set_categorias(self, categorias):
        self._ids = {c.nombre: c.id for c in categorias}
        nombres = list(self._ids) or [""]
        self.categoria.configure(values=nombres)
        if self.categoria.get() not in nombres:
            self.categoria.set(nombres[0])

    def _subir_foto(self):
        ruta = filedialog.askopenfilename(
            title="Elige la foto del producto",
            filetypes=[("Imágenes", "*.png *.jpg *.jpeg *.gif *.webp")])
        if not ruta:
            return
        try:
            self.imagen = copiar_a_assets(ruta)
        except OSError:
            error("No se pudo copiar la imagen.")
            return
        self.lbl_foto.configure(text=self.imagen)

    def limpiar(self):
        self.producto = None
        self.imagen = None
        self.titulo.configure(text="Alta de producto")
        for caja in (self.nombre, self.descripcion, self.costo, self.precio, self.stock,
                     self.codigo):
            caja.delete(0, "end")
        nombres = list(self._ids) or [""]
        self.categoria.set(nombres[0])
        self.lbl_foto.configure(text="Sin foto")
        self.btn_eliminar.configure(state="disabled")

    def cargar(self, producto, codigo=""):
        """Llena el formulario con un producto para editarlo."""
        self.limpiar()
        self.producto = producto
        self.imagen = producto.imagen
        self.titulo.configure(text="Edición de producto")
        self.nombre.insert(0, producto.nombre)
        self.descripcion.insert(0, producto.descripcion)
        self.categoria.set(producto.categoria)
        self.costo.insert(0, f"{producto.costo:.2f}")
        self.precio.insert(0, f"{producto.precio:.2f}")
        self.stock.insert(0, str(producto.existencias))
        self.codigo.insert(0, codigo)
        self.lbl_foto.configure(text=producto.imagen or "Sin foto")
        self.btn_eliminar.configure(state="normal")

    def leer(self) -> dict:
        """Datos del formulario. Lanza ValueError si el stock no es válido
        (el resto lo valida producto_service)."""
        try:
            stock = int((self.stock.get() or "0").strip())
        except ValueError:
            raise ValueError("El stock debe ser un número entero.") from None
        if stock < 0:
            raise ValueError("El stock no puede ser negativo.")
        return {
            "nombre": self.nombre.get(),
            "descripcion": self.descripcion.get(),
            "costo": self.costo.get(),
            "precio": self.precio.get(),
            "id_categoria": self._ids.get(self.categoria.get()),
            "stock": stock,
            "codigo": self.codigo.get(),
            "imagen": self.imagen,
        }
