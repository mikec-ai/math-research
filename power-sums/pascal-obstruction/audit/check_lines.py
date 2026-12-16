"""Finite control for the necessary exceptional lines in literature.md."""

from math import gcd, prod


def falling(x, k):
    return prod(range(x - k + 1, x + 1))


def count_lines(d, k):
    seen = set()
    starts = 0
    q = 10000
    target = falling(q, k)
    for u in range((d+2*k-1)//(2*k), (3*d)//(4*k)+1):
        for v in range(u+1, (3*d)//(4*k)+1):
            if gcd(u, v) != 1:
                continue
            for h in range(d-(k-1)*u):
                for ell in range(d-(k-1)*v):
                    starts += 1
                    key = (u, v, v*h-u*ell)
                    if key in seen:
                        continue
                    seen.add(key)
                    x, y = h + u*q, ell + v*q
                    assert d <= x and x+d <= y < 2*x
                    assert gcd(falling(x, d), falling(y, d)) % target == 0
    assert 0 < starts <= 2*k*len(seen)
    return starts, len(seen)


if __name__ == "__main__":
    print("d k starts lines")
    for d in [32, 64]:
        for k in [3, 4]:
            print(d, k, *count_lines(d, k))
