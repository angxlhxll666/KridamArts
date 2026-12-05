import csv
from datetime import date, datetime
from decimal import Decimal


def _texto(valor) -> str:
    if valor is None:
        return ""
    if isinstance(valor, datetime):
        return valor.strftime("%Y-%m-%d %H:%M")
    if isinstance(valor, date):
        return valor.strftime("%Y-%m-%d")
    if isinstance(valor, Decimal):
        return f"{valor:.2f}"
    return str(valor)


def exportar_csv(ruta, columnas, filas) -> int:
    """Escribe un CSV que Excel abre con acentos. Devuelve cuántas filas guardó."""
    with open(ruta, "w", newline="", encoding="utf-8-sig") as f:
        escritor = csv.writer(f)
        escritor.writerow([titulo for _, titulo in columnas])
        for fila in filas:
            escritor.writerow([_texto(fila.get(clave)) for clave, _ in columnas])
    return len(filas)
