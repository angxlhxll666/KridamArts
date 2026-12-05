"""Historial de ventas, corte de caja y estadísticas (pantallas Transacciones
y Estadísticas). Solo cuenta ventas 'Completada' en totales y cortes."""
from datetime import date, timedelta
from decimal import Decimal

from app.db.consultas import ejecutar

CERO = Decimal("0.00")


def _dinero(valor) -> Decimal:
    return Decimal(str(valor)) if valor is not None else CERO


def listar_ventas(desde: date, hasta: date) -> list[dict]:
    """Ventas entre dos fechas (ambas incluidas), la más reciente primero."""
    if desde > hasta:
        raise ValueError("La fecha 'desde' no puede ser posterior a 'hasta'.")
    filas = ejecutar(
        "SELECT v.id_venta, v.fecha, u.nombre_usuario AS vendedor, "
        "m.descripcion AS metodo_pago, "
        "v.total, v.estado, COALESCE(SUM(d.cantidad), 0) AS articulos "
        "FROM v_ventas v JOIN usuarios u ON u.id_usuario = v.id_usuario "
        "JOIN metodos_pago m ON m.id_metodo_pago = v.id_metodo_pago "
        "LEFT JOIN detalle_ventas d ON d.id_venta = v.id_venta "
        "WHERE v.fecha >= %s AND v.fecha < %s "
        "GROUP BY v.id_venta, v.fecha, u.nombre_usuario, m.descripcion, v.total, v.estado "
        "ORDER BY v.fecha DESC, v.id_venta DESC",
        (desde, hasta + timedelta(days=1)), todos=True)
    por_venta: dict[int, list[str]] = {}
    for d in detalle_de_ventas(desde, hasta):
        por_venta.setdefault(d["id_venta"], []).append(
            f"{d['cantidad']} x {d['producto']}")
    for f in filas:
        f["total"] = _dinero(f["total"])
        f["articulos"] = int(f["articulos"])
        f["productos"] = "; ".join(por_venta.get(f["id_venta"], []))
    return filas


def detalle_de_ventas(desde: date, hasta: date) -> list[dict]:
    """Una fila por cada producto vendido en cada venta del rango."""
    if desde > hasta:
        raise ValueError("La fecha 'desde' no puede ser posterior a 'hasta'.")
    filas = ejecutar(
        "SELECT v.id_venta, v.fecha, v.estado, d.id_producto, d.producto, "
        "d.cantidad, d.precio_unitario, d.subtotal "
        "FROM v_ventas v JOIN v_detalle_ventas d ON d.id_venta = v.id_venta "
        "WHERE v.fecha >= %s AND v.fecha < %s "
        "ORDER BY v.fecha DESC, v.id_venta DESC, d.id_detalle",
        (desde, hasta + timedelta(days=1)), todos=True)
    for f in filas:
        f["cantidad"] = int(f["cantidad"])
        f["precio_unitario"] = _dinero(f["precio_unitario"])
        f["subtotal"] = _dinero(f["subtotal"])
    return filas


def corte_de_caja(dia: date) -> dict:
    """Totales del día por método de pago (HU de corte de caja)."""
    filas = ejecutar(
        "SELECT m.descripcion AS metodo_pago, COUNT(*) AS n, "
        "COALESCE(SUM(v.total), 0) AS total "
        "FROM v_ventas v JOIN metodos_pago m ON m.id_metodo_pago = v.id_metodo_pago "
        "WHERE v.fecha >= %s AND v.fecha < %s AND v.estado = 'Completada' "
        "GROUP BY m.descripcion", (dia, dia + timedelta(days=1)), todos=True)
    corte = {"fecha": dia, "ventas": 0, "efectivo": CERO, "transferencia": CERO,
             "tarjeta": CERO, "total": CERO}
    for f in filas:
        corte["ventas"] += int(f["n"])
        corte[f["metodo_pago"].lower()] = _dinero(f["total"])
    corte["total"] = corte["efectivo"] + corte["transferencia"] + corte["tarjeta"]
    return corte


def _periodo(desde: date, hasta_exclusivo: date) -> tuple[int, Decimal]:
    f = ejecutar(
        "SELECT COUNT(*) AS n, COALESCE(SUM(total), 0) AS total FROM v_ventas "
        "WHERE fecha >= %s AND fecha < %s AND estado = 'Completada'",
        (desde, hasta_exclusivo), uno=True)
    return int(f["n"]), _dinero(f["total"])


def resumen_ventas(hoy: date | None = None) -> dict[str, tuple[int, Decimal]]:
    """{'hoy','ayer','semana','mes'}: (número de ventas, total).
    La semana empieza el lunes y el mes el día 1."""
    hoy = hoy or date.today()
    manana = hoy + timedelta(days=1)
    return {
        "hoy": _periodo(hoy, manana),
        "ayer": _periodo(hoy - timedelta(days=1), hoy),
        "semana": _periodo(hoy - timedelta(days=hoy.weekday()), manana),
        "mes": _periodo(hoy.replace(day=1), manana),
    }


def ventas_por_dia(dias: int = 7, hoy: date | None = None) -> list[tuple[date, Decimal]]:
    """Total vendido por día en los últimos `dias` días (con ceros)."""
    hoy = hoy or date.today()
    inicio = hoy - timedelta(days=dias - 1)
    filas = ejecutar(
        "SELECT DATE(fecha) AS dia, COALESCE(SUM(total), 0) AS total FROM v_ventas "
        "WHERE fecha >= %s AND fecha < %s AND estado = 'Completada' "
        "GROUP BY DATE(fecha)", (inicio, hoy + timedelta(days=1)), todos=True)
    por_dia = {f["dia"]: _dinero(f["total"]) for f in filas}
    return [(inicio + timedelta(days=i), por_dia.get(inicio + timedelta(days=i), CERO))
            for i in range(dias)]


COLUMNAS_VENTAS = (
    ("id_venta", "Recibo"), ("fecha", "Fecha y hora"), ("vendedor", "Vendedor"),
    ("articulos", "Artículos"), ("productos", "Productos vendidos"), ("total", "Total"), ("metodo_pago", "Pago"),
    ("estado", "Estado"),
)

COLUMNAS_DETALLE_VENTAS = (
    ("id_venta", "Recibo"), ("fecha", "Fecha y hora"), ("producto", "Producto"),
    ("cantidad", "Cantidad"), ("precio_unitario", "Precio unitario"),
    ("subtotal", "Subtotal"), ("estado", "Estado"),
)

COLUMNAS_INVENTARIO = (
    ("codigo_barras", "Código de barras"), ("nombre", "Producto"),
    ("categoria", "Categoría"), ("artesano", "Artesano"),
    ("existencias", "Existencias"), ("stock_minimo", "Stock mínimo"),
    ("costo", "Costo"), ("precio", "Precio"), ("valor_costo", "Valor a costo"),
    ("valor_venta", "Valor a precio de venta"), ("estado", "Estado"),
)

COLUMNAS_MAS_VENDIDOS = (
    ("posicion", "Lugar"), ("nombre", "Producto"), ("categoria", "Categoría"),
    ("piezas", "Piezas vendidas"), ("ingresos", "Ingresos"),
)


def estado_stock(existencias: int, stock_minimo: int) -> str:
    if existencias <= 0:
        return "Agotado"
    if existencias <= stock_minimo:
        return "Stock bajo"
    return "Disponible"


def reporte_inventario() -> list[dict]:
    """Todos los productos activos con existencias, valor del inventario y estado."""
    filas = ejecutar(
        "SELECT d.codigo_barras, p.nombre, c.nombre AS categoria, "
        "COALESCE(a.nombre, '') AS artesano, COALESCE(i.cantidad, 0) AS existencias, "
        "COALESCE(i.stock_minimo, 2) AS stock_minimo, d.costo, d.precio "
        "FROM productos p "
        "JOIN detalle_producto d ON d.id_producto = p.id_producto "
        "JOIN categorias c ON c.id_categoria = p.id_categoria "
        "LEFT JOIN artesanos a ON a.id_artesano = d.id_artesano "
        "LEFT JOIN inventario i ON i.id_producto = p.id_producto "
        "WHERE p.activo = 1 ORDER BY c.nombre, p.nombre", todos=True)
    for f in filas:
        f["codigo_barras"] = f["codigo_barras"] or ""
        f["existencias"] = int(f["existencias"])
        f["stock_minimo"] = int(f["stock_minimo"])
        f["costo"] = _dinero(f["costo"])
        f["precio"] = _dinero(f["precio"])
        f["valor_costo"] = f["costo"] * f["existencias"]
        f["valor_venta"] = f["precio"] * f["existencias"]
        f["estado"] = estado_stock(f["existencias"], f["stock_minimo"])
    return filas


def productos_mas_vendidos(desde: date, hasta: date, limite: int = 20) -> list[dict]:
    """Productos con más piezas vendidas entre dos fechas (ventas completadas)."""
    if desde > hasta:
        raise ValueError("La fecha 'desde' no puede ser posterior a 'hasta'.")
    filas = ejecutar(
        "SELECT p.nombre, c.nombre AS categoria, SUM(d.cantidad) AS piezas, "
        "SUM(d.cantidad * d.precio_unitario) AS ingresos "
        "FROM detalle_ventas d "
        "JOIN ventas v ON v.id_venta = d.id_venta "
        "JOIN productos p ON p.id_producto = d.id_producto "
        "JOIN categorias c ON c.id_categoria = p.id_categoria "
        "WHERE v.fecha >= %s AND v.fecha < %s AND v.estado = 'Completada' "
        "GROUP BY p.id_producto, p.nombre, c.nombre "
        "ORDER BY piezas DESC, ingresos DESC, p.nombre LIMIT %s",
        (desde, hasta + timedelta(days=1), limite), todos=True)
    for n, f in enumerate(filas, start=1):
        f["posicion"] = n
        f["piezas"] = int(f["piezas"])
        f["ingresos"] = _dinero(f["ingresos"])
    return filas
