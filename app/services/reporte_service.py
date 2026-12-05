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
        "FROM ventas v JOIN usuarios u ON u.id_usuario = v.id_usuario "
        "JOIN metodos_pago m ON m.id_metodo_pago = v.id_metodo_pago "
        "LEFT JOIN detalle_ventas d ON d.id_venta = v.id_venta "
        "WHERE v.fecha >= %s AND v.fecha < %s "
        "GROUP BY v.id_venta, v.fecha, u.nombre_usuario, m.descripcion, v.total, v.estado "
        "ORDER BY v.fecha DESC, v.id_venta DESC",
        (desde, hasta + timedelta(days=1)), todos=True)
    for f in filas:
        f["total"] = _dinero(f["total"])
        f["articulos"] = int(f["articulos"])
    return filas


def corte_de_caja(dia: date) -> dict:
    """Totales del día por método de pago (HU de corte de caja)."""
    filas = ejecutar(
        "SELECT m.descripcion AS metodo_pago, COUNT(*) AS n, "
        "COALESCE(SUM(v.total), 0) AS total "
        "FROM ventas v JOIN metodos_pago m ON m.id_metodo_pago = v.id_metodo_pago "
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
        "SELECT COUNT(*) AS n, COALESCE(SUM(total), 0) AS total FROM ventas "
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
        "SELECT DATE(fecha) AS dia, COALESCE(SUM(total), 0) AS total FROM ventas "
        "WHERE fecha >= %s AND fecha < %s AND estado = 'Completada' "
        "GROUP BY DATE(fecha)", (inicio, hoy + timedelta(days=1)), todos=True)
    por_dia = {f["dia"]: _dinero(f["total"]) for f in filas}
    return [(inicio + timedelta(days=i), por_dia.get(inicio + timedelta(days=i), CERO))
            for i in range(dias)]
