"""Exact finite counts for frontier.md and residue-review.md, with two negative controls."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product


def samples(stop, largest):
    for n in range(1, largest + 1):
        for a in combinations(range(stop), n):
            triples = list(map(sum, combinations_with_replacement(a, 3)))
            if len(set(triples)) == len(triples):
                yield a


def trial(stop, largest, moduli, widths):
    sets = checks = no_correction = full_lattice = 0
    for a in samples(stop, largest):
        sets += 1
        n = len(a)
        pairs = Counter(x - y for x, y in product(a, repeat=2))
        rows = Counter(x + y - z - w for x, y, z, w in product(a, repeat=4))
        for q in moduli:
            counts = Counter(x % q for x in a)
            v = [sum(k * counts[(r+d) % q] for r, k in counts.items()) for d in range(q)]
            assert sum(k*k for k in v) == sum(k for t, k in rows.items() if t % q == 0)
            for x, y in product(a, repeat=2):
                assert sum(counts[(x+s) % q] * counts[(y+s) % q] for s in range(q)) == v[(y-x) % q]
            for twice_ratio in widths:
                j = twice_ratio * q  # twice the smoothing width L
                den = 3 * j**4  # common denominator of K(t) for integer t

                def kernel(t):
                    return max(2*j - 2*abs(t), 0)**3 - 4*max(j - 2*abs(t), 0)**3

                total = sum(kernel(t) for t in range(-j, j+1, q))
                assert q * (total-kernel(0)) <= den
                if twice_ratio % 2 == 0:
                    assert q * total == den
                if twice_ratio == 3:
                    assert Fraction(q*total, den) == Fraction(244, 243)
                lhs = sum(k*kernel(t) for t, k in rows.items() if t % q == 0)
                correction = sum(k*kernel(t) for t, k in pairs.items() if t % q == 0)
                assert lhs == sum(u*w*kernel(s-t) for s, u in pairs.items() for t, w in pairs.items()
                                  if (s-t) % q == 0)
                assert q*lhs <= 2*n*(den + q*correction)
                no_correction += q*lhs > 2*n*den
                full_lattice += q*total > den
                checks += 1
    print(f'{sets} sets, {checks} checks, {no_correction} failures without correction, '
          f'{full_lattice} failures with full lattice')
    return sets, checks, no_correction, full_lattice


if __name__ == '__main__':
    assert trial(15, 6, range(1, 9), (2, 4, 6)) == (558, 13392, 7280, 0)
    extra = trial(12, 5, range(1, 8), (3, 4, 7))
    assert (extra[0], extra[1], extra[3]) == (236, 4956, 3304)
