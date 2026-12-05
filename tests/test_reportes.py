from datetime import date, datetime, timedelta
from decimal import Decimal
from unittest.mock import patch

import pytest

from app.services import reporte_service as r


def test_rango_invertido_se_rechaza_sin_consultar():
    with patch.object(r, "ejecutar") as ej:
        with pytest.raises(ValueError):
            r.listar_ventas(date(2026, 12, 2), date(2026, 12, 1))
    ej.assert_not_called()


def test_listar_ventas_incluye_el_dia_final_y_convierte_tipos():
    fila = {"id_venta": 7, "fecha": datetime(2026, 11, 30, 14, 5), "vendedor": "ana",
            "metodo_pago": "Efectivo", "total": 1090.0, "estado": "Completada",
            "articulos": 3}
    with patch.object(r, "ejecutar", return_value=[fila]) as ej:
        ventas = r.listar_ventas(date(2026, 11, 30), date(2026, 11, 30))
    assert ej.call_args[0][1] == (date(2026, 11, 30), date(2026, 12, 1))
    assert ventas[0]["total"] == Decimal("1090.0") and ventas[0]["articulos"] == 3


def test_corte_de_caja_suma_por_metodo_de_pago():
    filas = [{"metodo_pago": "Efectivo", "n": 2, "total": Decimal("500.00")},
             {"metodo_pago": "Tarjeta", "n": 1, "total": Decimal("300.50")}]
    with patch.object(r, "ejecutar", return_value=filas):
        c = r.corte_de_caja(date(2026, 11, 30))
    assert c["ventas"] == 3
    assert c["efectivo"] == Decimal("500.00") and c["tarjeta"] == Decimal("300.50")
    assert c["total"] == Decimal("800.50")


def test_corte_de_caja_incluye_transferencias():
    filas = [{"metodo_pago": "Transferencia", "n": 1, "total": Decimal("200.00")},
             {"metodo_pago": "Efectivo", "n": 1, "total": Decimal("100.00")}]
    with patch.object(r, "ejecutar", return_value=filas):
        c = r.corte_de_caja(date(2026, 11, 30))
    assert c["transferencia"] == Decimal("200.00")
    assert c["total"] == Decimal("300.00")


def test_corte_de_caja_sin_ventas_da_ceros():
    with patch.object(r, "ejecutar", return_value=[]):
        c = r.corte_de_caja(date(2026, 11, 30))
    assert c["ventas"] == 0 and c["total"] == Decimal("0.00")


def test_resumen_semana_desde_lunes_y_mes_desde_dia_1():
    lunes = date(2026, 11, 30)
    miercoles = date(2026, 12, 2)
    with patch.object(r, "ejecutar", return_value={"n": 1, "total": Decimal("10")}) as ej:
        res = r.resumen_ventas(miercoles)
    desdes = [c[0][1][0] for c in ej.call_args_list]      # hoy, ayer, semana, mes
    assert desdes == [miercoles, date(2026, 12, 1), lunes, date(2026, 12, 1)]
    assert res["hoy"] == (1, Decimal("10"))


def test_ventas_por_dia_rellena_con_ceros():
    hoy = date(2026, 11, 30)
    with patch.object(r, "ejecutar", return_value=[{"dia": hoy, "total": Decimal("80.5")}]):
        datos = r.ventas_por_dia(7, hoy)
    assert len(datos) == 7 and datos[0] == (hoy - timedelta(days=6), Decimal("0.00"))
    assert datos[-1] == (hoy, Decimal("80.5"))
