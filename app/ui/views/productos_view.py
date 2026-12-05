import customtkinter as ctk

from app.services.auth_service import sesion
from app.services.inventario_service import (
    detalle_inventario, fijar_existencias, guardar_codigo_barras,
)
from app.services.producto_service import (
    actualizar_producto, crear_producto, eliminar_producto, listar_categorias,
    listar_productos,
)
from app.ui import theme
from app.ui.components.categorias_dialog import CategoriasDialog
from app.ui.components.producto_card import ProductoCard
from app.ui.components.producto_form import ProductoForm
from app.ui.components.widgets import (
    MENSAJE_BD, ErrorBD, aviso, boton_primario, boton_secundario, confirmar,
    entrada, error, lista, titulo,
)

TODAS = "Todas las categorías"
PAGINA = 12
ESPERA_BUSQUEDA_MS = 350


class ProductosView(ctk.CTkFrame):
    """Productos y catálogo (HU02 a HU06). El administrador edita; el vendedor solo ve."""

    limite = PAGINA
    _espera = None

    def __init__(self, master, app):
        super().__init__(master, fg_color="transparent")
        self.editable = sesion.usuario is not None and sesion.usuario.es_admin
        self.categorias = []
        self.extras = {}
        self.limite = PAGINA
        self._espera = None

        encabezado = ctk.CTkFrame(self, fg_color="transparent")
        encabezado.pack(fill="x")
        titulo(encabezado, "Productos y catálogo").pack(side="left")
        self.lbl_bajos = ctk.CTkLabel(
            encabezado, text="", corner_radius=6, fg_color=theme.ETIQUETA_FONDO,
            text_color=theme.ETIQUETA_TEXTO, font=theme.fuente(12))
        self.lbl_bajos.pack(side="right")

        barra = ctk.CTkFrame(self, fg_color="transparent")
        barra.pack(fill="x", pady=16)
        self.buscar = entrada(barra, "Buscar por nombre")
        self.buscar.pack(side="left", expand=True, fill="x")
        self.buscar.bind("<KeyRelease>", lambda e: self._buscar_con_espera())
        self.filtro = lista(barra, [TODAS], width=200,
                            command=lambda v: self.refrescar(reiniciar=True))
        self.filtro.pack(side="left", padx=12)
        if self.editable:
            boton_secundario(barra, "Categorías", self._abrir_categorias).pack(side="left")
            boton_primario(barra, "+ Nuevo producto",
                           lambda: self.form.limpiar()).pack(side="left", padx=(12, 0))

        cuerpo = ctk.CTkFrame(self, fg_color="transparent")
        cuerpo.pack(fill="both", expand=True)
        cuerpo.grid_columnconfigure(0, weight=1)
        cuerpo.grid_rowconfigure(0, weight=1)

        self.catalogo = ctk.CTkScrollableFrame(cuerpo, fg_color="transparent")
        self.catalogo.grid(row=0, column=0, sticky="nsew", padx=(0, 12))
        self.catalogo.grid_columnconfigure((0, 1, 2), weight=1, uniform="tarjetas")

        if self.editable:
            self.form = ProductoForm(cuerpo, [], self.guardar, self.eliminar)
            self.form.grid(row=0, column=1, sticky="n")

        self._cargar_categorias()
        self.refrescar()

    # ------------------------------------------------------------ datos
    def _cargar_categorias(self):
        try:
            self.categorias = listar_categorias()
        except ErrorBD:
            error(MENSAJE_BD)
            self.categorias = []
        nombres = [TODAS] + [c.nombre for c in self.categorias]
        actual = self.filtro.get()
        self.filtro.configure(values=nombres)
        self.filtro.set(actual if actual in nombres else TODAS)
        if self.editable:
            self.form.set_categorias(self.categorias)

    def _id_filtro(self):
        for c in self.categorias:
            if c.nombre == self.filtro.get():
                return c.id
        return None

    def _buscar_con_espera(self):
        if self._espera is not None:
            self.after_cancel(self._espera)
        self._espera = self.after(ESPERA_BUSQUEDA_MS, lambda: self.refrescar(reiniciar=True))

    def destroy(self):
        if self._espera is not None:
            try:
                self.after_cancel(self._espera)
            except Exception:
                pass
            self._espera = None
        super().destroy()

    def _mostrar_mas(self):
        self.limite += PAGINA
        self.refrescar()

    def refrescar(self, reiniciar=False):
        self._espera = None
        if reiniciar:
            self.limite = PAGINA
        for w in self.catalogo.winfo_children():
            w.destroy()
        try:
            productos = listar_productos(self.buscar.get(), self._id_filtro())
            self.extras = detalle_inventario()
        except ErrorBD:
            error(MENSAJE_BD)
            return

        bajos = 0
        for i, p in enumerate(productos):
            minimo = self.extras.get(p.id, {}).get("stock_minimo", 2)
            bajo = p.existencias <= minimo
            bajos += bajo
            if i < self.limite:
                ProductoCard(self.catalogo, p, bajo,
                             self.editar if self.editable else None,
                             ).grid(row=i // 3, column=i % 3, padx=6, pady=6, sticky="nsew")
        if len(productos) > self.limite:
            boton_secundario(
                self.catalogo,
                f"Mostrar más ({min(self.limite, len(productos))} de {len(productos)})",
                self._mostrar_mas,
            ).grid(row=(self.limite + 2) // 3, column=0, columnspan=3, pady=12)
        if not productos:
            ctk.CTkLabel(self.catalogo, text="No hay productos que mostrar.",
                         text_color=theme.TEXTO_SUAVE, font=theme.fuente(14),
                         ).grid(row=0, column=0, columnspan=3, pady=30)
        self.lbl_bajos.configure(text=f" {bajos} con stock bajo ")

    # ----------------------------------------------------------- acciones
    def _abrir_categorias(self):
        CategoriasDialog(self.winfo_toplevel(), on_cambio=self._categorias_cambiaron)

    def _categorias_cambiaron(self):
        self._cargar_categorias()
        self.refrescar()

    def editar(self, producto):
        codigo = self.extras.get(producto.id, {}).get("codigo_barras", "")
        self.form.cargar(producto, codigo)

    def guardar(self):
        try:
            d = self.form.leer()
            actual = self.form.producto
            if actual is None:
                id_producto = crear_producto(
                    d["nombre"], d["precio"], d["id_categoria"],
                    descripcion=d["descripcion"], imagen=d["imagen"], costo=d["costo"])
            else:
                id_producto = actual.id
                actualizar_producto(
                    id_producto, d["nombre"], d["precio"], d["id_categoria"],
                    descripcion=d["descripcion"], imagen=d["imagen"],
                    id_artesano=actual.id_artesano, costo=d["costo"])
            fijar_existencias(id_producto, d["stock"])
            guardar_codigo_barras(id_producto, d["codigo"])
        except ValueError as e:
            error(str(e))
            return
        except ErrorBD:
            error(MENSAJE_BD)
            return
        self.form.limpiar()
        self.refrescar()
        aviso("Producto guardado.")

    def eliminar(self):
        actual = self.form.producto
        if actual is None:
            return
        if not confirmar(f"¿Eliminar «{actual.nombre}»?"):
            return
        try:
            resultado = eliminar_producto(actual.id)
        except ErrorBD:
            error(MENSAJE_BD)
            return
        self.form.limpiar()
        self.refrescar()
        if resultado == "desactivado":
            aviso("El producto ya tiene ventas, así que se desactivó en lugar de borrarse.")
        else:
            aviso("Producto eliminado.")
