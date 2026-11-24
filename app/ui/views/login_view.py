import customtkinter as ctk

from app.ui import theme


class LoginView(ctk.CTkFrame):
    """Pantalla de inicio de sesión (HU01). Solo diseño, sin validación."""

    def __init__(self, master, on_entrar):
        super().__init__(master, fg_color=theme.FONDO, corner_radius=0)
        self.on_entrar = on_entrar

        self.grid_columnconfigure(1, weight=1)
        self.grid_rowconfigure(0, weight=1)

        # Panel izquierdo (vino)
        panel = ctk.CTkFrame(self, width=440, corner_radius=0, fg_color=theme.VINO)
        panel.grid(row=0, column=0, sticky="nsew")
        panel.grid_propagate(False)
        ctk.CTkLabel(
            panel, text="KridamArts", text_color=theme.BLANCO,
            font=theme.fuente(36, bold=True),
        ).place(relx=0.5, rely=0.44, anchor="center")
        ctk.CTkLabel(
            panel, text="Punto de venta para artesanías.",
            text_color=theme.VINO_CLARO, font=theme.fuente(16),
        ).place(relx=0.5, rely=0.52, anchor="center")

        # Zona derecha con la tarjeta de login
        zona = ctk.CTkFrame(self, fg_color=theme.FONDO, corner_radius=0)
        zona.grid(row=0, column=1, sticky="nsew")

        tarjeta = ctk.CTkFrame(
            zona, fg_color=theme.BLANCO, corner_radius=12,
            border_width=1, border_color=theme.BORDE,
        )
        tarjeta.place(relx=0.5, rely=0.5, anchor="center")

        ctk.CTkLabel(
            tarjeta, text="Iniciar sesión", text_color=theme.TEXTO,
            font=theme.fuente(24, bold=True),
        ).pack(anchor="w", padx=28, pady=(28, 12))

        self.usuario = self._campo(tarjeta, "Usuario", "usuario")
        self.password = self._campo(tarjeta, "Contraseña", "contraseña", oculto=True)

        ctk.CTkButton(
            tarjeta, text="Entrar", height=44, corner_radius=8,
            fg_color=theme.CAFE, hover_color=theme.CAFE_HOVER,
            text_color=theme.BLANCO, font=theme.fuente(14, bold=True),
            command=self.on_entrar,
        ).pack(fill="x", padx=28, pady=(8, 28))

    def _campo(self, padre, etiqueta, placeholder, oculto=False):
        ctk.CTkLabel(
            padre, text=etiqueta, text_color=theme.TEXTO_SUAVE,
            font=theme.fuente(12),
        ).pack(anchor="w", padx=28, pady=(8, 2))
        entrada = ctk.CTkEntry(
            padre, width=304, height=44, corner_radius=8,
            placeholder_text=placeholder, show="•" if oculto else "",
            fg_color=theme.BLANCO, border_color=theme.BORDE_CAMPO,
            text_color=theme.TEXTO, font=theme.fuente(14),
        )
        entrada.pack(padx=28)
        return entrada