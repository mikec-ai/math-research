"""Finite diagnostics for the span and central proofs. Python 3.10+, standard library."""
from fractions import Fraction
from itertools import combinations
from math import comb, factorial, gcd, prod
from random import Random


def check(test, *context):
    if not test:
        raise ArithmeticError(context)


def collision(n, i, r, s, j):
    a, b, c, d, t = r-i, j-r, j-s, j-i, n-2*j
    check(0 <= i < r <= s < j <= n//2, "order")
    x, y = [j-h for h in range(d)], [j+t+1+h for h in range(d)]
    X, Y = prod(x), prod(y)
    check(Y+X == prod(x[:c])*prod(y[c:]) + prod(x[:b])*prod(y[b:]), "clearing")
    check(Y % prod(x[:c]) == 0 and X % prod(y[b:]) == 0, "endpoint")
    check(X*prod(y[:b]) % Y == 0 and X*prod(y[:b]) >= Y, "integer lower bound")
    q = prod(x[:b]) // gcd(prod(x[:b]), prod(y[c:]))
    check((prod(y[:c])-prod(x[:c])) % q == 0, "middle")
    I = a*(t+2*d-a) - c*(t+c)
    weight = Fraction(1)
    terms = []
    for h in range(d):
        terms.append((t+2*h+1)*weight)
        weight *= Fraction(x[h], y[h]+1)
    check(sum(terms[:c]) == sum(terms[b:]), "weights")
    check(1 <= I <= a*(t+2*d-a)*(1-terms[-1]/(t+2*d-1)), "weight error")
    if a < c:
        check(t < 2*d*d, "short lower gap")
    if a == c:
        check((t+2)**2 <= n+2, "second differences")
        if b <= 2:
            check((n+d-2*j)**2 == n+d, "square offsets")


def rows(limit=512):
    hits = []
    for n in range(limit+1):
        row = [comb(n, k) for k in range(n//2+1)]
        seen = {}
        for j, y in enumerate(row):
            for i in range(j+1):
                value = row[i]+y
                for r, s in seen.get(value, ()):
                    collision(n, i, r, s, j)
                    hits.append((n, i, r, s, j))
                seen.setdefault(value, []).append((i,j))
    expected = {6, 7, 19, 52}
    for k in range(4, limit+1):
        expected.update(v for v in (k*k-2, k*k-3, k*k-4) if v <= limit)
    check({n for n,*_ in hits} == expected, "control rows")
    unequal = [n for n,i,r,s,j in hits if r-i != j-s]
    check(unequal == [19, 52], unequal)
    print(f"Rows 0..{limit}: {len(hits)} exact collisions in {len(expected)} predicted rows.")


def determinant(rows):
    # Exact elimination, independent of the product formula.
    a = [list(map(Fraction, line)) for line in rows]
    det = 1
    for j in range(len(a)):
        i = next((i for i in range(j, len(a)) if a[i][j]), None)
        if i is None:
            return 0
        if i != j:
            a[j], a[i] = a[i], a[j]
            det = -det
        det *= a[j][j]
        for i in range(j+1, len(a)):
            w = a[i][j]/a[j][j]
            for k in range(j+1, len(a)):
                a[i][k] -= w*a[j][k]
    return det


def determinant_tests(rng):
    count = 0
    for k in range(1, 8):
        for _ in range(128):
            v = sorted(rng.sample(range(64), k+1))
            s, m, j = rng.randrange(1, 80), rng.randrange(1000, 10000), rng.randrange(1, 10**13)
            z = [Fraction(j, m+s*i) for i in v]
            V = prod(y-x for x,y in combinations(v, 2))
            actual = determinant([[y]+[x**h for h in range(k)] for x,y in zip(v,z)])
            check(actual * prod(m+s*x for x in v) == j*s**k*V, "reciprocal determinant")
            rounded = determinant([[round(y)]+[x**h for h in range(k)] for x,y in zip(v,z)])
            check(rounded.denominator == 1, "integral determinant")
            error = max(abs(x-round(x)) for x in z)
            check(abs(actual-rounded) <= (k+1)*63**(k*(k-1)//2)*error, "minor bound")
            count += 1
    print(f"{count} reciprocal determinants and rounding errors passed in orders 1..7.")


def intervals(rng):
    limit = 8000
    prime = bytearray([1])*(limit+1)
    prime[0:2] = b'\0\0'
    for p in range(2, limit+1):
        if prime[p]:
            for k in range(p*p, limit+1, p):
                prime[k] = 0
    cases = hits = 0
    for d in (3, 5, 11, 20, 50, 97):
        for _ in range(70):
            j = rng.randrange(2*d, 2600)
            t = rng.choice([0, 2*d, rng.randrange(1, 2350)])
            n = 2*j+t
            start = rng.randrange(d)
            X = prod(range(j-d+1, j+1))
            Y = prod(range(j+t+1, j+t+d+1))
            M = sum(prime[p] and X % p == 0 and Y % p == 0 for p in range(d+1,t+2*d+1))
            # Compare the exact short-interval gcd inequality with many subproducts.
            for w in (1, d-start, d):
                U = prod(range(j-w+1, j+1))
                V = prod(range(j+t+1+start, j+t+1+d))
                bound = factorial(min(w,d-start))*n**(sum(prime[:d+1])+M)
                check(gcd(U,V) <= bound, "small prime accounting")
            # Compare product-independent interval tests to enumeration by multiples.
            for m in range(d+1, t+2*d+1):
                x = j//m*m
                y = ((j+t)//m+1)*m
                exact = j-d < x and y <= j+t+d
                direct = (any(a % m == 0 for a in range(j-d+1,j+1)) and
                          any(a % m == 0 for a in range(j+t+1,j+t+d+1)))
                check(exact == direct, "multiple")
                if exact:
                    q = (y-x)//m
                    check(t < q*m <= t+2*d and j % m < d, "central")
                    check(min(t%m, m-t%m) <= 2*d, "Fourier")
                    hits += 1
            cases += 1
    print(f"{cases} pairs of intervals, {hits} common individual divisors above the span.")


def fourier_control():
    """Finite floating-point diagnostics, separate from the exact tests."""
    from cmath import exp
    from math import pi
    cases = zeros = total = 0
    for P, d, t, j in [(256, 3, 1048, 3144), (384, 5, 1512, 6051),
                        (512, 7, 1350, 7314), (360, 4, 1340, 9380), (360, 4, 1601, 6819)]:
        H = P//(8*d)
        freq = range(1-H,H)
        def phase(w, m):
            return exp(2j*pi*((w % m)/m))
        def kernel(y, m):
            return abs(sum(phase(a*y, m) for a in range(H)))**2/H**2
        raw = sum(kernel(j,m)*kernel(t,m) for m in range(P,2*P))
        expanded = 0j
        for h,k in ((h,k) for h in freq for k in freq):
            w = h*j + k*t
            if (h or k) and not w:
                zeros += 1
            expanded += (H-abs(h))*(H-abs(k))*sum(phase(w,m) for m in range(P,2*P))/H**4
        check(abs(expanded-raw) < 1e-8, "Fourier coefficients")
        for m in range(P,2*P):
            if j % m < d and 1 <= m-t % m <= 2*d:
                total += 1
                check(kernel(j,m)*kernel(t,m) >= 0.25-1e-12, "kernel lower bound")
        cases += 1
    check(zeros and total, "controls inactive")
    print(f"{cases} numerical Fourier controls, including {zeros} nontrivial zero frequencies and close hits = {total}.")



def negative_controls():
    # Endpoint divisibility by itself cannot prove the collision equation.
    # This family was reported in the Left to Solve desk notes for A394957.
    for k in range(2, 15):
        d = 2*k*(2*k-1)
        n = 2*d+k
        i, r, s, j = d-2*k, d-2*k+1, d-1, d
        x = prod(range(i+1, j+1))
        y = prod(range(n-j+1, n-i+1))
        check(y % j == 0 and x % (n-r+1) == 0, "endpoint control")
        check(comb(n,i)+comb(n,j) != comb(n,r)+comb(n,s), "spurious collision")
    print("13 false positives for endpoint divisibility retained as negative controls.")


if __name__ == "__main__":
    rng = Random(394957)
    rows()
    determinant_tests(rng)
    intervals(rng)
    negative_controls()
    fourier_control()
