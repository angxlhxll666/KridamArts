import customtkinter as ctk

from app.ui import theme


class Sidebar(ctk.CTkFrame):
    """Barra lateral con el menú. Solo muestra lo que el rol puede abrir.

    opciones: lista de (clave_de_vista, texto) en el orden en que se muestran.
    """

    def __init__(self, master, opciones, on_seleccionar, on_inicio,
                 on_cerrar_sesion, usuario=None):
        super().__init__(master, width=210, corner_radius=0, fg_color=theme.VINO)
        self.pack_propagate(False)
        self.botones = {}

        marca = ctk.CTkLabel(
            self, text="KridamArts", text_color=theme.BLANCO,
            font=theme.fuente(20, bold=True), anchor="w", cursor="hand2")
        marca.pack(fill="x", padx=22, pady=(24, 18))
        marca.bind("<Button-1>", lambda e: on_inicio())

        for clave, texto in opciones:
            boton = ctk.CTkButton(
                self, text=texto, anchor="w", height=44, corner_radius=8,
                fg_color="transparent", hover_color=theme.VINO_OSCURO,
                text_color=theme.VINO_CLARO, font=theme.fuente(14),
                command=lambda k=clave: on_seleccionar(k))
            boton.pack(fill="x", padx=14, pady=3)
            self.botones[clave] = boton

        # Pie: se empaca de abajo hacia arriba (primero el botón, luego el usuario)
        ctk.CTkButton(
            self, text="Cerrar sesión", anchor="w", height=44, corner_radius=8,
            fg_color="transparent", hover_color=theme.VINO_OSCURO,
            text_color=theme.VINO_CLARO, font=theme.fuente(14),
            command=on_cerrar_sesion,
        ).pack(side="bottom", fill="x", padx=14, pady=(0, 20))
        if usuario is not None:
            nombre = usuario.nombre_completo or usuario.nombre_usuario
            ctk.CTkLabel(
                self, text=f"{nombre}\n{usuario.rol}", text_color=theme.VINO_CLARO,
                font=theme.fuente(12), anchor="w", justify="left",
            ).pack(side="bottom", fill="x", padx=22, pady=(0, 8))

    def marcar(self, activa):
        """Resalta la opción activa (None = ninguna)."""
        for clave, boton in self.botones.items():
            if clave == activa:
                boton.configure(fg_color=theme.VINO_OSCURO, text_color=theme.BLANCO,
                                font=theme.fuente(14, bold=True))
            else:
                boton.configure(fg_color="transparent", text_color=theme.VINO_CLARO,
                                font=theme.fuente(14))
