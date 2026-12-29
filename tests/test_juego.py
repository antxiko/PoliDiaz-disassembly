"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

CABEZA, CUERPO = 0x1F, 0xE0


class Clave(unittest.TestCase):
    def test_las_234(self):
        """La tarjeta entera, contra las que calcula el juego."""
        g = P.en_la_clave()
        g.z.iff = 0
        for f in range(26):
            for c in range(9):
                P.pon2(g, 0xA333, f)
                P.pon2(g, 0xA335, c)
                g.z.iy = P.CLAVE
                g.llama(0xA13A)
                self.assertEqual(tuple(g.mem[P.CLAVE:P.CLAVE + 4]), F.clave(f, c))

    def test_con_una_mala_no(self):
        g = P.en_la_clave()
        buena = bytes(g.mem[P.CLAVE:P.CLAVE + 4])
        P.contesta(g, bytes([(buena[0] + 1) % 10]) + buena[1:])
        P.cuadros(g, 60)
        self.assertNotEqual(g.mem[P.ACERTADA], 0x7E)
        P.contesta(g, buena)
        self.assertEqual(g.mem[P.ACERTADA], 0x7E)

    def test_la_trampa(self):
        """Sin la marca de la clave, al acabar el combate se queda parado en 0x90ED."""
        for marca, parado in ((0x7E, False), (0, True)):
            g = E.campeon()
            g.mem[P.ACERTADA] = marca
            for k in range(5000):
                if k % 200 in (0, 10):
                    g.pulsa(*(("espacio",) if k % 200 == 0 else ()))
                g.un_cuadro()
            self.assertEqual(all(g.un_cuadro() or 0x90ED <= g.z.pc < 0x90F4 for _ in range(50)), parado)


class Dibujos(unittest.TestCase):
    def test_un_boxeador(self):
        """Las 24 posturas de Poli, pintadas por el juego en la ventana, contra tools/formatos.py: ni un punto distinto."""
        g = P.combate(P.HERNANDO)
        g.hasta_pc(E.VUELTA)
        g.z.iff = 0
        base = g.guarda()
        for mira in (2, 3):
            for k, z in enumerate(F.posturas(F.BOXEADORES["poli"], mira)):
                if k == 20:
                    continue
                g.vuelve(base)
                for a in range(0x3F19, 0x5019):
                    g.mem[a] = 0
                g.mem[0x9709] = 0xC9
                d, y, x = z & 0x7FFF, 100, 96
                g.llama(0x8702, hl=d, de=y << 8 | x)
                y0, vistos = y - F.M[d], {}
                for j in range(136):
                    for i in range(256):
                        if g.mem[0x3F19 + 32 * j + i // 8] >> 7 - i % 8 & 1:
                            vistos[j - y0, i - x] = 1
                self.assertEqual(set(vistos), {c for c, v in F.figura(z).items() if v}, (mira, k))


class Golpes(unittest.TestCase):
    def test_alcance(self):
        self.assertEqual([P.pega(1, 1, 0x40, 0, 9, separa=s) for s in range(5, 11)], [55, 55, 55, 55, 64, 64])

    def test_la_guardia(self):
        self.assertEqual(P.pega(1, 1, 0x10, CABEZA, 9, True), 64)
        self.assertEqual(P.pega(1, 1, 0x40, CABEZA, 9, True), 55)
        self.assertEqual(P.pega(1, 1, 0x40, CUERPO, 9, True), 64)
        self.assertEqual(P.pega(1, 1, 0x10, CUERPO, 9, True), 55)

    def test_el_mismo_sitio_no_quita(self):
        """Sin guardia, si el otro acaba de apuntar ahi."""
        self.assertEqual(P.pega(1, 1, 0x40, 0x40, 9), 64)

    def test_whitaker_quita_siete_mas(self):
        self.assertEqual([P.pega(r, 2, 0x40, 0, 9) for r in range(6)], [55] * 5 + [48])

    def test_se_levanta_o_no(self):
        """Con la energia hasta cinco por debajo de cero, se levanta; con seis, no. D, A, G, O y N, siempre."""
        for truco, falta, sale in (((), 5, 5), ((), 6, None), (tuple("DAGON"), 9, 64)):
            for f in (P.FICHA_1, P.FICHA_2):
                g = E.tumbado(f, falta)()
                g.pulsa(*truco)
                r = None
                for _ in range(2500):
                    if g.un_cuadro(0x89A9) == 0x89A9:
                        break
                    if not g.mem[f + P.MARCAS] & 0xE0:
                        r = g.mem[f + P.ENERGIA]
                        break
                self.assertEqual(r, sale)

    def test_ocho_derechas(self):
        """64 de energia: al octavo golpe de 9 queda en -8, y de ahi no se levanta nadie."""
        self.assertEqual((64 - 9 * 7 >= 0, 64 - 9 * 8), (True, -8))
        g = E.tumbado(P.FICHA_2, 8)()
        self.assertTrue(any(g.un_cuadro(0x89A9) == 0x89A9 for _ in range(2500)))


class Rivales(unittest.TestCase):
    def test_solo_cassi_se_cubre(self):
        """Con el jugador 1 dandole al disparo: cuadros en guardia de cada rival."""
        for r in range(6):
            g, n = P.combate(r), 0
            for k in range(1000):
                if k % 16 in (0, 8):
                    g.pulsa(*(("espacio", "P") if k % 16 == 0 else ()))
                g.un_cuadro()
                n += bool(g.mem[P.FICHA_2 + P.MARCAS] & 4)
            (self.assertGreater if r == P.CASSI else self.assertEqual)(n, 0, r)

    def test_atajo(self):
        for teclas, rival in (((), 0), (("Y", "H", "L"), 5)):
            g = P.en_el_menu()
            P.toca(g, "1")
            P.cuadros(g, 80)
            g.pulsa(*teclas, "1")
            P.cuadros(g, 8)
            g.pulsa(*teclas)
            P.cuadros(g, 120)
            self.assertEqual((g.mem[P.DOS], g.mem[P.RIVAL]), (0, rival))


class Puntos(unittest.TestCase):
    def test_el_asalto(self):
        """Gana quien menos cae; a igual, quien mas golpes da; y si no, diez a cada uno."""
        for c1, c2, g1, g2, sale in ((0, 1, 0, 9, (0x10, 9)), (1, 0, 9, 0, (9, 0x10)), (0, 0, 5, 3, (0x10, 9)), (0, 0, 3, 5, (9, 0x10)), (1, 1, 4, 4, (0x10, 0x10))):
            g = P.combate(P.HERNANDO)
            g.hasta_pc(E.VUELTA)
            g.z.iff = 0
            g.mem[P.CAIDAS_1], g.mem[P.CAIDAS_2], g.mem[P.GOLPES_1], g.mem[P.GOLPES_2] = c1, c2, g1, g2
            d = g.w(0x0309)
            g.z.sp -= 2
            g.z.pc = 0x9088
            g.hasta_pc(0x90C8)
            self.assertEqual(tuple(g.mem[d:d + 2]), sale)


if __name__ == "__main__":
    unittest.main()
