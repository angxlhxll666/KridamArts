import customtkinter as ctk

from app.services.reporte_service import resumen_ventas, ventas_por_dia
from app.ui import theme
from app.ui.components.widgets import MENSAJE_BD, ErrorBD, dinero, error, tarjeta, titulo

PERIODOS = (("hoy", "Hoy"), ("ayer", "Ayer"),
            ("semana", "Esta semana"), ("mes", "Este mes"))


class EstadisticasView(ctk.CTkFrame):
    """Estadísticas (HU13): ventas de hoy, ayer, semana y mes, y gráfica de 7 días."""

    def __init__(self, master, app):
        super().__init__(master, fg_color="transparent")
        self.datos = []

        titulo(self, "Estadísticas").pack(fill="x")

        fila = ctk.CTkFrame(self, fg_color="transparent")
        fila.pack(fill="x", pady=(12, 12))
        fila.grid_columnconfigure((0, 1, 2, 3), weight=1, uniform="p")
        self.lbl_total, self.lbl_n = {}, {}
        for col, (clave, texto) in enumerate(PERIODOS):
            card = tarjeta(fila)
            card.grid(row=0, column=col, sticky="nsew", padx=6)
            ctk.CTkLabel(card, text=texto, text_color=theme.TEXTO_SUAVE,
                         font=theme.fuente(12), anchor="w",
                         ).pack(fill="x", padx=14, pady=(12, 0))
            self.lbl_total[clave] = ctk.CTkLabel(
                card, text="—", text_color=theme.TEXTO, font=theme.fuente(22, bold=True),
                anchor="w")
            self.lbl_total[clave].pack(fill="x", padx=14)
            self.lbl_n[clave] = ctk.CTkLabel(
                card, text="", text_color=theme.TEXTO_SUAVE, font=theme.fuente(12),
                anchor="w")
            self.lbl_n[clave].pack(fill="x", padx=14, pady=(0, 12))

        grafica = tarjeta(self)
        grafica.pack(fill="both", expand=True)
        ctk.CTkLabel(grafica, text="Ventas de los últimos 7 días",
                     text_color=theme.TEXTO, font=theme.fuente(16, bold=True),
                     anchor="w").pack(fill="x", padx=16, pady=(14, 0))
        self.canvas = ctk.CTkCanvas(grafica, bg=theme.BLANCO, highlightthickness=0)
        self.canvas.pack(fill="both", expand=True, padx=16, pady=(0, 14))
        self.canvas.bind("<Configure>", lambda e: self._dibujar())

        self.cargar()

    def cargar(self):
        try:
            resumen = resumen_ventas()
            self.datos = ventas_por_dia(7)
        except ErrorBD:
            error(MENSAJE_BD)
            return
        for clave, _ in PERIODOS:
            n, total = resumen[clave]
            self.lbl_total[clave].configure(text=dinero(total))
            self.lbl_n[clave].configure(text=f"{n} venta{'s' if n != 1 else ''}")
        self._dibujar()

    def _dibujar(self):
        c = self.canvas
        c.delete("all")
        ancho, alto = c.winfo_width(), c.winfo_height()
        if not self.datos or ancho < 60 or alto < 80:
            return
        maximo = max(float(t) for _, t in self.datos) or 1.0
        base, techo = alto - 26, 26
        paso = ancho / len(self.datos)
        for i, (dia, total) in enumerate(self.datos):
            x0, x1 = i * paso + paso * 0.2, (i + 1) * paso - paso * 0.2
            y0 = base - (base - techo) * float(total) / maximo
            c.create_rectangle(x0, y0, x1, base, fill=theme.VINO, outline="")
            c.create_text((x0 + x1) / 2, y0 - 10, text=f"${float(total):,.0f}",
                          fill=theme.TEXTO, font=(theme.FUENTE, 10))
            c.create_text((x0 + x1) / 2, alto - 10, text=f"{dia:%d/%m}",
                          fill=theme.TEXTO_SUAVE, font=(theme.FUENTE, 10))
