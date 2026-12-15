"""Exact all-row search for a>c using the independently bounded Runge range."""

from math import prod, isqrt


def F(x, y, d, a, c):
    def fall(z, k):
        return prod(range(z - k + 1, z + 1))

    return (
        fall(x, d)
        + fall(y, d)
        - fall(x, c) * fall(y, d - c)
        - fall(x, d - a) * fall(y, a)
    )


def small(d, a, c, start):
    hits = []
    for x in range(d, start):
        lower, h = x + d, 2 * x + d
        while lower < h:
            y = (lower + h) // 2
            if F(x, y, d, a, c) < 0:
                lower = y + 1
            else:
                h = y
        if F(x, lower, d, a, c) == 0:
            hits.append((x + lower - d, x))
    return hits


def polynomial(d, a, c, M, m, b, e):
    # Coefficients in s=1/X of M^d s^d F(X,(mX+b)/M+e/X).
    out = [0] * (2 * d + 1)
    for k, sign in [(0, 1), (d, 1), (c, -1), (d - a, -1)]:
        r = [sign]
        for i in range(d):
            t = (M, -i * M, 0) if i < k else (m, b - (i - k) * M, e * M)
            v = [0] * (len(r) + 2)
            for j, u in enumerate(r):
                for h, w in enumerate(t):
                    v[j + h] += u * w
            r = v
        for i, u in enumerate(r):
            out[i] += u
    return out


def strip(d, a, c, U, L):
    # Choose rational guesses. The two sign checks below certify the result.
    M = 1 << (2 * U.bit_length() + 16)
    lower, h = M, 2 * M
    while h - lower > 1:
        m = (lower + h) // 2
        if M**d + m**d - M**c * m ** (d - c) - M ** (d - a) * m**a < 0:
            lower = m
        else:
            h = m
    m = h
    A = polynomial(d, a, c, M, m, 0, 0)[1]
    B = polynomial(d, a, c, M, m, 1, 0)[1] - A
    b = (-A) // B
    for i in range(24):
        C = 1 << i
        if ((m - M) * L + b - M * d) * L < M * C:
            continue
        for sign in (-1, 1):
            w = polynomial(d, a, c, M, m, b, sign * C)
            # Divide by s^2. For k<2 use X<=U, for k>2 use X>=L.
            margin = sign * w[2] - abs(w[0]) * U * U - abs(w[1]) * U
            if margin * L ** (2 * d - 2) <= sum(
                abs(w[k]) * L ** (2 * d - k) for k in range(3, 2 * d + 1)
            ):
                break
        else:
            return M, m, b, C
    raise ValueError("increase the start or precision")


def convergents(m, M):
    p0, p, q0, q = 0, 1, 1, 0
    while M:
        t, r = divmod(m, M)
        p0, p = p, p0 + t * p
        q0, q = q, q0 + t * q
        yield p, q
        m, M = M, r


def nonpositive(a, b, c, lower, r):
    """Disjoint closed integer intervals with ax²+bx+c <= 0."""
    if a < 0:
        left = lower
        for u, v in nonpositive(-a, -b, 1 - c, lower, r):
            if left < u:
                yield left, u - 1
            left = v + 1
        if left <= r:
            yield left, r
        return
    if a:
        disc = b * b - 4 * a * c
        if disc < 0:
            return
        h = isqrt(disc)
        lower = max(lower, -((b + h) // (2 * a)))
        r = min(r, (h - b) // (2 * a))
    elif b > 0:
        r = min(r, (-c) // b)
    elif b < 0:
        lower = max(lower, -(c // b))
    elif c > 0:
        return
    if lower <= r:
        yield lower, r


def narrow(d, a, c, U, L, M, m, b, C):
    A = polynomial(d, a, c, M, m, b, 0)[2]
    center = (-A) // (polynomial(d, a, c, M, m, b, 1)[2] - A)
    # Each refinement is valid from its own certified start onward.
    lo, hi = -C, C
    yield L, lo, hi
    for i in reversed(range(C.bit_length())):
        left, right = max(lo, center - 2**i), min(hi, center + 2**i)
        if left >= right:
            continue
        for sign, e in [(-1, left), (1, right)]:
            w = polynomial(d, a, c, M, m, b, e)
            margin = sign * w[2] - abs(w[0]) * U * U - abs(w[1]) * U
            if margin <= 0:
                return
            while margin * L ** (2 * d - 2) <= sum(
                abs(w[k]) * L ** (2 * d - k) for k in range(3, 2 * d + 1)
            ):
                L *= 2
                if L > U:
                    return
        lo, hi = left, right
        yield L, lo, hi


def lattice(M, m, b, C, L, U, bands):
    cv = iter(convergents(m, M))
    p, q = next(cv)
    nxt = next(cv, None)
    while L <= U:
        R = min(2 * L - 1, U)
        while nxt and nxt[1] * max(1, isqrt(C)) <= L:
            p, q = nxt
            nxt = next(cv, None)
        # k=qY-pX is integral; enclose both ends and round out.
        slope = q * m - p * M
        lo = min(slope * L, slope * R) + q * b
        hi = max(slope * L, slope * R) + q * b
        first = -((q * C * M - lo * L) // (M * L))
        last = (hi * L + q * C * M) // (M * L)
        inv = pow(p, -1, q)
        _, left, right = next(row for row in reversed(bands) if row[0] <= L)
        for k in range(first, last + 1):
            mid = q * b - M * k
            for u, v in nonpositive(slope, mid, q * M * left, L, R):
                for w, z in nonpositive(-slope, -mid, -q * M * right, u, v):
                    start = w + ((-inv * k - w) % q)
                    for x in range(start, z + 1, q):
                        yield x, (p * x + k) // q
        L *= 2


def search(d, a, c, U, L=4096):
    hits = small(d, a, c, L)
    data = strip(d, a, c, U, L)
    bands = list(narrow(d, a, c, U, L, *data))
    count = 0
    for x, y in lattice(*data, L, U, bands):
        count += 1
        if y >= x + d and F(x, y, d, a, c) == 0:
            hits.append((x + y - d, x))
    return data[-1], count, hits
