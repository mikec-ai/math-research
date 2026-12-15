"""Reproduce the classification of all collision patterns of span at most 8."""

from certificate import bounds, check
from independent import crossing
from strips import F, search


def balanced(d, a):
    b = d - a
    square = b <= 2
    u = 2 * (((a - 1) * (a - 2) + (b - 1) * (b - 2)) // 6)
    for v, sign in [(0, 0)] if square else [(u, -1), (u + 2, 1)]:
        values = []
        for z in range(100, 101 + 2 * d):
            x = (z * z - z - v) // 2
            check(v % 2 == 0 and x >= d)
            values.append(F(x, x + z, d, a, a))
        if square:
            check(not any(values))
        else:
            check(sign * values[0] > 0)
            while values:
                check(sign * values[0] >= 0)
                values = [y - x for x, y in zip(values, values[1:])]
    for z in range(d, 100):
        x = z * (z - 1) // 2
        check(crossing(z - d, d, a, a) == (x if square and x >= d else None))


def verify(d):
    caps = bounds(d) if d > 2 else {}
    total = 0
    hits = set()
    for a in range(1, d):
        for c in range(1, d - a + 1):
            total += 1
            if a < c:
                for t in range(1 + (2 * a * d - a * a - c * c - 1) // (c - a)):
                    check(crossing(t, d, a, c) is None)
            elif a == c:
                balanced(d, a)
            else:
                U = caps[a, c]
                check(U >= 4096)
                C, count, solutions = search(d, a, c, U)
                print(d, a, c, len(str(U)), C, count, solutions, flush=True)
                hits.update((a, c, n, x) for n, x in solutions)
    check(total == d * (d - 1) // 2)
    expected = {3: {(2, 1, 19, 7)}, 5: {(3, 1, 52, 21)}}.get(d, set())
    check(hits == expected)
    print("PASS", d, total, "patterns", flush=True)


if __name__ == "__main__":
    for d in range(2, 9):
        verify(d)
