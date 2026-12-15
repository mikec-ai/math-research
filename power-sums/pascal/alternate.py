"""Alternative exact replay for the larger lower gaps at spans 7 and 8."""

from fractions import Fraction as Q
from math import isqrt, prod, comb
from certificate import bounds, check


def fall(x, k):
    return prod(range(x - k + 1, x + 1))


def F(x, y, d, a, c):
    return (
        fall(x, d)
        + fall(y, d)
        - fall(x, c) * fall(y, d - c)
        - fall(x, d - a) * fall(y, a)
    )


def zeros(f, d, lo, hi):
    """Enumerate integer zeros of a degree <=d polynomial by subdivision.
    Newton's expansion f(lo+k)=sum binom(k,i) Delta^i f(lo) has nonnegative
    basis values on integers k>=0. A constant dominating all opposite terms
    proves a subinterval has no zeros. Otherwise bisect, ending in direct tests.
    """
    pending = [(lo, hi)]
    while pending:
        lower, h = pending.pop()
        if h - lower <= 2 * d:
            for k in range(lower, h + 1):
                if f(k) == 0:
                    yield k
            continue
        row = [f(lower + i) for i in range(d + 1)]
        sign = 1 if row[0] > 0 else -1
        margin = abs(row[0])
        for i in range(1, d + 1):
            row = [b - a for a, b in zip(row, row[1:])]
            margin += min(0, sign * row[0]) * comb(h - lower, i)
        if margin > 0:
            continue
        mid = (lower + h) // 2
        pending.extend([(mid + 1, h), (lower, mid)])


def quick(d, a, c, L, U, M, A, B, C):
    # Only integer divisions in inner loop. Enumerate exact line points.
    valid = []
    for prime in (23, 29, 31, 37):
        valid.append(
            (
                prime,
                tuple(
                    tuple(F(x, y, d, a, c) % prime == 0 for y in range(prime))
                    for x in range(prime)
                ),
            )
        )
    result = []
    slope = Q(A, M)
    while L <= U:
        R = min(U, 2 * L - 1)
        ratio = slope.limit_denominator(max(1, L // (1 + isqrt(C))))
        p, q = ratio.numerator, ratio.denominator
        v = q * A - p * M
        rad = M * C * q
        start = -((rad - (q * B + min(v * L, v * R)) * L) // (L * M))
        end = ((q * B + max(v * L, v * R)) * L + rad) // (L * M)
        inv = pow(p, -1, q)
        for m in range(start, end + 1):
            # |vX+qB−mM| L <= rad.
            lo, hi = L, R
            if v:
                center = (m * M - q * B) * L
                t1, t2 = (
                    (center - rad, center + rad)
                    if v > 0
                    else (center + rad, center - rad)
                )
                lo = max(L, -((-t1) // (v * L)))
                hi = min(R, t2 // (v * L))
            x0 = lo + (-inv * m - lo) % q
            if x0 > hi:
                continue
            y0 = (p * x0 + m) // q
            K = (hi - x0) // q
            if K < 512:
                ks = []
                for k in range(K + 1):
                    for prime, T in valid:
                        if not T[(x0 + q * k) % prime][(y0 + p * k) % prime]:
                            break
                    else:
                        if F(x0 + q * k, y0 + p * k, d, a, c) == 0:
                            ks.append(k)
            else:
                ks = zeros(lambda k: F(x0 + q * k, y0 + p * k, d, a, c), d, 0, K)
            for k in ks:
                x, y = x0 + q * k, y0 + p * k
                if x + d <= y <= 2 * x + d - 1 and abs(M * y - A * x - B) * x <= C * M:
                    result.append((x, y))
        L = R + 1
    return sorted(result)


def poly(d, a, c, A, B, C, D):
    # Compute D^d s^d F(1/s,(A+B*s+C*s*s)/(D*s)).
    # Here A,B,C are numerator integers.
    def term(k):
        z = [1]
        for i in range(d):
            u, v, w = (D, -i * D, 0) if i < k else (A, B - (i - k) * D, C)
            r = [0] * (len(z) + 2)
            for j, t in enumerate(z):
                r[j] += t * u
                r[j + 1] += t * v
                r[j + 2] += t * w
            z = r
        return z

    return [x + y - z - w for x, y, z, w in zip(term(d), term(0), term(c), term(d - a))]


def strip(d, a, c, L, U):
    D = 1 << (2 * U.bit_length() + 48)
    lower, r = D + 1, 2 * D
    while lower < r:
        m = (lower + r) // 2
        if D**d + m**d - D**c * m ** (d - c) - D ** (d - a) * m**a < 0:
            lower = m + 1
        else:
            r = m
    A = lower
    v = poly(d, a, c, A, 0, 0, D)[1]
    w = poly(d, a, c, A, D, 0, D)[1] - v
    B = -v * D // w
    for i in range(20):
        C = 1 << i
        if A * L + B - C * D // L <= D * (L + d + 1):
            continue
        for sign in (-1, 1):
            p = poly(d, a, c, A, B, sign * C * D, D)
            if sign * p[2] <= (abs(p[0]) * U + abs(p[1])) * U + sum(
                (abs(t) + L**k - 1) // L**k for k, t in enumerate(p[3:], 1)
            ):
                break
        else:
            return Q(A, D), Q(B, D), C
    raise ValueError("no bracket")


def run(d):
    L = 10000
    for (a, c), U in bounds(d).items():
        A, B, C = strip(d, a, c, L, U)
        print("strip", a, c, float(A), float(B), C, flush=True)
        result = []
        for x in range(d, L):
            low, high = x + d, 2 * x + d - 1
            while low <= high:
                m = (low + high) // 2
                v = F(x, m, d, a, c)
                if v < 0:
                    low = m + 1
                elif v > 0:
                    high = m - 1
                else:
                    result.append((x, m))
                    break

        M = max(A.denominator, B.denominator)
        result.extend(quick(d, a, c, L, U, M, int(A * M), int(B * M), C))
        check(not result)
        print("PASS", d, a, c, flush=True)


if __name__ == "__main__":
    run(7)
    run(8)
