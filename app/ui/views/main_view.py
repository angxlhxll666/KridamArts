import customtkinter as ctk

from app.services.auth_service import sesion
from app.services.carrito import Carrito
from app.ui import theme
from app.ui.components.sidebar import Sidebar
from app.ui.components.widgets import error, titulo
from app.ui.views.estadisticas_view import EstadisticasView
from app.ui.views.productos_view import ProductosView
from app.ui.views.recibo_view import ReciboView
from app.ui.views.transacciones_view import TransaccionesView
from app.ui.views.vender_view import VenderView

# (clave de vista, texto, detalle). Las claves coinciden con PERMISOS de auth_service.
MENU = [
    ("vender", "Vender", "Registrar una venta"),
    ("productos", "Productos", "Catálogo e inventario"),
    ("transacciones", "Transacciones", "Historial y corte de caja"),
    ("estadisticas", "Estadísticas", "Resumen de ventas"),
]

VISTAS = {
    "vender": VenderView,
    "productos": ProductosView,
    "recibo": ReciboView,
    "transacciones": TransaccionesView,
    "estadisticas": EstadisticasView,
}


class MainView(ctk.CTkFrame):
    """Sistema: barra lateral + área de contenido. Aquí vive el carrito de la sesión."""

    def __init__(self, master, on_cerrar_sesion):
        super().__init__(master, fg_color=theme.FONDO, corner_radius=0)
        self.carrito = Carrito()
        self.grid_columnconfigure(1, weight=1)
        self.grid_rowconfigure(0, weight=1)

        opciones = [(k, n) for k, n, _ in MENU if sesion.puede_ver(k)]
        self.sidebar = Sidebar(
            self, opciones, on_seleccionar=self.navegar,
            on_inicio=self.mostrar_inicio, on_cerrar_sesion=on_cerrar_sesion,
            usuario=sesion.usuario)
        self.sidebar.grid(row=0, column=0, sticky="nsew")

        self.contenido = ctk.CTkFrame(self, fg_color=theme.FONDO, corner_radius=0)
        self.contenido.grid(row=0, column=1, sticky="nsew", padx=30, pady=26)

        self.mostrar_inicio()

    def _limpiar(self):
        for widget in self.contenido.winfo_children():
            widget.destroy()

    def mostrar_inicio(self):
        """Menú principal (HU01): solo los botones que el rol puede usar."""
        self.sidebar.marcar(None)
        self._limpiar()
        titulo(self.contenido, "Menú principal").pack(fill="x")

        cuadricula = ctk.CTkFrame(self.contenido, fg_color="transparent")
        cuadricula.pack(fill="both", expand=True, pady=(20, 0))
        cuadricula.grid_columnconfigure((0, 1), weight=1, uniform="col")

        permitidas = [m for m in MENU if sesion.puede_ver(m[0])]
        for i, (clave, nombre, detalle) in enumerate(permitidas):
            cuadricula.grid_rowconfigure(i // 2, weight=1, uniform="fila")
            ctk.CTkButton(
                cuadricula, text=f"{nombre}\n{detalle}", height=110,
                corner_radius=12, fg_color=theme.BLANCO,
                hover_color=theme.VINO_CLARO, text_color=theme.VINO,
                border_width=1, border_color=theme.BORDE,
                font=theme.fuente(20, bold=True),
                command=lambda k=clave: self.navegar(k),
            ).grid(row=i // 2, column=i % 2, padx=8, pady=8, sticky="nsew")

    def navegar(self, clave, **datos):
        """Abre una vista. `datos` se pasa a la vista (por ejemplo venta=...)."""
        if not sesion.puede_ver(clave):
            error("Tu rol no tiene permiso para abrir esta pantalla.")
            return
        marcada = datos.get("volver") or ("vender" if clave == "recibo" else clave)
        self.sidebar.marcar(marcada)
        self._limpiar()
        VISTAS[clave](self.contenido, self, **datos).pack(fill="both", expand=True)
