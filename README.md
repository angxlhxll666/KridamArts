# KridamArts

Punto de venta para la boutique KRIDAM, dedicada a la venta de artesanías. Permite registrar productos, vender, controlar el inventario, emitir recibos y consultar las ventas. Proyecto de Bases de Datos de la Universidad Politécnica Metropolitana de Hidalgo, desarrollado con Python, MySQL y la metodología SCRUM.

## Requisitos

- Python 3.10 o superior
- MySQL 8 en ejecución

## Instalación

```
git clone https://github.com/angxlhxll666/KridamArts.git
cd KridamArts
pip install -r requirements.txt
```

## Configuración de la base de datos

La conexión usa estas variables de entorno. Si no se definen, se usan los valores de la derecha.

| Variable | Valor por defecto |
|---|---|
| DB_HOST | localhost |
| DB_USER | root |
| DB_PASSWORD | (vacía) |
| DB_NAME | kridamarts |

En PowerShell:

```
$env:DB_PASSWORD = "tu_contraseña"
```

## Puesta en marcha

```
python -m app.db.init_db
python crear_admin.py
python main.py
```

El primer comando crea la base de datos con todas sus tablas y carga productos de prueba. Para crearla sin datos de prueba se agrega `--sin-datos`. El segundo comando crea el usuario administrador con el que se inicia sesión.

Si el esquema cambió respecto a una versión anterior, la base se vuelve a crear con `python -m app.db.init_db --reiniciar` (borra todos los datos) y luego se ejecuta de nuevo `python crear_admin.py`.

## Pruebas

```
python -m pytest
```

## Estructura

```
app/
  database/   esquema y datos de prueba (schema.sql, seed.sql)
  db/         conexión a MySQL e inicialización
  models/     clases de datos
  services/   lógica de negocio
  ui/         interfaz gráfica
tests/        pruebas automáticas
```

## Equipo

- Luis Angel Garcia Orobio
- Esneyder Sebastian Ballato Proa
- Damodar Jesus Rosales Calsin

## Contraseña de MySQL (archivo .env)

Copia `.env.example` como `.env` en la carpeta del proyecto y escribe tu contraseña en `DB_PASSWORD`. El archivo `.env` no se sube a GitHub.

## Ver la base de datos en MySQL Workbench

Database > Reverse Engineer (Ctrl+R), conectarse, elegir la base `kridamarts` y terminar el asistente para obtener el diagrama EER.
