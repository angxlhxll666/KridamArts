from datetime import date, datetime
from tkinter import filedialog

import customtkinter as ctk

from app.services.exportar import exportar_csv
from app.services.reporte_service import (
    COLUMNAS_DETALLE_VENTAS, COLUMNAS_INVENTARIO, COLUMNAS_MAS_VENDIDOS,
    COLUMNAS_VENTAS, corte_de_caja, detalle_de_ventas, listar_ventas, productos_mas_vendidos, reporte_inventario,
)
from app.services.venta_service import obtener_venta
from app.ui import theme
from app.ui.components.widgets import (
    MENSAJE_BD, ErrorBD, aviso, boton_primario, boton_secundario, dinero, entrada,
    error, tarjeta, titulo,
)

COLUMNAS = ("Recibo", "Fecha y hora", "Vendedor", "Art.", "Total", "Pago", "")


def _fecha(texto: str) -> date:
    try:
        return datetime.strptime(texto.strip(), "%Y-%m-%d").date()
    except ValueError:
        raise ValueError("Escribe la fecha como AAAA-MM-DD, por ejemplo 2026-11-30.") from None


def texto_corte(c: dict) -> str:
    return "\n".join([
        "KridamArts - Corte de caja",
        f"Fecha: {c['fecha']:%d/%m/%Y}",
        "-" * 32,
        f"Ventas completadas: {c['ventas']}",
        f"Efectivo: {dinero(c['efectivo'])}",
        f"Transferencia: {dinero(c['transferencia'])}",
        f"Tarjeta: {dinero(c['tarjeta'])}",
        f"TOTAL: {dinero(c['total'])}",
    ])


class TransaccionesView(ctk.CTkFrame):
    """Transacciones (HU12, HU14): historial de ventas por fecha y corte de caja."""

    def __init__(self, master, app):
        super().__init__(master, fg_color="transparent")
        self.app = app
        self.corte = None
        hoy = date.today().isoformat()

        titulo(self, "Transacciones").pack(fill="x")
        cuerpo = ctk.CTkFrame(self, fg_color="transparent")
        cuerpo.pack(fill="both", expand=True, pady=(12, 0))
        cuerpo.grid_columnconfigure(0, weight=1)
        cuerpo.grid_rowconfigure(0, weight=1)

        # ---- historial
        izq = tarjeta(cuerpo)
        izq.grid(row=0, column=0, sticky="nsew", padx=(0, 12))
        filtros = ctk.CTkFrame(izq, fg_color="transparent")
        filtros.pack(fill="x", padx=14, pady=(14, 8))
        self.desde = self._filtro(filtros, "Desde", hoy)
        self.hasta = self._filtro(filtros, "Hasta", hoy)
        boton_primario(filtros, "Filtrar", self.cargar_ventas, width=90).pack(
            side="left", pady=(18, 0))

        ctk.CTkLabel(izq, text="Historial de ventas", text_color=theme.TEXTO,
                     font=theme.fuente(16, bold=True), anchor="w",
                     ).pack(fill="x", padx=14)
        self.tabla = ctk.CTkScrollableFrame(izq, fg_color="transparent")
        self.tabla.pack(fill="both", expand=True, padx=8, pady=(4, 10))
        self.tabla.grid_columnconfigure(1, weight=1)

        # ---- corte de caja
        der = tarjeta(cuerpo, width=290)
        der.grid(row=0, column=1, sticky="ns")
        der.pack_propagate(False)
        ctk.CTkLabel(der, text="Corte de caja", text_color=theme.TEXTO,
                     font=theme.fuente(16, bold=True), anchor="w",
                     ).pack(fill="x", padx=16, pady=(16, 4))
        ctk.CTkLabel(der, text="Fecha", text_color=theme.TEXTO_SUAVE,
                     font=theme.fuente(12), anchor="w").pack(fill="x", padx=16)
        self.fecha_corte = entrada(der, "AAAA-MM-DD")
        self.fecha_corte.insert(0, hoy)
        self.fecha_corte.pack(fill="x", padx=16, pady=(2, 10))

        self.lbl_corte = {}
        for clave, texto in (("ventas", "Ventas completadas"), ("efectivo", "Efectivo"),
                             ("transferencia", "Transferencia"),
                             ("tarjeta", "Tarjeta"), ("total", "Total del día")):
            fila = ctk.CTkFrame(der, fg_color="transparent")
            fila.pack(fill="x", padx=16, pady=3)
            ctk.CTkLabel(fila, text=texto, text_color=theme.TEXTO,
                         font=theme.fuente(13)).pack(side="left")
            self.lbl_corte[clave] = ctk.CTkLabel(
                fila, text="—", text_color=theme.TEXTO, font=theme.fuente(14, bold=True))
            self.lbl_corte[clave].pack(side="right")

        boton_primario(der, "Realizar corte de caja", self.hacer_corte).pack(
            fill="x", padx=16, pady=(14, 6))
        boton_secundario(der, "Guardar corte (.txt)", self.guardar_corte).pack(
            fill="x", padx=16)

        ctk.CTkLabel(der, text="Reportes (.csv)", text_color=theme.TEXTO,
                     font=theme.fuente(16, bold=True), anchor="w",
                     ).pack(fill="x", padx=16, pady=(18, 4))
        boton_secundario(der, "Historial de ventas", self.exportar_historial).pack(
            fill="x", padx=16, pady=(0, 6))
        boton_secundario(der, "Detalle de ventas", self.exportar_detalle).pack(
            fill="x", padx=16, pady=(0, 6))
        boton_secundario(der, "Inventario actual", self.exportar_inventario).pack(
            fill="x", padx=16, pady=(0, 6))
        boton_secundario(der, "Productos más vendidos", self.exportar_mas_vendidos).pack(
            fill="x", padx=16)

        self.cargar_ventas()
        self.hacer_corte()

    def _filtro(self, padre, etiqueta, valor):
        col = ctk.CTkFrame(padre, fg_color="transparent")
        col.pack(side="left", padx=(0, 8))
        ctk.CTkLabel(col, text=etiqueta, text_color=theme.TEXTO_SUAVE,
                     font=theme.fuente(12), anchor="w").pack(fill="x")
        caja = entrada(col, "AAAA-MM-DD", width=120)
        caja.insert(0, valor)
        caja.pack()
        return caja

    # ----------------------------------------------------------- historial
    def cargar_ventas(self):
        try:
            ventas = listar_ventas(_fecha(self.desde.get()), _fecha(self.hasta.get()))
        except ValueError as e:
            error(str(e))
            return
        except ErrorBD:
            error(MENSAJE_BD)
            return

        for w in self.tabla.winfo_children():
            w.destroy()
        for col, texto in enumerate(COLUMNAS):
            ctk.CTkLabel(self.tabla, text=texto, text_color=theme.TEXTO_SUAVE,
                         font=theme.fuente(12), anchor="w",
                         ).grid(row=0, column=col, sticky="w", padx=6, pady=(0, 4))
        for i, v in enumerate(ventas, start=1):
            anulada = v["estado"] != "Completada"
            color = theme.ERROR if anulada else theme.TEXTO
            pago = f"{v['metodo_pago']} (Anulada)" if anulada else v["metodo_pago"]
            celdas = (f"{v['id_venta']:06d}", f"{v['fecha']:%d/%m/%Y %H:%M}",
                      v["vendedor"], str(v["articulos"]), dinero(v["total"]), pago)
            for col, texto in enumerate(celdas):
                ctk.CTkLabel(self.tabla, text=texto, text_color=color,
                             font=theme.fuente(13), anchor="w",
                             ).grid(row=i, column=col, sticky="w", padx=6, pady=3)
            boton_secundario(self.tabla, "Ver", lambda id_=v["id_venta"]: self.ver(id_),
                             width=60, height=32).grid(row=i, column=len(celdas), padx=6)
        if not ventas:
            ctk.CTkLabel(self.tabla, text="No hay ventas en ese rango de fechas.",
                         text_color=theme.TEXTO_SUAVE, font=theme.fuente(13),
                         ).grid(row=1, column=0, columnspan=len(COLUMNAS), pady=20)

    def ver(self, id_venta):
        try:
            venta = obtener_venta(id_venta)
        except ErrorBD:
            error(MENSAJE_BD)
            return
        if venta is None:
            error("No se encontró la venta.")
            return
        self.app.navegar("recibo", venta=venta, volver="transacciones")

    # ------------------------------------------------------- corte de caja
    def hacer_corte(self):
        try:
            self.corte = corte_de_caja(_fecha(self.fecha_corte.get()))
        except ValueError as e:
            error(str(e))
            return
        except ErrorBD:
            error(MENSAJE_BD)
            return
        c = self.corte
        self.lbl_corte["ventas"].configure(text=str(c["ventas"]))
        for clave in ("efectivo", "transferencia", "tarjeta", "total"):
            self.lbl_corte[clave].configure(text=dinero(c[clave]))

    def guardar_corte(self):
        if self.corte is None:
            error("Primero realiza el corte de caja.")
            return
        ruta = filedialog.asksaveasfilename(
            title="Guardar corte de caja", defaultextension=".txt",
            initialfile=f"corte_{self.corte['fecha']:%Y-%m-%d}.txt",
            filetypes=[("Texto", "*.txt")])
        if not ruta:
            return
        try:
            with open(ruta, "w", encoding="utf-8") as f:
                f.write(texto_corte(self.corte))
        except OSError:
            error("No se pudo guardar el archivo.")
            return
        aviso("Corte guardado.")

    def _exportar(self, nombre, columnas, obtener):
        try:
            filas = obtener()
        except ValueError as e:
            error(str(e))
            return
        except ErrorBD:
            error(MENSAJE_BD)
            return
        ruta = filedialog.asksaveasfilename(
            title="Guardar reporte", defaultextension=".csv",
            initialfile=f"{nombre}_{date.today():%Y-%m-%d}.csv",
            filetypes=[("CSV (Excel)", "*.csv")])
        if not ruta:
            return
        try:
            exportar_csv(ruta, columnas, filas)
        except OSError:
            error("No se pudo guardar el archivo.")
            return
        aviso(f"Reporte guardado ({len(filas)} filas).")

    def _rango(self):
        return _fecha(self.desde.get()), _fecha(self.hasta.get())

    def exportar_historial(self):
        self._exportar("historial_ventas", COLUMNAS_VENTAS,
                       lambda: listar_ventas(*self._rango()))

    def exportar_detalle(self):
        self._exportar("detalle_ventas", COLUMNAS_DETALLE_VENTAS,
                       lambda: detalle_de_ventas(*self._rango()))

    def exportar_inventario(self):
        self._exportar("inventario", COLUMNAS_INVENTARIO, reporte_inventario)

    def exportar_mas_vendidos(self):
        self._exportar("mas_vendidos", COLUMNAS_MAS_VENDIDOS,
                       lambda: productos_mas_vendidos(*self._rango()))
