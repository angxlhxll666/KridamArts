import customtkinter as ctk

from app.ui import theme


class Sidebar(ctk.CTkFrame):
    """Barra lateral con el menú. Es la misma en todas las pantallas."""

    OPCIONES = ["Vender", "Productos", "Transacciones", "Estadísticas"]

    def __init__(self, master, on_seleccionar, on_inicio, on_cerrar_sesion):
        super().__init__(master, width=210, corner_radius=0, fg_color=theme.VINO)
        self.pack_propagate(False)
        self.on_seleccionar = on_seleccionar
        self.botones = {}

        marca = ctk.CTkLabel(
            self, text="KridamArts", text_color=theme.BLANCO,
            font=theme.fuente(20, bold=True), anchor="w", cursor="hand2",
        )
        marca.pack(fill="x", padx=22, pady=(24, 18))
        marca.bind("<Button-1>", lambda e: on_inicio())

        for nombre in self.OPCIONES:
            boton = ctk.CTkButton(
                self, text=nombre, anchor="w", height=44, corner_radius=8,
                fg_color="transparent", hover_color=theme.VINO_OSCURO,
                text_color=theme.VINO_CLARO, font=theme.fuente(14),
                command=lambda n=nombre: self.on_seleccionar(n),
            )
            boton.pack(fill="x", padx=14, pady=3)
            self.botones[nombre] = boton

        ctk.CTkButton(
            self, text="Cerrar sesión", anchor="w", height=44, corner_radius=8,
            fg_color="transparent", hover_color=theme.VINO_OSCURO,
            text_color=theme.VINO_CLARO, font=theme.fuente(14),
            command=on_cerrar_sesion,
        ).pack(side="bottom", fill="x", padx=14, pady=(0, 20))

    def marcar(self, activa):
        """Resalta la opción activa (None = ninguna)."""
        for nombre, boton in self.botones.items():
            if nombre == activa:
                boton.configure(fg_color=theme.VINO_OSCURO, text_color=theme.BLANCO,
                                font=theme.fuente(14, bold=True))
            else:
                boton.configure(fg_color="transparent", text_color=theme.VINO_CLARO,
                                font=theme.fuente(14))