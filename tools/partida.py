"""El juego en el emulador: la clave, los menus y un combate."""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina, VUELTA  # noqa: E402

FICHA_1, FICHA_2, ARBITRO = 0x61C6, 0x61D6, 0x61E6
X, Y, MARCAS, DONDE, TARDA, GOLPE, ENERGIA, DANIO, DISTANCIA, POSTURA = 0, 1, 2, 3, 5, 6, 7, 8, 9, 15
CLAVE, ACERTADA, CURSOR, SEGUNDOS, MINUTOS, CUENTA = 0xA337, 0x0316, 0xA5A2, 0x0314, 0x0313, 0x030B
DOS, ASALTO, RIVAL, GANA = 0xA402, 0xA404, 0xA40A, 0xA418
GOLPES_1, CAIDAS_1, CAIDAS_2, GOLPES_2, PUNTOS = 0xA40E, 0xA40F, 0xA410, 0xA411, 0x6192
SPARRING, HERNANDO, DE_LORENZI, JACOBSEN, CASSI, WHITAKER = range(6)
BASE = {}


def cuadros(g, n):
    for _ in range(n):
        g.un_cuadro()


def toca(g, *t, n=6, vuelta=None):
    v = vuelta or (lambda k: cuadros(g, k))
    g.pulsa(*t)
    v(n)
    g.pulsa()
    v(10)


def pon2(g, a, v):
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8 & 255


def hasta(g, f, tope=6000, vuelta=None):
    for k in range(tope):
        if f(g):
            return k
        (vuelta or (lambda q: cuadros(g, q)))(1)
    raise RuntimeError("no llega")


def en_la_clave():
    """Recien cargado, con la pregunta en pantalla. Solo hay una maquina a la vez."""
    if "clave" not in BASE:
        g = BASE["g"] = Maquina()
        g.carga()
        cuadros(g, 120)
        BASE["clave"] = g.guarda()
    g = BASE["g"].vuelve(BASE["clave"])
    g.pulsa()
    return g


def contesta(g, clave, vuelta=None):
    pos = g.mem[CURSOR]
    for s in clave:
        while pos // 5 < s // 5:
            toca(g, "abajo", vuelta=vuelta)
            pos += 5
        while pos // 5 > s // 5:
            toca(g, "arriba", vuelta=vuelta)
            pos -= 5
        while pos < s:
            toca(g, "derecha", vuelta=vuelta)
            pos += 1
        while pos > s:
            toca(g, "izquierda", vuelta=vuelta)
            pos -= 1
        toca(g, "RETURN", vuelta=vuelta)


def en_el_menu():
    if "menu" not in BASE:
        g = en_la_clave()
        contesta(g, bytes(g.mem[CLAVE:CLAVE + 4]))
        cuadros(g, 500)
        BASE["menu"] = g.guarda()
    g = BASE["g"].vuelve(BASE["menu"])
    g.pulsa()
    return g


def combate(rival=SPARRING, dos=False):
    """Hasta la primera imagen del combate; el rival se pone en la memoria, como lo deja el combate anterior"""
    k = ("combate", rival, dos)
    if k not in BASE:
        g = en_el_menu()
        g.mem[RIVAL] = rival
        if dos:
            toca(g, "1")
            cuadros(g, 80)
        else:                                                 # dos veces, para que coja al rival y siga siendo uno
            for _ in range(2):
                toca(g, "1")
                cuadros(g, 80)
        toca(g, "0")
        for n in range(4000):
            if g.un_cuadro(VUELTA) == VUELTA:
                break
            if n % 40 == 0:
                g.pulsa("espacio")
            elif n % 40 == 10:
                g.pulsa()
        else:
            raise RuntimeError("no empieza")
        g.pulsa()
        BASE[k] = g.guarda()
    g = BASE["g"].vuelve(BASE[k])
    g.pulsa()
    return g


def frente_a_frente(g, x1=20, x2=26, y=18):
    """Los dos a un paso, en la misma linea"""
    for f, x in ((FICHA_1, x1), (FICHA_2, x2)):
        g.mem[f + X], g.mem[f + Y] = x, y
    return g


def pega(rival, ataca, donde, tapa, danio, guardia=False, separa=5):
    """La energia que le queda, de 64, al que recibe ese golpe (0x7C12). ataca: 1 o 2"""
    g = combate(rival)
    g.hasta_pc(VUELTA)
    g.z.iff = 0
    frente_a_frente(g, 20, 20 + separa)
    a, b = (FICHA_1, FICHA_2) if ataca == 1 else (FICHA_2, FICHA_1)
    for x, y in ((FICHA_1, FICHA_2), (FICHA_2, FICHA_1)):
        g.mem[x + MARCAS] &= 3
        g.z.iy = y
        g.llama(0x7934, ix=x)                                 # que se miren
    g.mem[0xA408] = ataca - 1
    g.mem[b + MARCAS] |= 4 if guardia else 0
    g.mem[a + DONDE], g.mem[b + DONDE], g.mem[a + DANIO], g.mem[b + ENERGIA] = donde, tapa, danio, 64
    g.z.iy = b
    g.llama(0x7C12, ix=a)
    return g.mem[b + ENERGIA]
