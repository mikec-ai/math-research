"""Small checks of the exact search machinery. Full proof replay uses verify_spans.py."""

from pathlib import Path
from itertools import product
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "power-sums" / "pascal"))
from certificate import bounds, verify, parse
from strips import lattice, nonpositive, search
from verify_spans import balanced


class PascalTests(unittest.TestCase):
    def test_quadratic(self):
        for a, b, c in product(range(-5, 6), repeat=3):
            got = [
                x for low, r in nonpositive(a, b, c, -13, 20) for x in range(low, r + 1)
            ]
            self.assertEqual(
                got, [x for x in range(-13, 21) if a * x * x + b * x + c <= 0]
            )

    def test_lattice(self):
        for M, m, b, C in [
            (5, 8, -11, 4),
            (1, 2, 0, 9),
            (32, 41, 37, 19),
            (17, 19, 32, 1),
        ]:
            bands = [(3, -C, C), (12, -1, 0)]
            got = sorted(lattice(M, m, b, C, 3, 79, bands))
            want = []
            for x in range(3, 80):
                for y in range(-20, 210):
                    _, low, high = bands[int(x >= 12)]
                    if low * M <= (M * y - m * x - b) * x <= high * M:
                        want.append((x, y))
            self.assertEqual(got, want)

    def test_examples(self):
        for d, a, expected in [(3, 2, [(19, 7)]), (5, 3, [(52, 21)])]:
            self.assertEqual(search(d, a, 1, bounds(d)[a, 1])[2], expected)
        for d in range(2, 9):
            for a in range(1, d // 2 + 1):
                balanced(d, a)

    def test_bad_certificate(self):
        zero = parse([])
        with self.assertRaises(ValueError):
            verify(7, 2, 1, 1000, 10, zero, zero, zero, zero, zero)
