from dataclasses import dataclass
from decimal import Decimal


@dataclass
class Producto:
    id: int
    nombre: str
    precio: Decimal
    id_categoria: int
    categoria: str = ""
    descripcion: str = ""
    imagen: str | None = None      # ruta dentro de assets/images/
    id_artesano: int | None = None
    existencias: int = 0
    activo: bool = True
    costo: Decimal = Decimal("0.00")

    @property
    def agotado(self) -> bool:
        return self.existencias <= 0
