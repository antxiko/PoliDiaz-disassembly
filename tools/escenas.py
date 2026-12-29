#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA  # noqa: E402


class Camara:
    def __init__(self, g, borde=0):
        self.g, self.im, self.t, self.k, self.borde = g, [], [], 0, borde   # borde: puntos de borde que se ven alrededor

    def foto(self):
        i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)
        if self.borde:
            i = np.pad(i, self.borde, constant_values=self.g.vr[7] & 15 or 1)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += 1

    def cuadros(self, n):
        for _ in range(n):
            self.g.un_cuadro()
            self.foto()

    def hasta(self, *pcs, tope=20000):
        """Hasta que el juego pase por una de esas direcciones."""
        for _ in range(tope):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            self.foto()
        raise RuntimeError("no llega a " + " ".join("%04X" % p for p in pcs))

    def vueltas(self, n=1):
        for _ in range(n):
            self.hasta(VUELTA)

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-26s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)



def asienta(g):
    """Dos imagenes, para que la primera foto no sea de antes"""
    P.cuadros(g, 2)
    return g


def en_el_ring(rival=P.HERNANDO, **pone):
    def f():
        g = P.combate(rival)
        g.hasta_pc(VUELTA)
        for k, v in pone.items():
            if k == "juntos":
                P.frente_a_frente(g, *v)
            else:
                g.mem[getattr(P, k)] = v
        return asienta(g)
    return f


def la_clave(c):
    v = c.cuadros
    v(60)
    P.contesta(c.g, bytes(c.g.mem[P.CLAVE:P.CLAVE + 4]), vuelta=v)
    v(150)


def menu(c):
    v = c.cuadros
    v(50)
    for t in ("2", "1", "1"):                                 # controles, el primero, teclado
        P.toca(c.g, t, vuelta=v)
        v(60)
    P.toca(c.g, "4", vuelta=v)
    v(60)
    P.toca(c.g, "1", vuelta=v)
    v(60)
    P.toca(c.g, "1", vuelta=v)
    v(60)


def golpes(c):
    """Cada direccion con el disparo, soltando en medio"""
    v = c.cuadros
    v(30)
    for t in (("Q",), ("P",), ("A",), ("O",), ("Q", "P"), ("Q", "O"), ("A", "P"), ("A", "O")):
        c.g.pulsa("espacio", *t)
        v(10)
        c.g.pulsa()
        v(50)


def guardia(c):
    v = c.cuadros
    v(20)
    P.toca(c.g, "espacio", n=10, vuelta=v)
    v(20)
    for t in ("Q", "P", "O", "A"):
        c.g.pulsa("espacio", t)
        v(10)
        c.g.pulsa()
        v(55)


def caido(c, truco=()):
    c.cuadros(60)
    c.g.pulsa(*truco)
    c.cuadros(620)


def pelea(c):
    """A por el: hacia el otro, y golpes de derecha"""
    g = c.g
    for k in range(75):
        a, b = g.mem[P.FICHA_1:P.FICHA_1 + 2], g.mem[P.FICHA_2:P.FICHA_2 + 2]
        dx, dy = a[0] - b[0], a[1] - b[1]
        lejos = abs(dx) + abs(dy) > 8 or min(abs(dx), abs(dy)) > 2
        if lejos and max(abs(dx), abs(dy)) > 1:
            t = ("Q" if dx > 0 else "A",) if abs(dx) > 2 and (abs(dy) <= 2 or k % 2) else ("P" if dy > 0 else "O",)
            g.pulsa(*t)
            c.cuadros(16)
        else:
            g.pulsa("espacio", "P")
            c.cuadros(10)
        g.pulsa()
        c.cuadros(8)


def hasta_el_final(n):
    def f(c):
        c.g.pulsa()
        c.cuadros(n)
    return f


def con_teclas(n, cada=150):
    """Va pasando los carteles con el espacio"""
    def f(c):
        for k in range(n):
            if k % cada == cada - 10:
                c.g.pulsa("espacio")
            elif k % cada == 0:
                c.g.pulsa()
            c.cuadros(1)
    return f


def a_los_puntos(uno, otro):
    def f():
        g = P.combate(P.HERNANDO)
        g.hasta_pc(VUELTA)
        n = g.mem[0x90D1]
        for k in range(n - 1):
            g.mem[P.PUNTOS + 2 * k], g.mem[P.PUNTOS + 2 * k + 1] = uno[k], otro[k]
        P.pon2(g, 0x0309, P.PUNTOS + 2 * (n - 1))
        g.mem[P.ASALTO], g.mem[P.MINUTOS], g.mem[P.SEGUNDOS] = n, 0, 2
        return asienta(g)
    return f


def fin_de_asalto():
    g = P.combate(P.HERNANDO)
    g.hasta_pc(VUELTA)
    g.mem[P.MINUTOS], g.mem[P.SEGUNDOS] = 0, 2
    return asienta(g)


def campeon():
    """Tras ganar a Whitaker"""
    g = P.combate(P.WHITAKER)
    g.hasta_pc(VUELTA)
    g.mem[P.FICHA_2 + P.ENERGIA], g.mem[P.FICHA_2 + 0xA] = 256 - 9, 5
    g.mem[P.FICHA_2 + P.MARCAS] |= 0x60
    return asienta(g)


def atajo(c):
    v = c.cuadros
    v(30)
    P.toca(c.g, "1", vuelta=v)
    v(60)
    c.g.pulsa("Y", "H", "L", "1")
    v(12)
    c.g.pulsa("Y", "H", "L")
    v(100)
    c.g.pulsa()
    v(30)
    P.toca(c.g, "0", vuelta=v)
    v(120)
    P.toca(c.g, "espacio", vuelta=v)
    v(120)
    P.toca(c.g, "espacio", vuelta=v)
    v(100)


def tumbado(f, falta):
    """Ese, en el suelo, con la energia que falta por debajo de cero"""
    def h():
        g = P.combate(P.HERNANDO)
        g.hasta_pc(VUELTA)
        P.frente_a_frente(g)
        g.mem[f + P.ENERGIA], g.mem[f + 0xA] = 256 - falta, 5
        g.mem[f + P.MARCAS] |= 0x60
        return asienta(g)
    return h


NADA = "nada"
ESCENAS = {
    "clave": (P.en_la_clave, la_clave, NADA),
    "menu": (P.en_el_menu, menu, NADA),
    "atajo": (P.en_el_menu, atajo, NADA),
    "sparring": (en_el_ring(P.SPARRING), pelea, NADA),
    "combate": (en_el_ring(P.HERNANDO), pelea, "que rival toca"),
    "cassi": (en_el_ring(P.CASSI), pelea, "que rival toca"),
    "whitaker": (en_el_ring(P.WHITAKER), pelea, "que rival toca"),
    "golpes": (en_el_ring(P.SPARRING, juntos=(22, 40, 18)), golpes, "donde esta cada uno"),
    "guardia": (en_el_ring(P.SPARRING, juntos=(22, 40, 18)), guardia, "donde esta cada uno"),
    "se_levanta": (tumbado(P.FICHA_1, 3), caido, "la energia y que ha caido"),
    "dagon": (tumbado(P.FICHA_1, 9), lambda c: caido(c, ("D", "A", "G", "O", "N")), "la energia y que ha caido"),
    "ko": (tumbado(P.FICHA_1, 9), con_teclas(1500, 1200), "la energia y que ha caido"),
    "cartel": (fin_de_asalto, con_teclas(2100, 1080), "el reloj"),
    "puntos": (a_los_puntos((10, 9), (9, 10)), con_teclas(1500, 500), "los puntos, el asalto y el reloj"),
    "campeon": (campeon, con_teclas(2400, 700), "que rival toca, su energia y que ha caido"),
}
TOCADO = {k: v[2] for k, v in ESCENAS.items()}


def main(d, cuales):
    os.makedirs(d, exist_ok=True)
    for n in cuales or ESCENAS:
        monta, juega, _t = ESCENAS[n]
        c = Camara(monta())
        try:
            juega(c)
        except (AssertionError, RuntimeError, StopIteration) as e:
            print("MAL", n, repr(e))
        if c.im:
            c.guarda(os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])
