from decimal import Decimal
from unittest.mock import patch

import pytest

from app.services import producto_service as p


def fila_producto(**kw):
    base = {"id_producto": 1, "nombre": "Jarrón", "descripcion": None, "precio": "250.00",
            "imagen": None, "id_categoria": 2, "categoria": "Barro", "id_artesano": None,
            "activo": 1, "existencias": 4}
    base.update(kw)
    return base


def test_precio_y_nombre_se_validan():
    for nombre, precio, cat in [("", 10, 1), ("A", "abc", 1), ("A", 0, 1),
                                ("A", -5, 1), ("A", "nan", 1), ("A", 10, None)]:
        with pytest.raises(ValueError):
            p.crear_producto(nombre, precio, cat)


def test_crear_producto_guarda_y_crea_inventario():
    with patch.object(p, "ejecutar", side_effect=[9, 1]) as ej:
        assert p.crear_producto("  Jarrón ", "250.5", 2) == 9
    sql1, params1 = ej.call_args_list[0][0]
    assert "%s" in sql1 and params1[0] == "Jarrón" and params1[2] == Decimal("250.50")
    assert "inventario" in ej.call_args_list[1][0][0]


def test_categoria_duplicada():
    with patch.object(p, "ejecutar", side_effect=p.IntegrityError("dup")):
        with pytest.raises(ValueError, match="Ya existe"):
            p.crear_categoria("Barro")
    with pytest.raises(ValueError):
        p.crear_categoria("   ")


def test_no_elimina_categoria_con_productos():
    with patch.object(p, "ejecutar", return_value={"n": 3}):
        with pytest.raises(ValueError, match="productos asignados"):
            p.eliminar_categoria(1)


def test_elimina_categoria_vacia():
    with patch.object(p, "ejecutar", side_effect=[{"n": 0}, 1]) as ej:
        p.eliminar_categoria(1)
    assert "DELETE" in ej.call_args_list[1][0][0]


def test_listar_filtra_y_convierte():
    with patch.object(p, "ejecutar", return_value=[fila_producto(existencias=0)]) as ej:
        res = p.listar_productos("jar", id_categoria=2)
    sql, params = ej.call_args[0]
    assert "LIKE" in sql and params == ("%jar%", 2)
    assert res[0].precio == Decimal("250.00") and res[0].agotado


def test_eliminar_producto_con_ventas_solo_desactiva():
    llamadas = []

    def falso(sql, params=(), **kw):
        llamadas.append(sql)
        if sql.startswith("DELETE"):
            raise p.IntegrityError("fk")
        return 1

    with patch.object(p, "ejecutar", side_effect=falso):
        assert p.eliminar_producto(1) == "desactivado"
    assert any("activo = 0" in s for s in llamadas)


def test_eliminar_producto_sin_ventas():
    with patch.object(p, "ejecutar", return_value=1):
        assert p.eliminar_producto(1) == "eliminado"
