import customtkinter as ctk

from app.ui import theme
from app.ui.components.sidebar import Sidebar
from app.ui.views.productos_view import ProductosView


class MainView(ctk.CTkFrame):
    """Pantalla principal: barra lateral + área de contenido."""

    # Vistas ya construidas. Aquí se irán sumando las demás
    # (Vender, Transacciones, Estadísticas) conforme se hagan.
    SECCIONES = {"Productos": ProductosView}

    def __init__(self, master, on_cerrar_sesion):
        super().__init__(master, fg_color=theme.FONDO, corner_radius=0)
        self.grid_columnconfigure(1, weight=1)
        self.grid_rowconfigure(0, weight=1)

        self.sidebar = Sidebar(
            self,
            on_seleccionar=self.mostrar_seccion,
            on_inicio=self.mostrar_inicio,
            on_cerrar_sesion=on_cerrar_sesion,
        )
        self.sidebar.grid(row=0, column=0, sticky="nsew")

        self.contenido = ctk.CTkFrame(self, fg_color=theme.FONDO, corner_radius=0)
        self.contenido.grid(row=0, column=1, sticky="nsew", padx=30, pady=26)

        self.mostrar_inicio()

    def _limpiar(self):
        for widget in self.contenido.winfo_children():
            widget.destroy()

    def _titulo(self, texto):
        ctk.CTkLabel(
            self.contenido, text=texto, text_color=theme.TEXTO,
            font=theme.fuente(24, bold=True), anchor="w",
        ).pack(fill="x")

    def mostrar_inicio(self):
        """Menú principal con los cuatro botones (HU01)."""
        self.sidebar.marcar(None)
        self._limpiar()
        self._titulo("Menú principal")

        cuadricula = ctk.CTkFrame(self.contenido, fg_color="transparent")
        cuadricula.pack(fill="both", expand=True, pady=(20, 0))
        cuadricula.grid_columnconfigure((0, 1), weight=1, uniform="col")
        cuadricula.grid_rowconfigure((0, 1), weight=1, uniform="fila")

        opciones = [
            ("Vender", "Registrar una venta"),
            ("Productos", "Catálogo e inventario"),
            ("Transacciones", "Historial y corte de caja"),
            ("Estadísticas", "Resumen de ventas"),
        ]
        for i, (nombre, detalle) in enumerate(opciones):
            ctk.CTkButton(
                cuadricula, text=f"{nombre}\n{detalle}", height=110,
                corner_radius=12, fg_color=theme.BLANCO,
                hover_color=theme.VINO_CLARO, text_color=theme.VINO,
                border_width=1, border_color=theme.BORDE,
                font=theme.fuente(20, bold=True),
                command=lambda n=nombre: self.mostrar_seccion(n),
            ).grid(row=i // 2, column=i % 2, padx=8, pady=8, sticky="nsew")

    def mostrar_seccion(self, nombre):
        """Carga la vista de la sección. Si aún no existe, muestra un aviso."""
        self.sidebar.marcar(nombre)
        self._limpiar()

        vista = self.SECCIONES.get(nombre)
        if vista:
            vista(self.contenido).pack(fill="both", expand=True)
            return

        self._titulo(nombre)
        ctk.CTkLabel(
            self.contenido, text=f"Pantalla de {nombre} (en construcción)",
            text_color=theme.TEXTO_SUAVE, font=theme.fuente(16),
        ).pack(pady=40)