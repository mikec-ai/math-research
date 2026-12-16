"""Finite controls for lines.md. Run with Python 3 from any directory."""
from collections import Counter
from math import comb, factorial, gcd, prod


def fall(x, k):
    return prod(range(x-k+1, x+1))


def residual(x, y, d, b, c):
    return fall(x, d) + fall(y, d) - sum(fall(x, q)*fall(y, d-q) for q in (b, c))


def rows():
    for n, j, d, b, c, answer in [
        (19, 7, 3, 1, 1, 0), (52, 21, 5, 2, 1, 0),
        (63, 26, 3, 1, 1, -6240), (627, 222, 3, 1, 1, 4483512)
    ]:
        assert residual(j, n-j+d, d, b, c) == answer
        assert (comb(n, j-d) + comb(n, j) == comb(n, j-b) + comb(n, j-c)) == (answer == 0)
    print("Rows 19 and 52 accepted. Near misses 63 and 627 rejected.")


def sliced(d, b, c, k):
    """Coefficients in ascending order obtained by literal convolution."""
    out = [0]*(d+1)
    for q, sign in [(0, 1), (d, 1), (b, -1), (c, -1)]:
        p = [sign]
        for j in list(range(q)) + list(range(k, k+d-q)):
            p = [a-j*t for a, t in zip([0]+p, p+[0])]
        out = [a+t for a, t in zip(out, p)]
    while not out[-1]:
        out.pop()
    return out


def split_control():
    n = double = complete = 0
    max_k = 0
    for d in range(3, 19):
        for b in range(1, d):
            a = d-b
            for c in range(1, min(a, b+1)):
                removed = 1+(-1)**d-(-1)**b-(-1)**c == 0
                for k in range(1-d, d):
                    n += 1
                    p = sliced(d, b, c, k)
                    lead = (a-c)*k-a*b-c*(d-c)
                    if lead:
                        assert len(p) == d and p[-1] == lead
                    else:
                        double += 1
                        assert len(p) == d-1 and p[-1] == a*(k-b)*(d-c)*(k-c) > 0
                    # Strip the optional line and all grid roots with multiplicities.
                    if removed:
                        divisor = k+d-1
                        q = [p[-1]//2]
                        for v in reversed(p[1:-1]):
                            q.append((v+divisor*q[-1])//2)
                        q.reverse()
                        assert p == [2*x-divisor*y for x, y in zip([0]+q, q+[0])]
                        p = q
                    for h in range(max(0, k), min(d, d+k)):
                        while len(p) > 1:
                            div = [p[-1]]
                            for v in reversed(p[1:-1]):
                                div.append(v+h*div[-1])
                            if p[0]+h*div[-1]:
                                break
                            p = div[::-1]
                    if len(p) == 1:
                        complete += 1
                        max_k = max(max_k, abs(k))
    assert double and complete and max_k
    print(n, "difference lines,", double, "double losses,", complete, "complete, max |k|", max_k)


def repair():
    # Large stress case b=c=1. This shape has no removed line.
    d = 256
    fac = [factorial(i) for i in range(d+1)]
    dx = [(-1)**(d-1-h)*fac[h]*fac[d-1-h] for h in range(d)]
    short = [(-1)**(d-2-h)*fac[h]*fac[d-2-h] for h in range(d-1)]
    # For l=d-1 only (0,d-1) is on F. Differentiate the residual there separately.
    cells = {(h, l): (dx[h], dx[l]-2*h*short[l]) for h in range(d) for l in range(d-1)}
    cells[0, d-1] = (dx[0]-2*fac[d-1], dx[d-1])
    assert all(x+y for x, y in cells.values())
    counts = Counter(h-l for h, l in cells)
    full = {k for k, count in counts.items() if count == d-1}
    assert full == {0, 1}  # Uniform weights violate both equalities.
    m = 2*max(map(abs, full))+1
    centers = range(9, 17)  # Wider than the asymptotic patch. Check each line directly.
    scale = len(centers)
    changes = Counter()
    for k in full:
        for h in centers:
            for i, j in [(0, 0), (1, 0), (0, 1), (1, 1)]:
                changes[h+i*m, h-k+2*j*m] += (-1)**(i+j)
    assert set(changes) <= set(cells) and set(changes.values()) == {1, -1}
    assert min(scale+v for v in changes.values()) > 0
    repaired = Counter({k: count*scale for k, count in counts.items()})
    for (h, l), v in changes.items():
        repaired[h-l] += v
    assert all(value <= d*scale for value in repaired.values())
    assert all(repaired[k] == d*scale for k in full)
    # S has the real exponent d-2. Using 1/d everywhere would give d-2+1/d.
    assert (d-1)*d*scale-repaired[0] == (d-2)*d*scale
    assert (d-1)*d-counts[0] == (d-2)*d+1
    # Orders of the two endpoint and two repeated mixed products at every cell.
    for (h, l), (x, y) in cells.items():
        assert x and y
        orders = [1, 1, (h == 0)+(l < d-1), (h == 0)+(l < d-1)]
        assert orders.count(min(orders)) >= 2
        if h == l:
            assert l < d-1  # denominator of S supported by the numerator
    for axis in [0, 1]:
        sums = Counter()
        for p, v in changes.items():
            sums[p[axis]] += v
        assert all(v == 0 for v in sums.values())

    # Check primitive directions through every changed cell, including tangencies.
    lines = double = 0
    for r in range(13):
        for s in range(-12, 13):
            if gcd(r, s) != 1 or (r == 0 and s < 0):
                continue
            seen = set()
            for h, l in changes:
                z = s*h-r*l
                if z in seen:
                    continue
                seen.add(z)
                lines += 1
                total = matched = 0
                for sign in (-1, 1):
                    t = 0 if sign == 1 else -1
                    while 0 <= h+t*r < d and 0 <= l+t*s < d:
                        p = h+t*r, l+t*s
                        t += sign
                        if p not in cells:
                            continue
                        x, y = cells[p]
                        order = 1
                        if x*r+y*s == 0:
                            # Verify the quadratic coefficient by multiplying truncated jets.
                            def jet(q):
                                z0, z1, z2 = 1, 0, 0
                                for base, step, length in [(p[0], r, q), (p[1], s, d-q)]:
                                    for i in range(length):
                                        u = base-i
                                        z0, z1, z2 = u*z0, u*z1+step*z0, u*z2+step*z1
                                return z2
                            assert jet(d)+jet(0) != 2*jet(1)
                            order = 2
                            double += 1
                        total += order*(scale+changes[p])
                        matched += order
                assert total <= d*scale
                if matched == d-(r == s):
                    assert total == d*scale
    assert double
    print("Repaired offsets", sorted(full), "on", len(cells), "cells.", lines,
          "crossing lines checked with", double, "double contacts.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions required. Run without -O.")
    rows()
    split_control()
    repair()
