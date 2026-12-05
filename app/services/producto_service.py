"""Productos y categorías (HU-03, HU-04, HU-05).

La UI solo llama a estas funciones. Los errores de validación llegan como
ValueError con un mensaje listo para mostrarse al usuario.
"""
from decimal import Decimal, InvalidOperation

from mysql.connector import IntegrityError

from app.db.consultas import ejecutar
from app.models.categoria import Categoria
from app.models.producto import Producto


# ============================================================== CATEGORÍAS
def _a_categoria(f: dict) -> Categoria:
    return Categoria(id=f["id_categoria"], nombre=f["nombre"])


def _nombre_valido(nombre: str, que: str) -> str:
    nombre = (nombre or "").strip()
    if not nombre:
        raise ValueError(f"El nombre de la {que} es obligatorio.")
    return nombre


def crear_categoria(nombre: str) -> int:
    nombre = _nombre_valido(nombre, "categoría")
    try:
        return ejecutar("INSERT INTO categorias (nombre) VALUES (%s)",
                        (nombre,), escribir=True)
    except IntegrityError:
        raise ValueError("Ya existe una categoría con ese nombre.") from None


def listar_categorias() -> list[Categoria]:
    filas = ejecutar("SELECT id_categoria, nombre FROM categorias ORDER BY nombre",
                     todos=True)
    return [_a_categoria(f) for f in filas]


def renombrar_categoria(id_categoria: int, nombre: str) -> None:
    nombre = _nombre_valido(nombre, "categoría")
    try:
        ejecutar("UPDATE categorias SET nombre = %s WHERE id_categoria = %s",
                 (nombre, id_categoria), escribir=True)
    except IntegrityError:
        raise ValueError("Ya existe una categoría con ese nombre.") from None


def eliminar_categoria(id_categoria: int) -> None:
    """No permite borrar una categoría que todavía tiene productos."""
    fila = ejecutar("SELECT COUNT(*) AS n FROM productos WHERE id_categoria = %s",
                    (id_categoria,), uno=True)
    if fila["n"] > 0:
        raise ValueError("No se puede eliminar: la categoría tiene productos asignados.")
    ejecutar("DELETE FROM categorias WHERE id_categoria = %s",
             (id_categoria,), escribir=True)


# ============================================================== PRODUCTOS
_SELECT = """
    SELECT p.id_producto, p.nombre, p.descripcion, d.precio, d.costo, p.imagen,
           p.id_categoria, c.nombre AS categoria, d.id_artesano, p.activo,
           COALESCE(i.cantidad, 0) AS existencias
    FROM productos p
    JOIN detalle_producto d ON d.id_producto = p.id_producto
    JOIN categorias c ON c.id_categoria = p.id_categoria
    LEFT JOIN inventario i ON i.id_producto = p.id_producto
"""


def _a_producto(f: dict) -> Producto:
    return Producto(
        id=f["id_producto"], nombre=f["nombre"], precio=Decimal(str(f["precio"])),
        id_categoria=f["id_categoria"], categoria=f["categoria"],
        descripcion=f["descripcion"] or "", imagen=f["imagen"],
        id_artesano=f["id_artesano"], existencias=int(f["existencias"]),
        activo=bool(f["activo"]), costo=Decimal(str(f.get("costo") or 0)),
    )


def _validar_producto(nombre, precio, id_categoria) -> tuple[str, Decimal]:
    nombre = (nombre or "").strip()
    if not nombre:
        raise ValueError("El nombre del producto es obligatorio.")
    try:
        precio = Decimal(str(precio).strip())
    except (InvalidOperation, ValueError):
        raise ValueError("El precio debe ser un número.") from None
    if not precio.is_finite() or precio <= 0:
        raise ValueError("El precio debe ser mayor a 0.")
    if not id_categoria:
        raise ValueError("Elige una categoría.")
    return nombre, precio.quantize(Decimal("0.01"))


def _validar_costo(costo) -> Decimal:
    if costo is None or str(costo).strip() == "":
        return Decimal("0.00")
    try:
        costo = Decimal(str(costo).strip())
    except (InvalidOperation, ValueError):
        raise ValueError("El costo debe ser un número.") from None
    if not costo.is_finite() or costo < 0:
        raise ValueError("El costo no puede ser negativo.")
    return costo.quantize(Decimal("0.01"))


def crear_producto(nombre: str, precio, id_categoria: int, descripcion: str = "",
                   imagen: str | None = None, id_artesano: int | None = None,
                   costo=0) -> int:
    nombre, precio = _validar_producto(nombre, precio, id_categoria)
    costo = _validar_costo(costo)
    try:
        id_producto = ejecutar(
            "INSERT INTO productos (nombre, descripcion, id_categoria, imagen, activo) "
            "VALUES (%s, %s, %s, %s, 1)",
            (nombre, (descripcion or "").strip(), id_categoria, imagen), escribir=True)
    except IntegrityError:
        raise ValueError("La categoría elegida no existe.") from None
    try:
        ejecutar(
            "INSERT INTO detalle_producto (id_producto, costo, precio, id_artesano) "
            "VALUES (%s, %s, %s, %s)", (id_producto, costo, precio, id_artesano),
            escribir=True)
    except IntegrityError:
        ejecutar("DELETE FROM productos WHERE id_producto = %s", (id_producto,),
                 escribir=True)
        raise ValueError("El artesano elegido no existe.") from None
    # fila de inventario en cero para que el producto aparezca con existencias
    ejecutar("INSERT INTO inventario (id_producto, cantidad) VALUES (%s, 0)",
             (id_producto,), escribir=True)
    return id_producto


def obtener_producto(id_producto: int) -> Producto | None:
    fila = ejecutar(_SELECT + " WHERE p.id_producto = %s", (id_producto,), uno=True)
    return _a_producto(fila) if fila else None


def listar_productos(texto: str = "", id_categoria: int | None = None,
                     solo_activos: bool = True) -> list[Producto]:
    """HU-05: búsqueda por nombre y filtro por categoría."""
    condiciones, params = [], []
    if solo_activos:
        condiciones.append("p.activo = 1")
    if texto and texto.strip():
        condiciones.append("p.nombre LIKE %s")
        params.append(f"%{texto.strip()}%")
    if id_categoria:
        condiciones.append("p.id_categoria = %s")
        params.append(id_categoria)
    where = (" WHERE " + " AND ".join(condiciones)) if condiciones else ""
    filas = ejecutar(_SELECT + where + " ORDER BY p.nombre", tuple(params), todos=True)
    return [_a_producto(f) for f in filas]


def actualizar_producto(id_producto: int, nombre: str, precio, id_categoria: int,
                        descripcion: str = "", imagen: str | None = None,
                        id_artesano: int | None = None, costo=0) -> None:
    nombre, precio = _validar_producto(nombre, precio, id_categoria)
    costo = _validar_costo(costo)
    if obtener_producto(id_producto) is None:
        raise ValueError("El producto no existe.")
    try:
        ejecutar(
            "UPDATE productos SET nombre = %s, descripcion = %s, id_categoria = %s, "
            "imagen = %s WHERE id_producto = %s",
            (nombre, (descripcion or "").strip(), id_categoria, imagen, id_producto),
            escribir=True)
        ejecutar(
            "UPDATE detalle_producto SET costo = %s, precio = %s, id_artesano = %s "
            "WHERE id_producto = %s", (costo, precio, id_artesano, id_producto),
            escribir=True)
    except IntegrityError:
        raise ValueError("La categoría o el artesano elegido no existe.") from None


def desactivar_producto(id_producto: int) -> None:
    ejecutar("UPDATE productos SET activo = 0 WHERE id_producto = %s",
             (id_producto,), escribir=True)


def activar_producto(id_producto: int) -> None:
    ejecutar("UPDATE productos SET activo = 1 WHERE id_producto = %s",
             (id_producto,), escribir=True)


def eliminar_producto(id_producto: int) -> str:
    """Borra el producto; si ya tiene ventas (la base lo impide), solo lo
    desactiva. Devuelve 'eliminado' o 'desactivado' para avisar al usuario."""
    try:
        ejecutar("DELETE FROM productos WHERE id_producto = %s",
                 (id_producto,), escribir=True)
        return "eliminado"
    except IntegrityError:
        desactivar_producto(id_producto)
        return "desactivado"
