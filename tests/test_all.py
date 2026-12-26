import contextlib, io, json, math, unittest
from garden_volume import bags, bed, covers, pot, round_bed
from garden_volume.cli import main


def run(*args):
    out = io.StringIO()
    with contextlib.redirect_stdout(out):
        assert main(list(args)) == 0
    return out.getvalue()


class T(unittest.TestCase):
    def test_shapes(self):
        self.assertAlmostEqual(bed(1, 1, 100), 1000)
        self.assertAlmostEqual(bed(2.4, 1.2, 30), 864)
        self.assertAlmostEqual(round_bed(2, 10), math.pi * 100)
        self.assertAlmostEqual(pot(20, 20, 10), math.pi)
        self.assertLess(pot(30, 22, 28), pot(30, 30, 28))
        self.assertAlmostEqual(covers(bed(3, 2, 5), 5), 6)
        for bad in (0, -1, math.nan, math.inf):
            with self.assertRaises(ValueError):
                bed(bad, 1, 1)

    def test_bags(self):
        self.assertEqual(bags(100, 50), 2)
        self.assertEqual(bags(101, 50), 3)
        self.assertEqual(bags(bed(0.1, 0.3, 10) * 10, 3), 10)

    def test_cli(self):
        self.assertEqual(run("bed", "2,4", "1.2", "30", "--bag", "50"), "864 litres (0.86 m3)\n18 bags of 50 litres\n")
        self.assertAlmostEqual(json.loads(run("bed", "1", "1", "10", "--extra", "10", "--quantity", "2", "--json"))["litres"], 220)
        self.assertEqual(run("covers", "1000", "5"), "20.00 m2\n")
        for bad in (["bed", "0", "1", "1"], ["bed", "1", "1", "1", "--bag", "0"], ["pot", "1", "1", "1", "--quantity", "0"]):
            with self.assertRaises(SystemExit), contextlib.redirect_stderr(io.StringIO()):
                main(bad)


unittest.main()
