"""Verify fixed-span a>c bounds with the Python standard library."""

from fractions import Fraction as Q
from pathlib import Path
import gzip
import json


def check(b):
    if not b:
        raise ValueError("certificate rejected")


def add(*terms):
    r = {}
    for p in terms:
        for k, v in p.items():
            r[k] = r.get(k, 0) + v
    return {k: v for k, v in r.items() if v}


def mul(*terms):
    r = one
    for p in terms:
        t = {}
        for (i, j), v in r.items():
            for (k, power), w in p.items():
                m = i + k, j + power
                t[m] = t.get(m, 0) + v * w
        r = add(t)
    return r


one = {(0, 0): 1}
neg = {(0, 0): -1}
z = {(0, 1): 1}


def fall(r, d):
    return mul(
        *[
            add((z if i < d - r else one), {(1, 0): -(i if i < d - r else i - (d - r))})
            for i in range(d)
        ]
    )


def parse(data):
    p = {(i, j): Q(n, d) for i, j, n, d in data}
    check(all(i >= 0 and j >= 0 for i, j in p))
    return add(p)


def norm(p):
    return sum(abs(v) * 4**j for (i, j), v in p.items())


def constant(p):
    return {k: v for k, v in p.items() if k[0] == 0}


def verify(d, a, c, N, e, L, b, U, A, B):
    D = d * (d - 1) // 2
    check(2 <= a < d and 1 <= c < a and a + c <= d and d < e < N)
    F = add(fall(0, d), fall(d, d), mul(neg, add(fall(c, d), fall(d - a, d))))
    check(all(v.denominator == 1 and i + j <= D for (i, j), v in U.items()))
    check(constant(L) == one and 2 * e * norm(add(L, neg)) < N)
    # Weighted norm of the partial derivatives of F_z on the unit s disk and |z|<=4.
    lips = sum(
        abs(v) * j * (i * 4 ** (j - 1) + (j - 1) * 4 ** max(0, j - 2))
        for (i, j), v in F.items()
        if j
    )
    check(lips < e)
    rem = add(mul(b, F), mul(add(L, mul(neg, z)), U))
    check(all(i > D for i, j in rem))
    V = {(i - D - 1, j): v for (i, j), v in rem.items()}
    check(2 * e * (N * norm(constant(V)) + norm(V)) < N * N)
    P = add(mul(A, F), mul(B, V))
    check(constant(P) in (one, add(one, z)))
    check(norm(P) < N)


def bounds(d):
    path = Path(__file__).with_name(f"span{d}.json.gz")
    rows = json.loads(gzip.decompress(path.read_bytes()))
    want = {(a, c) for a in range(2, d) for c in range(1, a) if a + c <= d}
    check(len(rows) == len(want) and {(r[0], r[1]) for r in rows} == want)
    ret = {}
    for a, c, N, e, *data in rows:
        verify(d, a, c, N, e, *map(parse, data))
        ret[a, c] = N
    return ret
