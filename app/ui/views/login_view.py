import customtkinter as ctk

from app.services.auth_service import sesion
from app.ui import theme
from app.ui.components.imagenes import CARPETA_IMAGENES, imagen
from app.ui.components.widgets import (
    MENSAJE_BD, ErrorBD, boton_primario, entrada, tarjeta,
)


class LoginView(ctk.CTkFrame):
    """Inicio de sesión (HU01). Valida contra la base de datos."""

    def __init__(self, master, on_entrar):
        super().__init__(master, fg_color=theme.FONDO, corner_radius=0)
        self.on_entrar = on_entrar

        self.grid_columnconfigure(1, weight=1)
        self.grid_rowconfigure(0, weight=1)

        # Panel izquierdo (vino)
        panel = ctk.CTkFrame(self, width=440, corner_radius=0, fg_color=theme.VINO)
        panel.grid(row=0, column=0, sticky="nsew")
        panel.grid_propagate(False)
        if (CARPETA_IMAGENES / "logo.png").is_file():
            marco = ctk.CTkFrame(panel, fg_color=theme.BLANCO, corner_radius=12)
            marco.place(relx=0.5, rely=0.26, anchor="center")
            ctk.CTkLabel(marco, text="", image=imagen("logo.png", (180, 130), "Logo"),
                         width=180, height=130).pack(padx=10, pady=10)
        ctk.CTkLabel(panel, text="KridamArts", text_color=theme.BLANCO,
                     font=theme.fuente(36, bold=True),
                     ).place(relx=0.5, rely=0.46, anchor="center")
        ctk.CTkLabel(panel, text="Punto de venta para artesanías.",
                     text_color=theme.VINO_CLARO, font=theme.fuente(16),
                     ).place(relx=0.5, rely=0.54, anchor="center")

        # Zona derecha con la tarjeta de login
        zona = ctk.CTkFrame(self, fg_color=theme.FONDO, corner_radius=0)
        zona.grid(row=0, column=1, sticky="nsew")
        card = tarjeta(zona)
        card.place(relx=0.5, rely=0.5, anchor="center")

        ctk.CTkLabel(card, text="Iniciar sesión", text_color=theme.TEXTO,
                     font=theme.fuente(24, bold=True),
                     ).pack(anchor="w", padx=28, pady=(28, 12))

        self.usuario = self._campo(card, "Usuario", "usuario")
        self.password = self._campo(card, "Contraseña", "contraseña", oculto=True)

        self.mensaje = ctk.CTkLabel(card, text="", text_color=theme.ERROR,
                                    font=theme.fuente(12), wraplength=304,
                                    justify="left", anchor="w")
        self.mensaje.pack(fill="x", padx=28, pady=(8, 0))

        boton_primario(card, "Entrar", self._entrar).pack(
            fill="x", padx=28, pady=(8, 28))

        for caja in (self.usuario, self.password):
            caja.bind("<Return>", lambda e: self._entrar())
        self.after(200, self.usuario.focus)

    def _campo(self, padre, etiqueta, placeholder, oculto=False):
        ctk.CTkLabel(padre, text=etiqueta, text_color=theme.TEXTO_SUAVE,
                     font=theme.fuente(12),
                     ).pack(anchor="w", padx=28, pady=(8, 2))
        caja = entrada(padre, placeholder, width=304, show="•" if oculto else "")
        caja.pack(padx=28)
        return caja

    def _entrar(self):
        nombre = self.usuario.get().strip()
        clave = self.password.get()
        if not nombre or not clave:
            self.mensaje.configure(text="Escribe tu usuario y tu contraseña.")
            return
        try:
            ok = sesion.iniciar(nombre, clave)
        except ErrorBD:
            self.mensaje.configure(text=MENSAJE_BD)
            return
        if not ok:
            self.mensaje.configure(text="Usuario o contraseña incorrectos.")
            self.password.delete(0, "end")
            return
        self.on_entrar()
