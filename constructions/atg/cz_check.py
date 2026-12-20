"""Independent exact checks for CZ.md. Run with Python 3.10 or later.

Enumerate unlabelled partitions of all eight row letters. Unused letters may
be added to any part with weight zero. No quotient by Walsh symmetries.
"""

from fractions import Fraction as Q
from itertools import combinations
from math import gcd

X = range(8)
H = tuple(tuple((-1) ** ((x & y).bit_count()) for y in X) for x in X)


def partitions(prefix, used, groups):
    if len(prefix) == 8:
        if used == groups:
            yield prefix
        return
    if used + 8 - len(prefix) < groups:
        return
    for i in range(min(used + 1, groups)):
        yield from partitions(prefix + (i,), max(used, i + 1), groups)


def reduce_row(basis, row):
    """Eliminate over Q, clearing integer content after each operation."""
    for index, old in basis.items():
        if row[index]:
            row = tuple(old[index] * a - row[index] * b for a, b in zip(row, old))
            g = gcd(*row)
            if g > 1:
                row = tuple(x // g for x in row)
    return row


def test(groups, bins, frequencies):
    # On each singleton column the weighted sum is the same nonzero number
    # on every part. Impose equality before testing that it can be nonzero.
    basis = {}
    for i in range(1, groups):
        signs = tuple((b == 0) - (b == i) for b in bins)
        for y in frequencies:
            row = reduce_row(basis, tuple(signs[x] * H[x][y] for x in X))
            if any(row):
                basis[next(x for x in X if row[x])] = row
    for y in frequencies:
        common = tuple(H[x][y] if bins[x] == 0 else 0 for x in X)
        if not any(reduce_row(basis, common)):
            return "zero pairing"

    if groups == 4:
        # Two singleton p rows can agree, after rescaling, on at most four
        # letters. Each of five q groups would have to meet the same half.
        possible = [
            bins[x] for x in X if any(reduce_row(basis, tuple(int(t == x) for t in X)))
        ]
        if sum(possible.count(i) == 1 for i in range(4)) >= 2:
            return "two singleton rows"
        # Otherwise check whether the total of the row vectors is forced
        # orthogonal to every remaining column. It must pair to 4 with q.
        if all(
            not any(reduce_row(basis, tuple(H[x][y] for x in X)))
            for y in X
            if y not in frequencies
        ):
            return "orthogonal total"
    raise AssertionError((bins, frequencies, basis))


def exclude(groups, singles, expected):
    counters = {}
    for bins in partitions((0,), 1, groups):
        for frequencies in combinations(X, singles):
            kind = test(groups, bins, frequencies)
            counters[kind] = counters.get(kind, 0) + 1
    if sum(counters.values()) != expected:
        raise AssertionError("incomplete search")
    print(f"CZ ({groups},{9 - groups}) excluded in {expected} cases: {counters}")


def witness():
    p = ((0, 2), (1, 2), (2, 2), (3, 2), (2, 4), (3, 1), (2, -4), (3, -1))
    q = ((0, 3), (2, -1), (2, 3), (3, 9), (1, 3), (3, -9), (3, 3), (2, 1))
    for i in range(4):
        for j in range(4):
            a = sum(
                Q(u * H[x][y] * v, 6)
                for x, (a, u) in enumerate(p)
                for y, (b, v) in enumerate(q)
                if (a, b) == (i, j)
            )
            if a != 1:
                raise AssertionError((i, j, a))
    print("CZ (4,4) attained: 16 exact block sums")


if __name__ == "__main__":
    witness()
    exclude(3, 4, 966 * 70)
    exclude(4, 2, 1701 * 28)
