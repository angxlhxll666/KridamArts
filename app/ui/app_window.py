import customtkinter as ctk

from app.services.auth_service import sesion
from app.ui import theme
from app.ui.views.login_view import LoginView
from app.ui.views.main_view import MainView


class App(ctk.CTk):
    """Ventana principal. Muestra una vista a la vez (login o sistema)."""

    def __init__(self):
        super().__init__()
        self.title("KridamArts - Punto de venta")
        self.geometry("1100x700")
        self.minsize(1000, 660)
        self.configure(fg_color=theme.FONDO)

        self._vista_actual = None
        self.mostrar_login()

    def _cambiar_vista(self, vista):
        if self._vista_actual is not None:
            self._vista_actual.destroy()
        self._vista_actual = vista
        vista.pack(fill="both", expand=True)

    def mostrar_login(self):
        sesion.cerrar()
        self._cambiar_vista(LoginView(self, on_entrar=self.mostrar_principal))

    def mostrar_principal(self):
        self._cambiar_vista(MainView(self, on_cerrar_sesion=self.mostrar_login))
