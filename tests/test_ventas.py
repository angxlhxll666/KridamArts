from datetime import datetime
from decimal import Decimal
from unittest.mock import MagicMock, patch

import pytest

from app.models.producto import Producto
from app.models.usuario import ROL_VENDEDOR, Usuario
from app.services import venta_service as v
from app.services.carrito import Carrito

USUARIO = Usuario(1, "ana", "Ana", ROL_VENDEDOR)


def prod(id=1, nombre="Jarrón", precio="100.00", existencias=5, activo=True):
    return Producto(id, nombre, Decimal(precio), 1, "Barro", existencias=existencias,
                    activo=activo)


# ------------------------------------------------------------ carrito
def test_agregar_acumula_y_calcula_total():
    c = Carrito()
    c.agregar(prod(1, precio="100.00"), 2)
    c.agregar(prod(1, precio="100.00"))
    c.agregar(prod(2, "Taza", "35.50", 10), 2)
    assert c.total == Decimal("371.00") and c.total_piezas == 5
    assert len(c.lineas) == 2


def test_no_pasa_de_existencias_ni_acepta_cantidades_malas():
    c = Carrito()
    c.agregar(prod(existencias=2), 2)
    with pytest.raises(ValueError, match="Solo hay 2"):
        c.agregar(prod(existencias=2))
    for malo in (0, -1, 1.5):
        with pytest.raises(ValueError):
            c.agregar(prod(2), malo)
    with pytest.raises(ValueError, match="no está disponible"):
        c.agregar(prod(3, activo=False))


def test_cambiar_quitar_y_vaciar():
    c = Carrito()
    c.agregar(prod(existencias=5), 2)
    c.cambiar_cantidad(1, 4)
    assert c.total == Decimal("400.00")
    with pytest.raises(ValueError):
        c.cambiar_cantidad(1, 6)
    c.cambiar_cantidad(1, 0)
    assert c.esta_vacio
    c.agregar(prod(), 1)
    c.vaciar()
    assert c.esta_vacio


# ------------------------------------------------------------ cobro
def conexion(filas_producto):
    conn, cur = MagicMock(), MagicMock()
    conn.cursor.return_value = cur
    cur.fetchone.side_effect = filas_producto
    cur.lastrowid = 12
    return conn, cur


def carrito_con(*items):
    c = Carrito()
    for p, n in items:
        c.agregar(p, n)
    return c


def fila(precio="100.00", cantidad=5, activo=1):
    return {"precio": precio, "activo": activo, "cantidad": cantidad}


def test_calcular_cambio():
    assert v.calcular_cambio(Decimal("80.00"), "100") == Decimal("20.00")
    with pytest.raises(ValueError, match="Faltan"):
        v.calcular_cambio(Decimal("80.00"), "50")
    with pytest.raises(ValueError):
        v.calcular_cambio(Decimal("80.00"), "abc")


def test_validaciones_antes_de_tocar_la_base():
    with patch.object(v, "get_connection") as gc:
        with pytest.raises(ValueError, match="vacío"):
            v.cobrar(Carrito(), USUARIO, "Efectivo", 10)
        c = carrito_con((prod(), 1))
        with pytest.raises(ValueError, match="Método"):
            v.cobrar(c, USUARIO, "Cheque")
        with pytest.raises(ValueError, match="monto recibido"):
            v.cobrar(c, USUARIO, "Efectivo")
        with pytest.raises(ValueError, match="Faltan"):
            v.cobrar(c, USUARIO, "Efectivo", 50)
        gc.assert_not_called()


def test_cobro_exitoso_guarda_descuenta_y_vacia():
    conn, cur = conexion([fila(cantidad=5), fila("35.50", 10)])
    c = carrito_con((prod(1), 2), (prod(2, "Taza", "35.50", 10), 1))
    esperada = MagicMock()
    with patch.object(v, "get_connection", return_value=conn), \
            patch.object(v, "obtener_venta", return_value=esperada) as ov:
        res = v.cobrar(c, USUARIO, "Efectivo", "300")
    assert res is esperada
    ov.assert_called_once_with(12)
    sqls = [x[0][0] for x in cur.execute.call_args_list]
    assert sum("UPDATE inventario" in s for s in sqls) == 2
    assert sum("INSERT INTO detalle_ventas" in s for s in sqls) == 2
    venta_params = next(x[0][1] for x in cur.execute.call_args_list
                        if "INSERT INTO ventas" in x[0][0])
    assert venta_params[2:5] == (Decimal("235.50"), Decimal("300.00"), Decimal("64.50"))
    conn.commit.assert_called_once()
    conn.rollback.assert_not_called()
    assert c.esta_vacio


def test_sin_existencias_hace_rollback_y_conserva_el_carrito():
    conn, cur = conexion([fila(cantidad=1)])      # alguien más compró antes
    c = carrito_con((prod(existencias=5), 3))
    with patch.object(v, "get_connection", return_value=conn):
        with pytest.raises(ValueError, match="No hay suficientes"):
            v.cobrar(c, USUARIO, "Tarjeta")
    conn.rollback.assert_called_once()
    conn.commit.assert_not_called()
    assert not any("INSERT" in x[0][0] or "UPDATE inventario" in x[0][0]
                   for x in cur.execute.call_args_list)
    assert not c.esta_vacio
    conn.close.assert_called_once()


def test_precio_cambiado_o_producto_inactivo():
    for f, msg in [(fila(precio="120.00"), "cambió"), (fila(activo=0), "ya no está")]:
        conn, _ = conexion([f])
        c = carrito_con((prod(), 1))
        with patch.object(v, "get_connection", return_value=conn):
            with pytest.raises(ValueError, match=msg):
                v.cobrar(c, USUARIO, "Tarjeta")
        conn.rollback.assert_called_once()


def test_transferencia_cobra_exacto():
    conn, cur = conexion([fila()])
    c = carrito_con((prod(), 1))
    with patch.object(v, "get_connection", return_value=conn), \
            patch.object(v, "obtener_venta"):
        v.cobrar(c, USUARIO, "Transferencia")
    params = next(x[0][1] for x in cur.execute.call_args_list if "INSERT INTO ventas" in x[0][0])
    assert params[1] == "Transferencia"
    assert params[2:5] == (Decimal("100.00"), Decimal("100.00"), Decimal("0.00"))


def test_tarjeta_cobra_exacto():
    conn, cur = conexion([fila()])
    c = carrito_con((prod(), 1))
    with patch.object(v, "get_connection", return_value=conn), \
            patch.object(v, "obtener_venta"):
        v.cobrar(c, USUARIO, "Tarjeta")
    params = next(x[0][1] for x in cur.execute.call_args_list if "INSERT INTO ventas" in x[0][0])
    assert params[2:5] == (Decimal("100.00"), Decimal("100.00"), Decimal("0.00"))


def test_obtener_venta_arma_el_recibo():
    cab = {"id_venta": 7, "fecha": datetime(2026, 12, 1, 10, 0), "id_usuario": 1,
           "vendedor": "ana", "metodo_pago": "Efectivo", "total": "235.50",
           "monto_recibido": "300.00", "cambio": "64.50", "estado": "Completada"}
    det = [{"id_producto": 1, "nombre": "Jarrón", "cantidad": 2,
            "precio_unitario": "100.00", "subtotal": "200.00"}]
    with patch.object(v, "ejecutar", side_effect=[cab, det]):
        venta = v.obtener_venta(7)
    assert venta.folio == "000007" and venta.cambio == Decimal("64.50")
    assert venta.detalles[0].subtotal == Decimal("200.00")
    with patch.object(v, "ejecutar", return_value=None):
        assert v.obtener_venta(99) is None
