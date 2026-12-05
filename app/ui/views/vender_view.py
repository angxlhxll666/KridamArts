import customtkinter as ctk

from app.models.venta import METODO_EFECTIVO, METODOS_PAGO
from app.services.auth_service import sesion
from app.services.inventario_service import buscar_por_codigo
from app.services.producto_service import listar_productos
from app.services.venta_service import calcular_cambio, cobrar
from app.ui import theme
from app.ui.components.imagenes import imagen
from app.ui.components.widgets import (
    MENSAJE_BD, ErrorBD, boton_primario, boton_secundario, confirmar, dinero,
    entrada, error, lista, tarjeta, titulo,
)


class VenderView(ctk.CTkFrame):
    """Vender (HU07 a HU10): código de barras o selección por foto, carrito y cobro."""

    limite = 15
    _espera = None

    def __init__(self, master, app):
        super().__init__(master, fg_color="transparent")
        self.app = app
        self.carrito = app.carrito

        titulo(self, "Nueva venta").pack(fill="x")
        cuerpo = ctk.CTkFrame(self, fg_color="transparent")
        cuerpo.pack(fill="both", expand=True, pady=(12, 0))
        cuerpo.grid_columnconfigure(0, weight=5, uniform="v")
        cuerpo.grid_columnconfigure(1, weight=4, uniform="v")
        cuerpo.grid_rowconfigure(0, weight=1)
        self._panel_productos(cuerpo)
        self._panel_carrito(cuerpo)

        self.cargar_productos()
        self.refrescar_carrito()
        self.after(200, self.codigo.focus)

    # ------------------------------------------------------------ paneles
    def _panel_productos(self, cuerpo):
        panel = tarjeta(cuerpo)
        panel.grid(row=0, column=0, sticky="nsew", padx=(0, 8))
        interior = ctk.CTkFrame(panel, fg_color="transparent")
        interior.pack(fill="both", expand=True, padx=14, pady=14)

        ctk.CTkLabel(interior, text="Código de barras", text_color=theme.TEXTO,
                     font=theme.fuente(16, bold=True), anchor="w").pack(fill="x")
        fila = ctk.CTkFrame(interior, fg_color="transparent")
        fila.pack(fill="x", pady=(6, 12))
        self.codigo = entrada(fila, "Escanear o escribir código")
        self.codigo.pack(side="left", expand=True, fill="x")
        self.codigo.bind("<Return>", lambda e: self.agregar_por_codigo())
        boton_secundario(fila, "Agregar", self.agregar_por_codigo, width=90).pack(
            side="left", padx=(8, 0))

        ctk.CTkLabel(interior, text="O selecciona por foto", text_color=theme.TEXTO,
                     font=theme.fuente(16, bold=True), anchor="w").pack(fill="x")
        self.buscar = entrada(interior, "Buscar por nombre")
        self.buscar.pack(fill="x", pady=(6, 8))
        self.buscar.bind("<KeyRelease>", lambda e: self._buscar_con_espera())

        self.tiles = ctk.CTkScrollableFrame(interior, fg_color="transparent")
        self.tiles.pack(fill="both", expand=True)
        self.tiles.grid_columnconfigure((0, 1, 2), weight=1, uniform="t")

    def _panel_carrito(self, cuerpo):
        panel = tarjeta(cuerpo)
        panel.grid(row=0, column=1, sticky="nsew", padx=(8, 0))
        interior = ctk.CTkFrame(panel, fg_color="transparent")
        interior.pack(fill="both", expand=True, padx=14, pady=14)

        ctk.CTkLabel(interior, text="Carrito", text_color=theme.TEXTO,
                     font=theme.fuente(16, bold=True), anchor="w").pack(fill="x")
        self.lista_carrito = ctk.CTkScrollableFrame(interior, fg_color="transparent")
        self.lista_carrito.pack(fill="both", expand=True, pady=(6, 8))

        fila_total = ctk.CTkFrame(interior, fg_color="transparent")
        fila_total.pack(fill="x")
        ctk.CTkLabel(fila_total, text="Total", text_color=theme.TEXTO,
                     font=theme.fuente(16, bold=True)).pack(side="left")
        self.lbl_total = ctk.CTkLabel(fila_total, text="$0.00", text_color=theme.TEXTO,
                                      font=theme.fuente(24, bold=True))
        self.lbl_total.pack(side="right")

        ctk.CTkLabel(interior, text="Método de pago", text_color=theme.TEXTO_SUAVE,
                     font=theme.fuente(12), anchor="w").pack(fill="x", pady=(8, 2))
        self.metodo = lista(interior, list(METODOS_PAGO),
                            command=lambda v: self._actualizar_pago())
        self.metodo.pack(fill="x")

        self.recibido = entrada(interior, "Monto recibido")
        self.recibido.pack(fill="x", pady=(8, 0))
        self.recibido.bind("<KeyRelease>", lambda e: self._actualizar_cambio())
        self.lbl_cambio = ctk.CTkLabel(interior, text="", text_color=theme.TEXTO_SUAVE,
                                       font=theme.fuente(13), anchor="w")
        self.lbl_cambio.pack(fill="x", pady=(4, 8))

        botones = ctk.CTkFrame(interior, fg_color="transparent")
        botones.pack(fill="x")
        boton_secundario(botones, "Cancelar", self.cancelar).pack(
            side="left", expand=True, fill="x", padx=(0, 6))
        boton_primario(botones, "Cobrar", self.cobrar).pack(
            side="left", expand=True, fill="x", padx=(6, 0))

    # ----------------------------------------------------------- productos
    def _buscar_con_espera(self):
        if self._espera is not None:
            self.after_cancel(self._espera)
        self._espera = self.after(350, lambda: self.cargar_productos(reiniciar=True))

    def destroy(self):
        if self._espera is not None:
            try:
                self.after_cancel(self._espera)
            except Exception:
                pass
            self._espera = None
        super().destroy()

    def _mostrar_mas(self):
        self.limite += 15
        self.cargar_productos()

    def cargar_productos(self, reiniciar=False):
        self._espera = None
        if reiniciar:
            self.limite = 15
        for w in self.tiles.winfo_children():
            w.destroy()
        try:
            productos = listar_productos(self.buscar.get())
        except ErrorBD:
            error(MENSAJE_BD)
            return
        for i, p in enumerate(productos[:self.limite]):
            nombre = p.nombre if len(p.nombre) <= 18 else p.nombre[:17] + "…"
            estado = "Agotado" if p.agotado else f"Stock: {p.existencias}"
            ctk.CTkButton(
                self.tiles, text=f"{nombre}\n{dinero(p.precio)}\n{estado}",
                image=imagen(p.imagen, (100, 52)), compound="top",
                height=140, width=110, corner_radius=10,
                fg_color=theme.BLANCO, hover_color=theme.VINO_CLARO,
                text_color=theme.TEXTO_SUAVE if p.agotado else theme.TEXTO,
                border_width=1, border_color=theme.BORDE, font=theme.fuente(12),
                command=lambda p=p: self.agregar(p),
            ).grid(row=i // 3, column=i % 3, padx=4, pady=4, sticky="nsew")
        if len(productos) > self.limite:
            boton_secundario(
                self.tiles,
                f"Mostrar más ({self.limite} de {len(productos)})", self._mostrar_mas,
            ).grid(row=self.limite // 3 + 1, column=0, columnspan=3, pady=10)
        if not productos:
            ctk.CTkLabel(self.tiles, text="No hay productos que mostrar.",
                         text_color=theme.TEXTO_SUAVE, font=theme.fuente(13),
                         ).grid(row=0, column=0, columnspan=3, pady=20)

    def agregar(self, producto):
        try:
            self.carrito.agregar(producto, 1)
        except ValueError as e:
            error(str(e))
        self.refrescar_carrito()

    def agregar_por_codigo(self):
        codigo = self.codigo.get().strip()
        if not codigo:
            return
        try:
            producto = buscar_por_codigo(codigo)
        except ErrorBD:
            error(MENSAJE_BD)
            return
        if producto is None:
            error("No existe un producto con ese código de barras.")
        else:
            self.agregar(producto)
        self.codigo.delete(0, "end")
        self.codigo.focus()

    # ------------------------------------------------------------- carrito
    def refrescar_carrito(self):
        for w in self.lista_carrito.winfo_children():
            w.destroy()
        for linea in self.carrito.lineas:
            fila = ctk.CTkFrame(self.lista_carrito, fg_color="transparent")
            fila.pack(fill="x", pady=3)
            ctk.CTkLabel(fila, text=linea.nombre, text_color=theme.TEXTO,
                         font=theme.fuente(13), anchor="w", justify="left",
                         wraplength=130).pack(side="left", expand=True, fill="x")
            self._mini(fila, "✕", lambda l=linea: self._quitar(l)).pack(side="right")
            ctk.CTkLabel(fila, text=dinero(linea.subtotal), text_color=theme.TEXTO,
                         font=theme.fuente(13, bold=True), width=70, anchor="e",
                         ).pack(side="right", padx=4)
            self._mini(fila, "+", lambda l=linea: self._cambiar(l, 1)).pack(side="right")
            ctk.CTkLabel(fila, text=str(linea.cantidad), text_color=theme.TEXTO,
                         font=theme.fuente(13), width=24).pack(side="right")
            self._mini(fila, "−", lambda l=linea: self._cambiar(l, -1)).pack(side="right")
        if self.carrito.esta_vacio:
            ctk.CTkLabel(self.lista_carrito, text="El carrito está vacío.",
                         text_color=theme.TEXTO_SUAVE, font=theme.fuente(13),
                         ).pack(pady=20)
        self.lbl_total.configure(text=dinero(self.carrito.total))
        self._actualizar_pago()

    def _mini(self, padre, texto, comando):
        return ctk.CTkButton(padre, text=texto, command=comando, width=30, height=30,
                             corner_radius=6, fg_color=theme.FONDO,
                             hover_color=theme.VINO_CLARO, text_color=theme.VINO,
                             font=theme.fuente(14, bold=True))

    def _cambiar(self, linea, delta):
        try:
            self.carrito.cambiar_cantidad(linea.id_producto, linea.cantidad + delta)
        except ValueError as e:
            error(str(e))
        self.refrescar_carrito()

    def _quitar(self, linea):
        self.carrito.quitar(linea.id_producto)
        self.refrescar_carrito()

    def cancelar(self):
        if self.carrito.esta_vacio or confirmar("¿Vaciar el carrito?"):
            self.carrito.vaciar()
            self.recibido.delete(0, "end")
            self.refrescar_carrito()

    # ----------------------------------------------------------------- pago
    def _actualizar_pago(self):
        if self.metodo.get() == METODO_EFECTIVO:
            self.recibido.configure(state="normal")
            self._actualizar_cambio()
        else:
            self.recibido.delete(0, "end")
            self.recibido.configure(state="disabled")
            self.lbl_cambio.configure(text="Con este método se cobra el total exacto.",
                                      text_color=theme.TEXTO_SUAVE)

    def _actualizar_cambio(self):
        texto = self.recibido.get().strip()
        if not texto or self.carrito.esta_vacio:
            self.lbl_cambio.configure(text="")
            return
        try:
            cambio = calcular_cambio(self.carrito.total, texto)
        except ValueError as e:
            self.lbl_cambio.configure(text=str(e), text_color=theme.ERROR)
            return
        self.lbl_cambio.configure(text=f"Cambio: {dinero(cambio)}",
                                  text_color=theme.TEXTO)

    def cobrar(self):
        metodo = self.metodo.get()
        recibido = self.recibido.get() if metodo == METODO_EFECTIVO else None
        try:
            venta = cobrar(self.carrito, sesion.usuario, metodo, recibido)
        except ValueError as e:
            error(str(e))
            self.cargar_productos()
            return
        except ErrorBD:
            error("No se pudo guardar la venta. Revisa la conexión con la base de datos.")
            return
        self.app.navegar("recibo", venta=venta)
