#!/usr/bin/env python3
"""La pantalla de carga, los titulos y el dibujo de cada localidad, pintados por el propio juego (tools/partida.py): se escribe la localidad en su marca y
se le manda describirla. Uso: imagenes.py carpeta"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402

DESCRITA, ALTO = 0xB197, 120                                     # detras de la descripcion y antes del proceso 1; las 15 filas de arriba son del dibujo
CLAVE = "INEXES FRETHA"
MUERTE = {"a": (26, 41), "b": ()}                                # aqui se acaba la partida
NO_SON_SITIOS = {"a": (2,), "b": ()}                           # la 2 es el interior de la petaca
SIN_TEXTO = {"a": (), "b": (52, 53)}                           # la guarida de Kepher y el final: lo cuentan los mensajes


def empieza(cara):
    j = P.Juego(cara)
    if cara == "b":
        j.orden(CLAVE)
    return j


def con_dibujo(cara):
    """{localidad: dibujo}: las que tienen texto y su dibujo es de localidad (el bit 7 de su ventana)."""
    d = P.base(cara)
    v = d.w(0xAFF3)
    t = d.tabla("t_localidades", d.n_loc)
    return {n: bool(d.m[v + 6 * n] & 0x80) for n in t if (t[n].strip() or n in SIN_TEXTO[cara]) and n not in NO_SON_SITIOS[cara]}


def sacar(j, m, n):
    """Las 15 filas de arriba en la localidad n, con lo que pinta el proceso 1 si no tiene dibujo propio."""
    g = j.g
    g.vuelve(m)
    for v in (0, 0x2000):                                        # sin el dibujo de antes: algunos no llegan a los lados
        g.vram[v:v + ALTO * 32] = bytes(ALTO * 32)
    j.pon_objeto(0, 254)                                         # con la antorcha encendida
    j.a(n)
    if n in MUERTE.get(j.cara, ()):
        g.hasta_pc(DESCRITA)
    else:
        j.hasta_linea(para=(0xB19C,))                            # detras del proceso 1
    return g.indices()[:ALTO].copy()


def guarda(i, f, escala=2):
    pantalla.a_imagen(i, escala).save(f)


def main(d):
    os.makedirs(d, exist_ok=True)
    for c in "ab":
        j = P.Juego(c, titulo=True)
        guarda(j.g.indices(), os.path.join(d, "titulo_%s.png" % c))
        if c == "a":
            b = modulos.crudo("portada")
            z = b[0xA000 - 0x9E98:0xB800 - 0x9E98]
            at, tab = b[0xB800 - 0x9E98:0xBB00 - 0x9E98], b[0x9F80 - 0x9E98:0xA000 - 0x9E98]
            o = np.zeros((192, 256), np.uint8)
            for y in range(192):
                for x in range(32):
                    p = z[(y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2 | x]
                    k = tab[at[(y >> 3) * 32 + x] & 0x7F]
                    for q in range(8):
                        o[y, 8 * x + q] = k >> 4 if p & 0x80 >> q else k & 15
            guarda(np.where(o == 0, 1, o), os.path.join(d, "carga.png"))
        j = empieza(c)
        m = j.g.guarda()
        for n, hay in con_dibujo(c).items():
            i = sacar(j, m, n)
            guarda(i, os.path.join(d, "loc_%s_%02d.png" % (c, n)))
            if not hay:
                print("sin dibujo propio:", c, n)
    print(len(os.listdir(d)), "imagenes en", d)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
