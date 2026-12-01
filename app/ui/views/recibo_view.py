from tkinter import filedialog

import customtkinter as ctk

from app.models.venta import METODO_EFECTIVO
from app.ui import theme
from app.ui.components.imagenes import CARPETA_IMAGENES, imagen
from app.ui.components.widgets import (
    boton_primario, boton_secundario, dinero, error, tarjeta, titulo,
)


def texto_recibo(venta) -> str:
    """Recibo en texto plano (para guardarlo en un archivo)."""
    lineas = [
        "KridamArts",
        f"Recibo No. {venta.folio}",
        f"Fecha: {venta.fecha:%d/%m/%Y %H:%M}",
        f"Atendió: {venta.vendedor}",
        "-" * 40,
    ]
    for d in venta.detalles:
        lineas.append(f"{d.cantidad} x {d.nombre}")
        lineas.append(f"      {dinero(d.precio_unitario)} c/u      {dinero(d.subtotal)}")
    lineas += ["-" * 40, f"TOTAL: {dinero(venta.total)}", f"Pago: {venta.metodo_pago}"]
    if venta.metodo_pago == METODO_EFECTIVO:
        lineas += [f"Recibido: {dinero(venta.monto_recibido)}",
                   f"Cambio: {dinero(venta.cambio)}"]
    lineas += ["", "Gracias por su compra"]
    return "\n".join(lineas)


class ReciboView(ctk.CTkFrame):
    """Recibo digital (HU11): logotipo, número, fecha y hora, desglose y total."""

    def __init__(self, master, app, venta, volver=None):
        super().__init__(master, fg_color="transparent")
        self.venta = venta

        titulo(self, "Recibo").pack(fill="x")
        zona = ctk.CTkScrollableFrame(self, fg_color="transparent")
        zona.pack(fill="both", expand=True, pady=(12, 0))

        card = tarjeta(zona)
        card.pack(pady=(0, 12))
        interior = ctk.CTkFrame(card, fg_color="transparent", width=340)
        interior.pack(padx=24, pady=20)

        logo = "logo.png" if (CARPETA_IMAGENES / "logo.png").is_file() else None
        ctk.CTkLabel(interior, text="", image=imagen(logo, (64, 64), "Logo"),
                     width=64, height=64).pack()
        ctk.CTkLabel(interior, text="KridamArts", text_color=theme.TEXTO,
                     font=theme.fuente(16, bold=True)).pack(pady=(6, 0))
        ctk.CTkLabel(interior, text=f"Recibo No. {venta.folio}",
                     text_color=theme.TEXTO_SUAVE, font=theme.fuente(12)).pack()
        ctk.CTkLabel(interior, text=f"{venta.fecha:%d/%m/%Y %H:%M}  ·  Atendió: {venta.vendedor}",
                     text_color=theme.TEXTO_SUAVE, font=theme.fuente(12)).pack(pady=(0, 10))

        tabla = ctk.CTkFrame(interior, fg_color="transparent")
        tabla.pack(fill="x")
        tabla.grid_columnconfigure(1, weight=1)
        for col, texto in enumerate(("Cant.", "Producto", "Importe")):
            ctk.CTkLabel(tabla, text=texto, text_color=theme.TEXTO_SUAVE,
                         font=theme.fuente(12), anchor="w",
                         ).grid(row=0, column=col, sticky="w", padx=4)
        for i, d in enumerate(venta.detalles, start=1):
            ctk.CTkLabel(tabla, text=str(d.cantidad), text_color=theme.TEXTO,
                         font=theme.fuente(13), anchor="w",
                         ).grid(row=i, column=0, sticky="w", padx=4, pady=2)
            ctk.CTkLabel(tabla, text=f"{d.nombre}\n{dinero(d.precio_unitario)} c/u",
                         text_color=theme.TEXTO, font=theme.fuente(13), anchor="w",
                         justify="left", wraplength=180,
                         ).grid(row=i, column=1, sticky="w", padx=4, pady=2)
            ctk.CTkLabel(tabla, text=dinero(d.subtotal), text_color=theme.TEXTO,
                         font=theme.fuente(13), anchor="e",
                         ).grid(row=i, column=2, sticky="e", padx=4, pady=2)

        fila_total = ctk.CTkFrame(interior, fg_color="transparent")
        fila_total.pack(fill="x", pady=(12, 0))
        ctk.CTkLabel(fila_total, text="Total", text_color=theme.TEXTO,
                     font=theme.fuente(16, bold=True)).pack(side="left")
        ctk.CTkLabel(fila_total, text=dinero(venta.total), text_color=theme.TEXTO,
                     font=theme.fuente(24, bold=True)).pack(side="right")

        pago = f"Pago: {venta.metodo_pago}"
        if venta.metodo_pago == METODO_EFECTIVO:
            pago += f"  ·  Recibido {dinero(venta.monto_recibido)}  ·  Cambio {dinero(venta.cambio)}"
        ctk.CTkLabel(interior, text=pago, text_color=theme.TEXTO_SUAVE,
                     font=theme.fuente(12), wraplength=320).pack(pady=(6, 0))
        ctk.CTkLabel(interior, text="Gracias por su compra", text_color=theme.TEXTO_SUAVE,
                     font=theme.fuente(12)).pack(pady=(10, 0))

        botones = ctk.CTkFrame(zona, fg_color="transparent")
        botones.pack()
        boton_secundario(botones, "Guardar recibo (.txt)", self.guardar).pack(
            side="left", padx=6)
        if volver:
            boton_primario(botones, "Volver", lambda: app.navegar(volver)).pack(
                side="left", padx=6)
        else:
            boton_primario(botones, "Nueva venta", lambda: app.navegar("vender")).pack(
                side="left", padx=6)

    def guardar(self):
        ruta = filedialog.asksaveasfilename(
            title="Guardar recibo", defaultextension=".txt",
            initialfile=f"recibo_{self.venta.folio}.txt",
            filetypes=[("Texto", "*.txt")])
        if not ruta:
            return
        try:
            with open(ruta, "w", encoding="utf-8") as f:
                f.write(texto_recibo(self.venta))
        except OSError:
            error("No se pudo guardar el archivo.")
