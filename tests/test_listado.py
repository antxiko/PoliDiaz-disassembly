"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"cargador": 0xD000, "juego": 0x0100}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        import subprocess
        for m in ORG:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in ORG:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; POLI DIAZ - MSX \(Opera Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_la_clave(self):
        """La formula, contra una que se ha visto pedir al juego, y las 234 de la tarjeta."""
        self.assertEqual(F.clave(2, 2), (2, 0, 0, 9))
        v = [F.clave(f, c) for f in range(26) for c in range(9)]
        self.assertEqual((len(v), {len(x) for x in v}, max(map(max, v))), (234, {4}, 9))

    def test_la_formula_de_golden_basket(self):
        """Es la misma, con otro numero de tarjeta: alli (K, 5) da 2, 1, 4, 5 con la 3."""
        self.assertEqual(F.clave(10, 4, tarjeta=3), (2, 1, 4, 5))

    def test_dibujos_repetidos(self):
        """De Lorenzi y Cassi son los mismos dibujos, y Jacobsen y Whitaker tambien."""
        B = F.BOXEADORES
        self.assertEqual(F.posturas(B["de_lorenzi"]), F.posturas(B["cassi"]))
        self.assertEqual(F.posturas(B["jacobsen"]), F.posturas(B["whitaker"]))
        self.assertNotEqual(F.posturas(B["poli"]), F.posturas(B["poli_entrena"]))

    def test_golpes_y_guardias(self):
        """La derecha quita 9 a cualquier distancia; la guardia de arriba tapa la cabeza (1F)."""
        self.assertEqual([F.golpe(F.GOLPES, 7, d)[1:] for d in range(3)], [(9, 0x40)] * 3)
        self.assertEqual(max(F.golpe(F.GOLPES, k, d)[1] for k in range(1, 9) for d in range(3)), 9)
        self.assertEqual([F.golpe(F.GUARDIAS, 1, d)[2] for d in range(3)], [0x1F] * 3)
        self.assertEqual(F.golpe(F.GUARDIAS, 4, 0)[2], 0xE0)


if __name__ == "__main__":
    unittest.main()
