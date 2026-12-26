#!/usr/bin/env python3
"""Una aventura de DAAD jugada con texto: se le da una orden y devuelve lo que contesta. Tambien pone el juego en la localidad que se quiera.

Las teclas no se pulsan: cuando el interprete pide una (0xC2C6 o 0xC2D1), se le contesta con ella. Uso: partida.py a|b [orden ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import modulos  # noqa: E402
from maquina import Maquina  # noqa: E402

LETRA, TECLA, TECLA_TIEMPO, PAUSA, DESCRIBE, LINEA_NUEVA, OTRA = 0xC4E4, 0xC2C6, 0xC2D1, 0xC2E1, 0xB132, 0xC482, 0xB041
DE_LINEA = (0xC0D4, 0xC0BE)                                      # a donde vuelve la tecla cuando se pide una linea
MARCAS, OBJETOS = 0xD0C5, 0xD1C5
ESP = A.Daad.ESP


def base(cara):
    return A.Daad(A.memoria([(modulos.crudo("aventura_" + cara), 0x100), (modulos.crudo("dibujos_" + cara), modulos.org("dibujos_" + cara))]), {})


class Juego:
    def __init__(self, cara, titulo=False):
        self.cara, self.g, self.texto = cara, Maquina().carga(cara), ""
        self.al_pulsar = None                                    # si se pone, se llama cada vez que el juego espera una tecla suelta
        self.reinicios = 0                                       # las veces que ha vuelto al principio
        self.hasta_linea(1 if titulo else 0)
        self.reinicios = 0

    def marca(self, n):
        return self.g.mem[MARCAS + n]

    def pon_marca(self, n, v):
        self.g.mem[MARCAS + n] = v

    def pon_objeto(self, n, sitio):
        """252, en ninguna parte; 253, puesto; 254, encima. Lleva la cuenta de la marca 1."""
        self.pon_marca(1, self.marca(1) + (sitio == 254) - (self.g.mem[OBJETOS + n] == 254))
        self.g.mem[OBJETOS + n] = sitio

    def _tecla(self, c):
        z = self.g.z
        z.a, z.f = c, z.f & 0xFE | (z.pc == TECLA_TIEMPO)          # con tiempo, el acarreo dice que ha habido tecla
        z.pc, z.sp = self.g.w(z.sp), z.sp + 2

    def hasta_linea(self, sueltas=0, para=(), tope=400_000_000):
        """Sigue hasta que el juego pide una linea. Contesta con un espacio a cada tecla suelta; con sueltas=n, se para en la numero n."""
        n = 0
        while True:
            p = self.g.hasta_pc(LETRA, TECLA, TECLA_TIEMPO, PAUSA, LINEA_NUEVA, OTRA, *para, tope=tope)
            if p in para:
                return self
            if p == LETRA:
                c = self.g.z.a & 0x7F
                self.texto += ESP.get(c, chr(c)) if c >= 16 else ""
            elif p == OTRA:
                self.reinicios += 1
            elif p == LINEA_NUEVA:
                self.texto += "\n"
            elif p == PAUSA:                                     # PAUSE: que no espere
                self._tecla(0)
            elif self.g.w(self.g.z.sp) in DE_LINEA:
                return self
            else:
                n += 1
                if self.al_pulsar:
                    self.al_pulsar(self)
                if n == sueltas:
                    return self
                self.texto += " "
                self._tecla(32)

    def orden(self, t):
        """Escribe la orden y RETURN; devuelve lo que dice el juego."""
        for c in t:
            self._tecla(ord(c))
            self.hasta_linea()
        self.texto = ""
        self._tecla(13)
        self.hasta_linea()
        return " ".join(self.texto.split())

    def a(self, localidad, luz=True):
        """Lleva el juego a esa localidad y la describe, como la orden GOTO seguida de DESC."""
        g = self.g
        self.pon_marca(38, localidad)
        if luz:
            self.pon_marca(0, 0)
        g.z.sp = g.w(0xCFCB)
        g.z.pc = DESCRIBE
        self.texto = ""
        return self


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    j = Juego(sys.argv[1])
    print("[%d] %s" % (j.marca(38), " ".join(j.texto.split())))
    for o in sys.argv[2:]:
        print("> %s\n[%d] %s" % (o, j.marca(38), ""), end="")
        r = j.orden(o)
        print("\r[%d] %s" % (j.marca(38), r))
