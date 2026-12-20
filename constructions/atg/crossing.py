"""Exact small checks of the controlled family and two-copy trace obstruction."""

from fractions import Fraction as Q
from itertools import product


def unit(n):
    return [[Q(i == j) for j in range(n)] for i in range(n)]


def mul(a, b):
    return [
        [sum(x * y for x, y in zip(row, col, strict=True)) for col in zip(*b)]
        for row in a
    ]


def inverse(a):
    n = len(a)
    m = [list(map(Q, row)) + u for row, u in zip(a, unit(n), strict=True)]
    for j in range(n):
        k = next(i for i in range(j, n) if m[i][j])
        m[j], m[k] = m[k], m[j]
        m[j] = [v / m[j][j] for v in m[j]]
        for i in range(n):
            if i != j:
                m[i] = [x - m[i][j] * y for x, y in zip(m[i], m[j])]
    b = [row[n:] for row in m]
    assert mul(a, b) == mul(b, a) == unit(n)
    return b


def traces(k, n, other=False):
    """S_A and V_2, swapping A with B first when requested.

    Independent implementation by expanding the two partial traces. K is
    indexed by (a,b) on its rows and (a',b') on its columns.
    """
    if other:
        perm = [j * n + i for i, j in product(range(n), repeat=2)]
        k = [[k[i][j] for j in perm] for i in perm]
    inv = inverse(k)
    # Trace out the A index between the inverse and the crossing first.
    # Keep d and e open for the exchange between the two copies.
    pairs = list(product(range(n), repeat=2))
    terms = {
        (i, j, b, c, d, e): sum(
            inv[i * n + b][a * n + d] * k[a * n + e][j * n + c] for a in range(n)
        )
        for i, j, b, c, d, e in product(range(n), repeat=6)
    }
    s = [
        [
            sum(
                terms[i, u, b, c, d, e] * terms[j, v, c, b, e, d]
                for b, c, d, e in product(range(n), repeat=4)
            )
            for u, v in pairs
        ]
        for i, j in pairs
    ]
    assert sum(s[j * n + i][i * n + j] for i, j in pairs) == n**3
    squared = mul(s, s)
    return s, sum(squared[j * n + i][i * n + j] for i, j in pairs)


def example():
    blocks = [
        [[5, 0, 0], [0, 5, 0], [0, 0, 5]],
        [[3, -4, 0], [4, 3, 0], [0, 0, 5]],
        [[5, 0, 0], [0, 3, -4], [0, 4, 3]],
    ]
    pairs = list(product(range(3), repeat=2))
    k = [[blocks[i][b][c] if i == j else 0 for j, c in pairs] for i, b in pairs]
    assert [[v % 2 for v in row] for row in k] == unit(9)
    assert traces(k, 3)[1] == 3**5
    opposite = traces(k, 3, other=True)[1]
    relatives = [mul(inverse(x), y) for x, y in product(blocks, repeat=2)]
    commutators = [
        mul(mul(x, y), mul(inverse(x), inverse(y)))
        for x, y in product(relatives, repeat=2)
    ]
    assert sum(z[i][i] for z in commutators for i in range(3)) == opposite < 3**5
    print(f"Three-letter crossing V2(A) = 243, V2(B) = {opposite} < 243.")


def binary():
    k = unit(4)
    k[0][3] = k[3][0] = 2
    pairs = list(product(range(2), repeat=2))
    expected = [
        [Q(4 * (i == u and j == v) + 16 * (i == v and j == u), 9) for u, v in pairs]
        for i, j in pairs
    ]
    for other in (False, True):
        assert traces(k, 2, other) == (expected, Q(352, 27))
    print("Binary W'2 both swaps give S = (4I+16P)/9, V2 = 352/27 < 32.")


if __name__ == "__main__":
    binary()
    example()
