from unittest.mock import MagicMock, patch

from app.db import init_db

TABLAS = ("categorias", "comunidades", "paises", "artesanos", "clientes", "usuarios",
          "metodos_pago", "productos", "detalle_producto", "inventario", "ventas",
          "detalle_ventas")


def test_separar_sentencias_ignora_vacias():
    assert init_db.separar_sentencias("A; B ;\n\n; C;") == ["A", "B", "C"]


def test_esquema_crea_todas_las_tablas():
    texto = (init_db.CARPETA / "schema.sql").read_text(encoding="utf-8")
    for tabla in TABLAS:
        assert f"CREATE TABLE IF NOT EXISTS {tabla} " in texto


def test_datos_de_prueba_son_solo_inserciones():
    texto = (init_db.CARPETA / "seed.sql").read_text(encoding="utf-8")
    sentencias = init_db.separar_sentencias(texto)
    assert len(sentencias) > 10
    assert all(s.startswith("INSERT") for s in sentencias)


def test_datos_de_prueba_traen_200_productos_con_codigo_unico():
    texto = (init_db.CARPETA / "seed.sql").read_text(encoding="utf-8")
    sentencias = init_db.separar_sentencias(texto)
    altas = [s for s in sentencias if s.startswith("INSERT INTO productos ")]
    detalles = [s for s in sentencias if s.startswith("INSERT IGNORE INTO detalle_producto")]
    assert len(altas) == 200 and len(detalles) == 200
    codigos = [s.split("SELECT p.id_producto, '")[1].split("'")[0] for s in detalles]
    assert len(set(codigos)) == 200


def test_inicializar_ejecuta_esquema_y_datos_y_cierra():
    conn, cur = MagicMock(), MagicMock()
    conn.cursor.return_value = cur
    with patch.object(init_db, "get_connection", return_value=conn) as gc:
        esquema, datos = init_db.inicializar()
    gc.assert_called_once_with(con_base_datos=False)
    assert cur.execute.call_count == esquema + datos
    assert esquema > 0 and datos > 0
    conn.commit.assert_called_once()
    conn.close.assert_called_once()


def test_reiniciar_borra_la_base_antes_de_crearla():
    conn, cur = MagicMock(), MagicMock()
    conn.cursor.return_value = cur
    with patch.object(init_db, "get_connection", return_value=conn):
        esquema, datos = init_db.inicializar(reiniciar=True)
    primera = cur.execute.call_args_list[0][0][0]
    assert primera.startswith("DROP DATABASE IF EXISTS")
    assert cur.execute.call_count == esquema + datos + 1


def test_inicializar_sin_datos_no_carga_seed():
    conn, cur = MagicMock(), MagicMock()
    conn.cursor.return_value = cur
    with patch.object(init_db, "get_connection", return_value=conn):
        esquema, datos = init_db.inicializar(con_datos=False)
    assert datos == 0 and cur.execute.call_count == esquema


def test_vistas_calculan_total_y_cambio():
    from app.db.consultas import ejecutar
    for vista in ("v_ventas", "v_detalle_ventas"):
        ejecutar(f"SELECT * FROM {vista} LIMIT 1", uno=True)


def test_tablas_sin_columnas_derivadas():
    from app.db.consultas import ejecutar
    cols = {f["COLUMN_NAME"] for f in ejecutar(
        "SELECT COLUMN_NAME FROM information_schema.COLUMNS "
        "WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME IN ('ventas','detalle_ventas')",
        todos=True)}
    assert not ({"total", "cambio", "subtotal"} & cols)
