"""El juego ejecutado (tools/maquina.py), comparado con lo que dicen los listados. Hace falta la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import modulos  # noqa: E402
import solucion  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import Juego  # noqa: E402


class Carga(unittest.TestCase):
    def test_las_dos_cintas(self):
        """RUN"CAS:" deja en la memoria la base de datos, los dibujos y el interprete de los listados."""
        for c in "ab":
            g = Maquina().carga(c)
            for m in ("aventura_" + c, "dibujos_" + c):
                o = modulos.org(m)
                self.assertEqual(bytes(g.mem[o:o + modulos.tam(m)]), modulos.crudo(m), m)
            i = modulos.crudo("interprete")
            self.assertEqual(bytes(g.mem[0xB00A:0xB000 + len(i)]), i[10:])


class Solucion(unittest.TestCase):
    def test_primera_parte(self):
        """Se acaba, y con el anillo puesto la clave es Loxiko."""
        _j, r = solucion.juega("a")
        self.assertEqual(r[-1][1], 41)
        self.assertIn("Inexes Loxiko!", r[-1][2])

    def test_sin_el_anillo(self):
        """Sin el anillo se acaba igual, y la clave es Fretha."""
        o = [x for x in solucion.ordenes("a") if "ANILLO" not in x]
        j = Juego("a")
        for x in o:
            t = j.orden(x)
            if "me estoy aburriendo" in t:
                j.orden('DIGO A FIDEO "SIGUEME"')
        self.assertIn("Inexes Fretha!", t)

    def test_segunda_parte(self):
        _j, r = solucion.juega("b")
        self.assertEqual(r[-1][1], 53)
        self.assertIn("Endus Totallis", r[-1][2])


class Claves(unittest.TestCase):
    def test_las_dos_claves(self):
        """Las dos abren la segunda parte; solo con Loxiko se empieza con el anillo puesto."""
        for clave, sitio in (("INEXES FRETHA", 252), ("INEXES LOXIKO", 253)):
            j = Juego("b")
            j.orden(clave)
            self.assertEqual((j.marca(38), j.g.mem[0xD1C5 + 15]), (10, sitio))

    def test_otra_clave(self):
        j = Juego("b")
        self.assertIn("Clave incorrecta", j.orden("INEXES PEPE"))
        self.assertEqual(j.marca(38), 1)


class Secretos(unittest.TestCase):
    def test_ad(self):
        j = Juego("a")
        t = j.orden("AD")
        for x in ("Ingredientes de una paella", "Computer illiteracy is not terminal", "Borrad inmediatamente todo esto"):
            self.assertIn(x, t)

    def test_el_adoquin_vuelve(self):
        """Con el ank, al petrificar el escarabajo aparece el adoquin de la primera parte dentro de la piramide."""
        v = []
        solucion.juega("b", lambda k, o: v.append(k.g.mem[0xD1C5 + 5]))
        self.assertIn(36, v)

    def test_la_cria(self):
        """A la pantalla numero 51 la cria te mata, salvo que vaya dentro de la petaca."""
        for dentro in (False, True):
            j = Juego("b")
            j.orden("INEXES LOXIKO")
            j.pon_objeto(14, 2 if dentro else 254)
            j.pon_marca(65, 49)
            j.orden("MIRAR")
            t = j.orden("MIRAR")
            self.assertEqual("desgarra la yugular" in t, not dentro)


if __name__ == "__main__":
    unittest.main()
