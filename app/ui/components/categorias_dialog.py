import customtkinter as ctk

from app.services.producto_service import (
    crear_categoria, eliminar_categoria, listar_categorias, renombrar_categoria,
)
from app.ui import theme
from app.ui.components.widgets import (
    MENSAJE_BD, ErrorBD, boton_primario, boton_secundario, confirmar, entrada, error,
)


class CategoriasDialog(ctk.CTkToplevel):
    """Ventana para agregar, renombrar y eliminar categorías (HU de categorías)."""

    def __init__(self, master, on_cambio):
        super().__init__(master)
        self.on_cambio = on_cambio
        self.title("Categorías")
        self.geometry("440x500")
        self.resizable(False, False)
        self.configure(fg_color=theme.FONDO)

        fila = ctk.CTkFrame(self, fg_color="transparent")
        fila.pack(fill="x", padx=20, pady=(20, 10))
        self.nueva = entrada(fila, "Nueva categoría")
        self.nueva.pack(side="left", expand=True, fill="x")
        self.nueva.bind("<Return>", lambda e: self._agregar())
        boton_primario(fila, "Agregar", self._agregar, width=90).pack(
            side="left", padx=(10, 0))

        self.contenedor = ctk.CTkScrollableFrame(self, fg_color=theme.BLANCO)
        self.contenedor.pack(fill="both", expand=True, padx=20, pady=(0, 20))
        self._refrescar()
        self.after(150, self._modal)

    def _modal(self):
        self.transient(self.master)
        self.grab_set()
        self.focus()

    def _refrescar(self):
        for w in self.contenedor.winfo_children():
            w.destroy()
        try:
            categorias = listar_categorias()
        except ErrorBD:
            error(MENSAJE_BD)
            return
        for c in categorias:
            fila = ctk.CTkFrame(self.contenedor, fg_color="transparent")
            fila.pack(fill="x", pady=3)
            ctk.CTkLabel(fila, text=c.nombre, text_color=theme.TEXTO,
                         font=theme.fuente(14), anchor="w",
                         ).pack(side="left", expand=True, fill="x")
            boton_secundario(fila, "Renombrar", lambda c=c: self._renombrar(c),
                             width=90).pack(side="left", padx=4)
            boton_secundario(fila, "Eliminar", lambda c=c: self._eliminar(c),
                             width=80).pack(side="left")

    def _hacer(self, accion):
        """Ejecuta una acción del servicio mostrando los errores al usuario."""
        try:
            accion()
        except ValueError as e:
            error(str(e))
            return
        except ErrorBD:
            error(MENSAJE_BD)
            return
        self._refrescar()
        self.on_cambio()

    def _agregar(self):
        texto = self.nueva.get()
        self._hacer(lambda: crear_categoria(texto))
        self.nueva.delete(0, "end")

    def _renombrar(self, categoria):
        nuevo = ctk.CTkInputDialog(text="Nuevo nombre:", title="Renombrar categoría").get_input()
        if nuevo is None:
            return
        self._hacer(lambda: renombrar_categoria(categoria.id, nuevo))

    def _eliminar(self, categoria):
        if confirmar(f"¿Eliminar la categoría «{categoria.nombre}»?"):
            self._hacer(lambda: eliminar_categoria(categoria.id))
