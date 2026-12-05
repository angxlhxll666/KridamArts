"""Apoyo de la interfaz para inventario y código de barras.

Completa a producto_service: aquí están las operaciones que la pantalla de
Productos y la de Vender necesitan y que no estaban (buscar por código de
barras, guardar el código, fijar existencias y leer el stock mínimo).
"""
from mysql.connector import IntegrityError

from app.db.consultas import ejecutar
from app.models.producto import Producto
from app.services.producto_service import obtener_producto

STOCK_MINIMO_POR_DEFECTO = 2


def detalle_inventario() -> dict[int, dict]:
    """{id_producto: {'codigo_barras': str, 'stock_minimo': int}} de todos los productos."""
    filas = ejecutar(
        "SELECT p.id_producto, d.codigo_barras, "
        "COALESCE(i.stock_minimo, %s) AS stock_minimo "
        "FROM productos p "
        "LEFT JOIN detalle_producto d ON d.id_producto = p.id_producto "
        "LEFT JOIN inventario i ON i.id_producto = p.id_producto",
        (STOCK_MINIMO_POR_DEFECTO,), todos=True)
    return {
        f["id_producto"]: {
            "codigo_barras": f["codigo_barras"] or "",
            "stock_minimo": int(f["stock_minimo"]),
        }
        for f in filas
    }


def buscar_por_codigo(codigo: str) -> Producto | None:
    """Producto activo con ese código de barras, o None si no existe."""
    codigo = (codigo or "").strip()
    if not codigo:
        return None
    fila = ejecutar(
        "SELECT p.id_producto FROM productos p "
        "JOIN detalle_producto d ON d.id_producto = p.id_producto "
        "WHERE d.codigo_barras = %s AND p.activo = 1",
        (codigo,), uno=True)
    return obtener_producto(fila["id_producto"]) if fila else None


def guardar_codigo_barras(id_producto: int, codigo: str) -> None:
    codigo = (codigo or "").strip() or None
    try:
        ejecutar("UPDATE detalle_producto SET codigo_barras = %s WHERE id_producto = %s",
                 (codigo, id_producto), escribir=True)
    except IntegrityError:
        raise ValueError("Ese código de barras ya está asignado a otro producto.") from None


def fijar_existencias(id_producto: int, cantidad: int) -> None:
    if not isinstance(cantidad, int) or cantidad < 0:
        raise ValueError("Las existencias deben ser un entero de 0 o más.")
    ejecutar(
        "INSERT INTO inventario (id_producto, cantidad) VALUES (%s, %s) "
        "ON DUPLICATE KEY UPDATE cantidad = %s",
        (id_producto, cantidad, cantidad), escribir=True)
