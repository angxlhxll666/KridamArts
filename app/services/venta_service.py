"""Cobro de ventas (HU-08, HU-09) y datos para el recibo (HU-10).

cobrar() hace TODO en una sola transacción: si algo falla (sin existencias,
precio cambiado, error de la base), no se guarda nada y el inventario queda igual.
"""
from decimal import Decimal, InvalidOperation

from app.db.connection import get_connection
from app.db.consultas import ejecutar
from app.models.usuario import Usuario
from app.models.venta import (DetalleVenta, METODO_EFECTIVO, METODOS_PAGO, Venta)
from app.services.carrito import Carrito


def _a_dinero(valor) -> Decimal:
    try:
        d = Decimal(str(valor).strip())
    except (InvalidOperation, ValueError):
        raise ValueError("El monto debe ser un número.") from None
    if not d.is_finite() or d < 0:
        raise ValueError("El monto no es válido.")
    return d.quantize(Decimal("0.01"))


def calcular_cambio(total: Decimal, monto_recibido) -> Decimal:
    """Cambio a entregar en efectivo. Falla si lo recibido no alcanza."""
    recibido = _a_dinero(monto_recibido)
    if recibido < total:
        raise ValueError(f"Faltan ${total - recibido:.2f} para cubrir el total.")
    return recibido - total


def cobrar(carrito: Carrito, usuario: Usuario, metodo_pago: str,
           monto_recibido=None) -> Venta:
    if carrito.esta_vacio:
        raise ValueError("El carrito está vacío.")
    if metodo_pago not in METODOS_PAGO:
        raise ValueError("Método de pago no válido.")

    total = carrito.total.quantize(Decimal("0.01"))
    if metodo_pago == METODO_EFECTIVO:
        if monto_recibido is None:
            raise ValueError("Captura el monto recibido.")
        recibido = _a_dinero(monto_recibido)
        cambio = calcular_cambio(total, recibido)
    else:                                   # transferencia o tarjeta: se cobra exacto
        recibido, cambio = total, Decimal("0.00")

    conn = get_connection()
    try:
        conn.start_transaction()
        cur = conn.cursor(dictionary=True)

        # 1) Revisar cada producto bloqueando su fila (evita vender de más
        #    si dos cajas cobran al mismo tiempo).
        for l in carrito.lineas:
            cur.execute(
                "SELECT d.precio, p.activo, COALESCE(i.cantidad, 0) AS cantidad "
                "FROM productos p "
                "JOIN detalle_producto d ON d.id_producto = p.id_producto "
                "LEFT JOIN inventario i ON i.id_producto = p.id_producto "
                "WHERE p.id_producto = %s FOR UPDATE", (l.id_producto,))
            fila = cur.fetchone()
            if fila is None or not fila["activo"]:
                raise ValueError(f"«{l.nombre}» ya no está disponible.")
            if Decimal(str(fila["precio"])) != l.precio_unitario:
                raise ValueError(
                    f"El precio de «{l.nombre}» cambió. Quítalo y vuelve a agregarlo.")
            if fila["cantidad"] < l.cantidad:
                raise ValueError(
                    f"No hay suficientes existencias de «{l.nombre}» "
                    f"(quedan {fila['cantidad']}).")

        # 2) Guardar la venta y su detalle
        cur.execute(
            "INSERT INTO ventas (id_usuario, id_metodo_pago, total, monto_recibido, cambio, estado) "
            "VALUES (%s, (SELECT id_metodo_pago FROM metodos_pago WHERE descripcion = %s), "
            "%s, %s, %s, 'Completada')",
            (usuario.id, metodo_pago, total, recibido, cambio))
        id_venta = cur.lastrowid
        for l in carrito.lineas:
            cur.execute(
                "INSERT INTO detalle_ventas (id_venta, id_producto, cantidad, "
                "precio_unitario, subtotal) VALUES (%s, %s, %s, %s, %s)",
                (id_venta, l.id_producto, l.cantidad, l.precio_unitario, l.subtotal))
            # 3) Descontar inventario (HU-09)
            cur.execute(
                "UPDATE inventario SET cantidad = cantidad - %s WHERE id_producto = %s",
                (l.cantidad, l.id_producto))

        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()

    carrito.vaciar()
    return obtener_venta(id_venta)


def obtener_venta(id_venta: int) -> Venta | None:
    """Venta con su detalle: es lo que necesita el recibo (HU-10)."""
    f = ejecutar(
        "SELECT v.id_venta, v.fecha, v.id_usuario, u.nombre_usuario AS vendedor, "
        "m.descripcion AS metodo_pago, v.total, v.monto_recibido, v.cambio, v.estado "
        "FROM ventas v JOIN usuarios u ON u.id_usuario = v.id_usuario "
        "JOIN metodos_pago m ON m.id_metodo_pago = v.id_metodo_pago "
        "WHERE v.id_venta = %s", (id_venta,), uno=True)
    if f is None:
        return None
    filas = ejecutar(
        "SELECT d.id_producto, p.nombre, d.cantidad, d.precio_unitario, d.subtotal "
        "FROM detalle_ventas d JOIN productos p ON p.id_producto = d.id_producto "
        "WHERE d.id_venta = %s ORDER BY d.id_detalle", (id_venta,), todos=True)
    return Venta(
        id=f["id_venta"], fecha=f["fecha"], id_usuario=f["id_usuario"],
        vendedor=f["vendedor"], metodo_pago=f["metodo_pago"],
        total=Decimal(str(f["total"])), monto_recibido=Decimal(str(f["monto_recibido"])),
        cambio=Decimal(str(f["cambio"])), estado=f["estado"],
        detalles=[DetalleVenta(d["id_producto"], d["nombre"], d["cantidad"],
                               Decimal(str(d["precio_unitario"])),
                               Decimal(str(d["subtotal"]))) for d in filas])
