from unittest.mock import patch

import pytest
from mysql.connector import IntegrityError

from app.services import inventario_service as inv


def test_buscar_por_codigo_vacio_no_consulta():
    with patch.object(inv, "ejecutar") as ej:
        assert inv.buscar_por_codigo("   ") is None
    ej.assert_not_called()


def test_buscar_por_codigo_inexistente_devuelve_none():
    with patch.object(inv, "ejecutar", return_value=None):
        assert inv.buscar_por_codigo("000") is None


def test_buscar_por_codigo_usa_parametros():
    with patch.object(inv, "ejecutar", return_value={"id_producto": 4}) as ej, \
         patch.object(inv, "obtener_producto", return_value="P") as op:
        assert inv.buscar_por_codigo(" 7501 ") == "P"
    sql, params = ej.call_args[0]
    assert "%s" in sql and params == ("7501",)
    op.assert_called_once_with(4)


def test_fijar_existencias_valida():
    for malo in (-1, 2.5, "3", None):
        with pytest.raises(ValueError):
            inv.fijar_existencias(1, malo)


def test_codigo_repetido_da_mensaje_claro_y_vacio_guarda_null():
    with patch.object(inv, "ejecutar", side_effect=IntegrityError("dup")):
        with pytest.raises(ValueError):
            inv.guardar_codigo_barras(1, "123")
    with patch.object(inv, "ejecutar", return_value=1) as ej:
        inv.guardar_codigo_barras(1, "  ")
    assert ej.call_args[0][1] == (None, 1)


def test_detalle_inventario_convierte_nulos():
    filas = [{"id_producto": 1, "codigo_barras": None, "stock_minimo": 2},
             {"id_producto": 2, "codigo_barras": "750", "stock_minimo": 3}]
    with patch.object(inv, "ejecutar", return_value=filas):
        d = inv.detalle_inventario()
    assert d[1] == {"codigo_barras": "", "stock_minimo": 2}
    assert d[2] == {"codigo_barras": "750", "stock_minimo": 3}
