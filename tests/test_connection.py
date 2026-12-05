import os

from app.db import connection


def test_env_lee_valores_con_comillas(tmp_path, monkeypatch):
    (tmp_path / ".env").write_text('DB_PASSWORD_PRUEBA="abc 123!"\n# nota\nOTRA=x y\n', encoding="utf-8")
    monkeypatch.setattr(connection, "RAIZ", tmp_path)
    monkeypatch.setattr(connection, "_cargado", False)
    monkeypatch.delenv("DB_PASSWORD_PRUEBA", raising=False)
    monkeypatch.delenv("OTRA", raising=False)
    connection._cargar_env()
    assert os.environ["DB_PASSWORD_PRUEBA"] == "abc 123!"
    assert os.environ["OTRA"] == "x y"
    os.environ.pop("DB_PASSWORD_PRUEBA", None)
    os.environ.pop("OTRA", None)
