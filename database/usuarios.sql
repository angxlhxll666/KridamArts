-- Tabla que espera auth_service.py (ajústala a la de Luis Ángel si difiere)
CREATE TABLE IF NOT EXISTS usuarios (
    id_usuario      INT AUTO_INCREMENT PRIMARY KEY,
    nombre_usuario  VARCHAR(50)  NOT NULL UNIQUE,
    nombre_completo VARCHAR(100) NOT NULL DEFAULT '',
    password_hash   VARCHAR(255) NOT NULL,
    rol             ENUM('Administrador','Vendedor') NOT NULL,
    activo          TINYINT(1)   NOT NULL DEFAULT 1
);
