import unittest
from fractions import Fraction

import audit
from verify import UNIT, group, replay


class TestWeights(unittest.TestCase):
    def test_positive(self):
        self.assertEqual(replay(["+ 1 12 9 10"], ["1 2 123"]), (1, 4, 24, 123))
        six = "- 2 15 9 16 33 34"
        self.assertEqual(replay([six], ["1 1 123"]), (1, 6, 34, 246))
        self.assertEqual(audit.forced(group(six)), 2)

    def test_bad_groups(self):
        for line in ("+ 1 12 9 11", "+ 1 12 1 12", "- 1 12 9 10",
                     "+ 1 12 9", "+ 257 3084 2313 2570"):
            with self.assertRaises(ValueError):
                group(line)
        with self.assertRaises(ValueError):
            audit.forced([1, 9, 11, 12])

    def test_bad_weights(self):
        for row in ("1 257 1", "0 1 1", "1 0 1", "1 1 -1", f"1 1 {UNIT//12 + 1}"):
            with self.assertRaises(ValueError):
                replay(["+ 1 12 9 10"], [row])
        # The individual rows fit, but both spend capacity at 9.
        with self.assertRaisesRegex(ValueError, "capacity exceeded at 9"):
            replay(["+ 1 12 9 10", "+ 2 16 9 15"], ["1 1 80000000000", "2 1 60000000000"])

    def test_prefix_gap(self):
        # List all collisions, including repeated summands, through 16.
        edges = set()
        seen = {}
        for a in range(1, 17):
            for b in range(a, 17):
                value = a**3 + b**3
                if value in seen:
                    edges.add(frozenset((*seen[value], a, b)))
                seen[value] = (a, b)
        self.assertEqual(edges, {frozenset([1, 9, 10, 12]), frozenset([2, 9, 15, 16])})
        # If deleting a single root, it must be 9. Two deletions cost at least 2/16.
        self.assertEqual(set.intersection(*map(set, edges)), {9})
        self.assertGreater(Fraction(2,16), Fraction(1,9))
        self.assertEqual(Fraction(1,9)-Fraction(1,12), Fraction(1,36))


if __name__ == '__main__':
    unittest.main()
