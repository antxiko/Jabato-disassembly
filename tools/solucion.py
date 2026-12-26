#!/usr/bin/env python3
"""Juega entera la solucion de cada parte (src/solucion_*.txt) y dice, orden a orden, donde esta el jugador y que contesta el juego.

El juego echa dados: si una orden sale mal por eso, se dice. Uso: solucion.py a|b [orden desde la que ensenar]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from partida import Juego  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def ordenes(cara):
    with open(os.path.join(RAIZ, "src", "solucion_%s.txt" % cara), encoding="utf-8") as f:
        return [x.strip() for x in f if x.strip() and not x.startswith("#")]


def juega(cara, cada=None):
    """[(orden, localidad, texto)]; cada(juego, orden) se llama despues de cada una."""
    j = Juego(cara)
    r = [("", j.marca(38), " ".join(j.texto.split()))]
    for o in ordenes(cara):
        t = j.orden(o)
        r.append((o, j.marca(38), t.rstrip("> ")))
        if "me aburro" in t or "me estoy aburriendo" in t:       # Fideo se va al azar, una de cada cien veces: hay que llamarlo otra vez
            t = j.orden('DIGO A FIDEO "SIGUEME"')
            r.append(('DIGO A FIDEO "SIGUEME"', j.marca(38), t.rstrip("> ")))
        if cada:
            cada(j, o)
        if j.reinicios:
            break
    return j, r


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    d = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    for i, (o, l, t) in enumerate(juega(sys.argv[1])[1]):
        if i >= d:
            print("%3d %-34s [%2d] %s" % (i, o, l, t))
