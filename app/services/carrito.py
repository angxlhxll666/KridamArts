"""Carrito de venta (HU-07). No toca la base de datos: vive en memoria
mientras el vendedor arma la venta."""
from decimal import Decimal

from app.models.producto import Producto
from app.models.venta import LineaCarrito


class Carrito:
    def __init__(self):
        self._lineas: dict[int, LineaCarrito] = {}

    # ---- consulta
    @property
    def lineas(self) -> list[LineaCarrito]:
        return list(self._lineas.values())

    @property
    def total(self) -> Decimal:
        return sum((l.subtotal for l in self._lineas.values()), Decimal("0.00"))

    @property
    def total_piezas(self) -> int:
        return sum(l.cantidad for l in self._lineas.values())

    @property
    def esta_vacio(self) -> bool:
        return not self._lineas

    # ---- cambios
    def agregar(self, producto: Producto, cantidad: int = 1) -> None:
        """Suma `cantidad` piezas del producto. Si ya estaba, acumula."""
        if not isinstance(cantidad, int) or cantidad <= 0:
            raise ValueError("La cantidad debe ser un entero mayor a 0.")
        if not producto.activo:
            raise ValueError(f"«{producto.nombre}» no está disponible.")
        actual = self._lineas.get(producto.id)
        nueva = (actual.cantidad if actual else 0) + cantidad
        if nueva > producto.existencias:
            raise ValueError(
                f"Solo hay {producto.existencias} pieza(s) de «{producto.nombre}».")
        if actual:
            actual.cantidad = nueva
        else:
            self._lineas[producto.id] = LineaCarrito(
                producto.id, producto.nombre, producto.precio, nueva,
                producto.existencias)

    def cambiar_cantidad(self, id_producto: int, cantidad: int) -> None:
        """Fija la cantidad de una línea. Con 0 la quita."""
        linea = self._lineas.get(id_producto)
        if linea is None:
            raise ValueError("Ese producto no está en el carrito.")
        if not isinstance(cantidad, int) or cantidad < 0:
            raise ValueError("La cantidad debe ser un entero de 0 o más.")
        if cantidad == 0:
            del self._lineas[id_producto]
            return
        if cantidad > linea.existencias:
            raise ValueError(
                f"Solo hay {linea.existencias} pieza(s) de «{linea.nombre}».")
        linea.cantidad = cantidad

    def quitar(self, id_producto: int) -> None:
        self._lineas.pop(id_producto, None)

    def vaciar(self) -> None:
        self._lineas.clear()
