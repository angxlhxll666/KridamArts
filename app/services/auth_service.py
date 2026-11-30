"""Login y gestión de usuarios (HU-01, HU-02, HU-11).

La UI (Sebastián) solo debe llamar a estas funciones; aquí no hay nada
de interfaz. Las consultas usan parámetros (%s) para evitar inyección SQL.
"""
import hashlib
import hmac
import os

from mysql.connector import IntegrityError

from app.db.connection import get_connection
from app.models.usuario import ROL_ADMIN, ROL_VENDEDOR, ROLES, Usuario

ITERACIONES = 200_000
MIN_PASSWORD = 6

# Vistas que puede abrir cada rol (HU-02). Los nombres coinciden con views/.
PERMISOS = {
    ROL_ADMIN: {"productos", "vender", "recibo", "transacciones",
                "estadisticas", "usuarios"},
    ROL_VENDEDOR: {"productos", "vender", "recibo"},
}

_COLUMNAS = "id_usuario, nombre_usuario, nombre_completo, rol, activo"


# ---------------------------------------------------------------- contraseñas
def hash_password(password: str) -> str:
    """Devuelve 'pbkdf2_sha256$iteraciones$sal$hash' (todo en hex)."""
    sal = os.urandom(16)
    h = hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), sal, ITERACIONES)
    return f"pbkdf2_sha256${ITERACIONES}${sal.hex()}${h.hex()}"


def verificar_password(password: str, almacenado: str) -> bool:
    try:
        _, iteraciones, sal, esperado = almacenado.split("$")
        h = hashlib.pbkdf2_hmac(
            "sha256", password.encode("utf-8"),
            bytes.fromhex(sal), int(iteraciones),
        )
        return hmac.compare_digest(h.hex(), esperado)
    except (ValueError, AttributeError):
        return False


_HASH_FALSO = hash_password("no-existe")  # para igualar tiempos si el usuario no existe


# ------------------------------------------------------------------ utilidades
def _a_usuario(fila: dict) -> Usuario:
    return Usuario(
        id=fila["id_usuario"],
        nombre_usuario=fila["nombre_usuario"],
        nombre_completo=fila["nombre_completo"] or "",
        rol=fila["rol"],
        activo=bool(fila["activo"]),
    )


def _ejecutar(sql: str, params: tuple = (), *, uno=False, todos=False, escribir=False):
    """Abre conexión, ejecuta una consulta y siempre la cierra."""
    conn = get_connection()
    try:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, params)
        if escribir:
            conn.commit()
            return cur.lastrowid if cur.lastrowid else cur.rowcount
        if uno:
            return cur.fetchone()
        if todos:
            return cur.fetchall()
    finally:
        conn.close()


def _validar_datos(nombre_usuario: str, password: str | None, rol: str):
    if not nombre_usuario or not nombre_usuario.strip():
        raise ValueError("El nombre de usuario es obligatorio.")
    if password is not None and len(password) < MIN_PASSWORD:
        raise ValueError(f"La contraseña debe tener al menos {MIN_PASSWORD} caracteres.")
    if rol not in ROLES:
        raise ValueError("Rol no válido.")


# ----------------------------------------------------------------------- login
def autenticar(nombre_usuario: str, password: str) -> Usuario | None:
    """HU-01. Devuelve el Usuario si las credenciales son válidas y está
    activo; si no, None (sin decir cuál de los dos datos falló)."""
    fila = _ejecutar(
        f"SELECT {_COLUMNAS}, password_hash FROM usuarios WHERE nombre_usuario = %s",
        (nombre_usuario.strip(),), uno=True,
    )
    if fila is None:
        verificar_password(password, _HASH_FALSO)
        return None
    if not verificar_password(password, fila["password_hash"]):
        return None
    if not fila["activo"]:
        return None
    return _a_usuario(fila)


class Sesion:
    """Guarda quién inició sesión. La UI usa la instancia `sesion`."""

    def __init__(self):
        self.usuario: Usuario | None = None

    def iniciar(self, nombre_usuario: str, password: str) -> bool:
        self.usuario = autenticar(nombre_usuario, password)
        return self.usuario is not None

    def cerrar(self):
        self.usuario = None

    @property
    def activa(self) -> bool:
        return self.usuario is not None

    def puede_ver(self, vista: str) -> bool:
        """HU-02: ¿el rol actual puede abrir esta vista?"""
        return self.usuario is not None and vista in PERMISOS.get(self.usuario.rol, set())

    def vistas_permitidas(self) -> set[str]:
        return set(PERMISOS.get(self.usuario.rol, set())) if self.usuario else set()


sesion = Sesion()


# --------------------------------------------------------------------- usuarios
def crear_usuario(nombre_usuario: str, password: str, rol: str,
                  nombre_completo: str = "") -> int:
    """HU-11. Devuelve el id del usuario nuevo."""
    _validar_datos(nombre_usuario, password, rol)
    try:
        return _ejecutar(
            "INSERT INTO usuarios (nombre_usuario, nombre_completo, password_hash, rol, activo) "
            "VALUES (%s, %s, %s, %s, 1)",
            (nombre_usuario.strip(), nombre_completo.strip(), hash_password(password), rol),
            escribir=True,
        )
    except IntegrityError:
        raise ValueError("Ya existe un usuario con ese nombre.") from None


def listar_usuarios(solo_activos: bool = False) -> list[Usuario]:
    sql = f"SELECT {_COLUMNAS} FROM usuarios"
    if solo_activos:
        sql += " WHERE activo = 1"
    filas = _ejecutar(sql + " ORDER BY nombre_usuario", todos=True)
    return [_a_usuario(f) for f in filas]


def obtener_usuario(id_usuario: int) -> Usuario | None:
    fila = _ejecutar(f"SELECT {_COLUMNAS} FROM usuarios WHERE id_usuario = %s",
                     (id_usuario,), uno=True)
    return _a_usuario(fila) if fila else None


def _admins_activos() -> int:
    fila = _ejecutar(
        "SELECT COUNT(*) AS n FROM usuarios WHERE rol = %s AND activo = 1",
        (ROL_ADMIN,), uno=True)
    return fila["n"]


def actualizar_usuario(id_usuario: int, nombre_completo: str, rol: str) -> None:
    actual = obtener_usuario(id_usuario)
    if actual is None:
        raise ValueError("El usuario no existe.")
    if rol not in ROLES:
        raise ValueError("Rol no válido.")
    if actual.es_admin and actual.activo and rol != ROL_ADMIN and _admins_activos() <= 1:
        raise ValueError("Debe quedar al menos un administrador activo.")
    _ejecutar("UPDATE usuarios SET nombre_completo = %s, rol = %s WHERE id_usuario = %s",
              (nombre_completo.strip(), rol, id_usuario), escribir=True)


def cambiar_password(id_usuario: int, nueva_password: str) -> None:
    if len(nueva_password) < MIN_PASSWORD:
        raise ValueError(f"La contraseña debe tener al menos {MIN_PASSWORD} caracteres.")
    _ejecutar("UPDATE usuarios SET password_hash = %s WHERE id_usuario = %s",
              (hash_password(nueva_password), id_usuario), escribir=True)


def desactivar_usuario(id_usuario: int) -> None:
    """No se borra: sus ventas deben seguir ligadas a él."""
    actual = obtener_usuario(id_usuario)
    if actual is None:
        raise ValueError("El usuario no existe.")
    if actual.es_admin and actual.activo and _admins_activos() <= 1:
        raise ValueError("Debe quedar al menos un administrador activo.")
    _ejecutar("UPDATE usuarios SET activo = 0 WHERE id_usuario = %s",
              (id_usuario,), escribir=True)


def activar_usuario(id_usuario: int) -> None:
    _ejecutar("UPDATE usuarios SET activo = 1 WHERE id_usuario = %s",
              (id_usuario,), escribir=True)
