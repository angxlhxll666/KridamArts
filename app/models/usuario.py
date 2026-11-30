from dataclasses import dataclass

ROL_ADMIN = "Administrador"
ROL_VENDEDOR = "Vendedor"
ROLES = (ROL_ADMIN, ROL_VENDEDOR)


@dataclass
class Usuario:
    id: int
    nombre_usuario: str
    nombre_completo: str
    rol: str
    activo: bool = True

    @property
    def es_admin(self) -> bool:
        return self.rol == ROL_ADMIN
