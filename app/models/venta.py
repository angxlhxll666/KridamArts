from dataclasses import dataclass, field
from datetime import datetime
from decimal import Decimal

METODO_EFECTIVO = "Efectivo"
METODO_TRANSFERENCIA = "Transferencia"
METODO_TARJETA = "Tarjeta"
METODOS_PAGO = (METODO_EFECTIVO, METODO_TRANSFERENCIA, METODO_TARJETA)


@dataclass
class LineaCarrito:
    id_producto: int
    nombre: str
    precio_unitario: Decimal
    cantidad: int
    existencias: int          # tope: no se puede vender más de lo que hay

    @property
    def subtotal(self) -> Decimal:
        return self.precio_unitario * self.cantidad


@dataclass
class DetalleVenta:
    id_producto: int
    nombre: str
    cantidad: int
    precio_unitario: Decimal
    subtotal: Decimal


@dataclass
class Venta:
    id: int
    fecha: datetime
    id_usuario: int
    vendedor: str
    metodo_pago: str
    total: Decimal
    monto_recibido: Decimal
    cambio: Decimal
    estado: str = "Completada"
    detalles: list[DetalleVenta] = field(default_factory=list)

    @property
    def folio(self) -> str:
        return f"{self.id:06d}"
