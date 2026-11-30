from unittest.mock import MagicMock, patch

import pytest

from app.models.usuario import ROL_ADMIN, ROL_VENDEDOR
from app.services import auth_service as a


def fila(activo=1, rol=ROL_VENDEDOR, password="secreto1"):
    return {"id_usuario": 1, "nombre_usuario": "ana", "nombre_completo": "Ana",
            "rol": rol, "activo": activo, "password_hash": a.hash_password(password)}


def conexion(fetchone=None, fetchall=None, lastrowid=7):
    conn, cur = MagicMock(), MagicMock()
    conn.cursor.return_value = cur
    cur.fetchone.return_value = fetchone
    cur.fetchall.return_value = fetchall
    cur.lastrowid = lastrowid
    return conn, cur


def test_hash_distinto_cada_vez_y_verifica():
    h1, h2 = a.hash_password("abc123"), a.hash_password("abc123")
    assert h1 != h2 and "abc123" not in h1
    assert a.verificar_password("abc123", h1)
    assert not a.verificar_password("otra", h1)
    assert not a.verificar_password("abc123", "basura")


def test_login_correcto():
    conn, _ = conexion(fetchone=fila())
    with patch.object(a, "get_connection", return_value=conn):
        u = a.autenticar("ana", "secreto1")
    assert u and u.nombre_usuario == "ana" and not hasattr(u, "password_hash")
    conn.close.assert_called_once()


@pytest.mark.parametrize("f,pwd", [(fila(), "mal"), (None, "x"), (fila(activo=0), "secreto1")])
def test_login_rechazado(f, pwd):
    conn, _ = conexion(fetchone=f)
    with patch.object(a, "get_connection", return_value=conn):
        assert a.autenticar("ana", pwd) is None


def test_sesion_y_permisos():
    s = a.Sesion()
    assert not s.puede_ver("vender")
    conn, _ = conexion(fetchone=fila(rol=ROL_VENDEDOR))
    with patch.object(a, "get_connection", return_value=conn):
        assert s.iniciar("ana", "secreto1")
    assert s.puede_ver("vender") and not s.puede_ver("estadisticas")
    s.cerrar()
    assert not s.activa


def test_crear_usuario_valida_y_guarda():
    with pytest.raises(ValueError):
        a.crear_usuario("", "secreto1", ROL_ADMIN)
    with pytest.raises(ValueError):
        a.crear_usuario("bob", "123", ROL_ADMIN)
    with pytest.raises(ValueError):
        a.crear_usuario("bob", "secreto1", "Jefe")
    conn, cur = conexion()
    with patch.object(a, "get_connection", return_value=conn):
        assert a.crear_usuario("bob", "secreto1", ROL_VENDEDOR) == 7
    sql, params = cur.execute.call_args[0]
    assert "%s" in sql and "secreto1" not in params


def test_usuario_duplicado():
    conn, cur = conexion()
    cur.execute.side_effect = a.IntegrityError("dup")
    with patch.object(a, "get_connection", return_value=conn):
        with pytest.raises(ValueError, match="Ya existe"):
            a.crear_usuario("bob", "secreto1", ROL_VENDEDOR)


def test_no_desactivar_ultimo_admin():
    admin = fila(rol=ROL_ADMIN)
    conn, cur = conexion()
    cur.fetchone.side_effect = [admin, {"n": 1}]
    with patch.object(a, "get_connection", return_value=conn):
        with pytest.raises(ValueError, match="administrador"):
            a.desactivar_usuario(1)
