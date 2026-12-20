"""Run finite checks of the incidence map and a counterexample to a relaxed target."""

from itertools import combinations, combinations_with_replacement, product
from math import isqrt, log2


def require(ok, msg):
    if not ok:
        raise RuntimeError(msg)


def test_squares():
    pool = [i * i for i in range(10)]
    examples = points = peak = 0
    for n in range(2, len(pool) + 1):
        for A in combinations(pool, n):
            S = {a + b for a in A for b in A}
            require(len(S) >= 2 * n - 1, "small set bound")
            k = (n - 1) // 3
            positive = [a for a in A if a]
            X, Y, Z = positive[:k], positive[k : 2 * k], positive[2 * k : 3 * k]
            fibers = {}
            for a, b, c, d in product(A, X, Y, Z):
                u, v, w = a + b, a + c, a + d
                require(0 < u < v < w and {u, v, w} <= S, "anchors")
                x, y = isqrt(a), isqrt(b * c * d)
                require(
                    x * x == a and y * y == (u - x * x) * (v - x * x) * (w - x * x),
                    "curve",
                )
                f = fibers.setdefault((u, v, w), set())
                require((x, y) not in f, "failed to distinguish two tuples")
                f.add((x, y))
            total = sum(map(len, fibers.values()))
            require(total == n * k**3, "incidence count")
            peak = max(peak, max(map(len, fibers.values()), default=0))
            points += total
            examples += 1
    print(f"Green 60: {examples} sets, {points} tuples, largest observed fiber {peak}.")
    # A deliberate repeated fiber. The two bases are 0 and 60².
    # The same three sums admit two tuples and give two distinct curve points.
    u, v, w = 61**2, 65**2, 68**2
    shared = set()
    for x, p, q, r in [(0, 61, 65, 68), (60, 11, 25, 32)]:
        require(
            (x * x + p * p, x * x + q * q, x * x + r * r) == (u, v, w), "repeated fiber"
        )
        y = p * q * r
        require(y * y == (u - x * x) * (v - x * x) * (w - x * x), "two-point fiber")
        shared.add((x, y))
    require(len(shared) == 2, "wrong point count")
    print(
        f"Extra repeated fiber {(u, v, w)} gives the distinct points {sorted(shared)}."
    )
    print("Finite examples only. No estimate of the uniform constant is inferred.")


def plus(a, b):
    return tuple(int(x) + int(y) for x, y in zip(a, b, strict=True))


def test_codes():
    P, Q = ("00", "01", "10"), ("00", "11")
    A = [p + q for p, q in product(P, Q)]
    B = [q + p for q, p in product(Q, P)]
    require(len({plus(a, b) for a, b in product(A, B)}) == 36, "cross collision")
    # The restricted four-index tensor must be the product of two identities.
    for a, b, c, d in product(A, B, A, B):
        require((plus(a, b) == plus(c, d)) == (a == c and b == d), "tensor")
    seen = {}
    collision = None
    for a, b in combinations_with_replacement(A, 2):
        s = plus(a, b)
        if s in seen:
            collision = (seen[s], (a, b))
            break
        seen[s] = (a, b)
    require(collision is not None, "missing internal collision")
    print("Green 31: 36 different cross sums, 1296 tensor entries checked.")
    print(f"Within the first set, {collision[0]} and {collision[1]} collide.")
    print(f"Balanced rate in the relaxed problem is log2(6)/4 = {log2(6) / 4:.9f}.")


if __name__ == "__main__":
    test_squares()
    test_codes()
