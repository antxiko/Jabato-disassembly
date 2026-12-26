#!/usr/bin/env python3
"""Que trozo de la cinta es cada listado, y donde se ejecuta o se usa.

Los seis ficheros BIN de cada cara llevan detras de los datos el programa que los pone en su sitio: cada BIN son dos listados. La cola de cada uno
trae dos bytes de mas, que no lee nadie.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
# listado: (cara, fichero, desde, cuantos bytes, direccion donde se usa, que es)
MODULOS = {
    "ranuras": ("a", "13_slots", 0, 161, 0x9000, "busca donde esta la RAM"),
    "portada": ("a", "11_jab_", 0, 7272, 0x9E98, "la pantalla de carga y el programa que la ensena"),
    "interprete": ("a", "19_dmx", 0, 0x20C5, 0xB000, "el interprete DAAD, igual en las dos partes"),
    "sube_interprete": ("a", "19_dmx", 0x20C5, 31, 0xDAC5, "lleva el interprete a su sitio y lo arranca"),
    "aventura_a": ("a", ("15_p0", "17_p1"), 0, (0x3F00, 0x2B09), 0x0100, "la base de datos de la primera parte"),
    "aventura_b": ("b", ("11_p0", "13_p1"), 0, (0x3F00, 0x2F12), 0x0100, "la base de datos de la segunda parte"),
    "dibujos_a": ("a", "21_dmg1", 0, 0x3156, 0x7EAA, "los dibujos de la primera parte"),
    "dibujos_b": ("b", "17_dmg2", 0, 0x3182, 0x7E7E, "los dibujos de la segunda parte"),
    "sube_datos_0": ("a", "15_p0", 0x3F00, 33, 0xC700, "lleva a la pagina 0 el primer trozo de la base de datos"),
    "sube_datos_1a": ("a", "17_p1", 0x2B09, 33, 0xB309, "lleva a la pagina 1 el segundo trozo (primera parte)"),
    "sube_datos_1b": ("b", "13_p1", 0x2F12, 33, 0xB712, "lleva a la pagina 1 el segundo trozo (segunda parte)"),
    "sube_dibujos_a": ("a", "21_dmg1", 0x3156, 35, 0xB956, "lleva los dibujos a su sitio y sigue (primera parte)"),
    "sube_dibujos_b": ("b", "17_dmg2", 0x3182, 35, 0xB982, "lleva los dibujos a su sitio y sigue (segunda parte)"),
}
CODIGO = [m for m in MODULOS if m.split("_")[0] not in ("aventura", "dibujos")]
DATOS = [m for m in MODULOS if m not in CODIGO]
# cada fichero de cada cara, con los listados que lo hacen
FICHEROS = {
    "a": [("11_jab_", ["portada"]), ("13_slots", ["ranuras"]), ("15_p0", ["aventura_a:0", "sube_datos_0"]), ("17_p1", ["aventura_a:1", "sube_datos_1a"]),
          ("19_dmx", ["interprete", "sube_interprete"]), ("21_dmg1", ["dibujos_a", "sube_dibujos_a"])],
    "b": [("07_jab_", ["portada"]), ("09_slots", ["ranuras"]), ("11_p0", ["aventura_b:0", "sube_datos_0"]), ("13_p1", ["aventura_b:1", "sube_datos_1b"]),
          ("15_dmx", ["interprete", "sube_interprete"]), ("17_dmg2", ["dibujos_b", "sube_dibujos_b"])]}


def lee(*p):
    with open(os.path.join(*p), "rb") as f:
        return f.read()


def cuerpo(cara, f):
    return lee(W, "cinta_" + cara, f + ".bin")[6:]


def crudo(m):
    c, f, d, n, _o, _q = MODULOS[m]
    if isinstance(f, tuple):
        return b"".join(cuerpo(c, x)[d:d + k] for x, k in zip(f, n))
    return cuerpo(c, f)[d:d + n]


def org(m):
    return MODULOS[m][4]


def tam(m):
    n = MODULOS[m][3]
    return sum(n) if isinstance(n, tuple) else n


if __name__ == "__main__":
    import sys
    if sys.argv[1] == "prepara":
        for m in MODULOS:
            b = crudo(m)
            assert len(b) == tam(m), (m, len(b), tam(m))
            with open(os.path.join(W, m + ".raw"), "wb") as f:
                f.write(b)
    elif sys.argv[1] == "org":
        print("0x%04X" % org(sys.argv[2]))
    elif sys.argv[1] == "tam":
        print(tam(sys.argv[2]))
    elif sys.argv[1] == "titulo":
        print("JABATO - MSX (Dinamic) - " + MODULOS[sys.argv[2]][5])
