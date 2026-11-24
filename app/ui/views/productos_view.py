import customtkinter as ctk

from app.ui import theme
from app.ui.components.producto_card import ProductoCard
from app.ui.components.producto_form import ProductoForm
from app.ui.components.widgets import boton_primario, boton_secundario

CATEGORIAS = ["Cerámica", "Textil", "Madera", "Joyería", "Fibras"]
STOCK_BAJO = 5   # menos de esta cantidad se marca como "Stock bajo"

# Datos de ejemplo: después vendrán de la base de datos (services/)
PRODUCTOS_EJEMPLO = [
    {"codigo": "A-001", "nombre": "Jarrón de barro negro", "categoria": "Cerámica", "precio": 450, "stock": 12},
    {"codigo": "A-002", "nombre": "Rebozo tejido", "categoria": "Textil", "precio": 890, "stock": 5},
    {"codigo": "A-003", "nombre": "Alebrije pequeño", "categoria": "Madera", "precio": 320, "stock": 2},
    {"codigo": "A-004", "nombre": "Cuenco de talavera", "categoria": "Cerámica", "precio": 280, "stock": 9},
    {"codigo": "A-005", "nombre": "Collar de plata", "categoria": "Joyería", "precio": 650, "stock": 1},
    {"codigo": "A-006", "nombre": "Canasta de palma", "categoria": "Fibras", "precio": 210, "stock": 14},
]


class ProductosView(ctk.CTkFrame):
    """Productos y catálogo (HU02 a HU06). Solo diseño."""

    def __init__(self, master):
        super().__init__(master, fg_color="transparent")

        # Encabezado
        encabezado = ctk.CTkFrame(self, fg_color="transparent")
        encabezado.pack(fill="x")
        ctk.CTkLabel(
            encabezado, text="Productos y catálogo", text_color=theme.TEXTO,
            font=theme.fuente(24, bold=True),
        ).pack(side="left")
        bajos = sum(p["stock"] < STOCK_BAJO for p in PRODUCTOS_EJEMPLO)
        ctk.CTkLabel(
            encabezado, text=f" {bajos} productos con stock bajo ", corner_radius=6,
            fg_color=theme.ETIQUETA_FONDO, text_color=theme.ETIQUETA_TEXTO,
            font=theme.fuente(12),
        ).pack(side="right")

        # Barra de búsqueda y acciones
        barra = ctk.CTkFrame(self, fg_color="transparent")
        barra.pack(fill="x", pady=16)
        ctk.CTkEntry(
            barra, height=44, corner_radius=8,
            placeholder_text="Buscar por nombre o código",
            fg_color=theme.BLANCO, border_color=theme.BORDE_CAMPO,
            text_color=theme.TEXTO, font=theme.fuente(14),
        ).pack(side="left", expand=True, fill="x")
        ctk.CTkComboBox(
            barra, values=["Todas las categorías"] + CATEGORIAS, width=200,
            height=44, corner_radius=8, state="readonly",
            fg_color=theme.BLANCO, border_color=theme.BORDE_CAMPO,
            button_color=theme.VINO, button_hover_color=theme.VINO_OSCURO,
            text_color=theme.TEXTO, dropdown_fg_color=theme.BLANCO,
            dropdown_text_color=theme.TEXTO, font=theme.fuente(14),
        ).pack(side="left", padx=12)
        boton_secundario(barra, "Categorías").pack(side="left")   # TODO: gestionar categorías
        boton_primario(
            barra, "+ Nuevo producto", lambda: self.form.limpiar(),
        ).pack(side="left", padx=(12, 0))

        # Cuerpo: catálogo a la izquierda, formulario a la derecha
        cuerpo = ctk.CTkFrame(self, fg_color="transparent")
        cuerpo.pack(fill="both", expand=True)
        cuerpo.grid_columnconfigure(0, weight=1)
        cuerpo.grid_rowconfigure(0, weight=1)

        catalogo = ctk.CTkScrollableFrame(cuerpo, fg_color="transparent")
        catalogo.grid(row=0, column=0, sticky="nsew", padx=(0, 12))
        catalogo.grid_columnconfigure((0, 1, 2), weight=1, uniform="tarjetas")

        self.form = ProductoForm(cuerpo, CATEGORIAS)
        self.form.grid(row=0, column=1, sticky="n")

        for i, producto in enumerate(PRODUCTOS_EJEMPLO):
            ProductoCard(
                catalogo, producto,
                stock_bajo=producto["stock"] < STOCK_BAJO,
                on_editar=self.form.cargar,
            ).grid(row=i // 3, column=i % 3, padx=6, pady=6, sticky="nsew")