"""A394957 central exclusion, integer verifier. Python 3.10+ standard library."""
from bisect import bisect_right
from math import comb, gcd, isqrt, perm

def prime_table(m):
    z = bytearray(b'\x01') * (m + 1)
    z[:2] = b'\0\0'
    for x in range(2, isqrt(m) + 1):
        if z[x]:
            z[x*x::x] = b'\0' * ((m - x*x)//x + 1)
    return z

# Integral upper and lower bounds on 32*log2(n), inclusive.
def up(n):
    return (n**32 - 1).bit_length()

def lo(n):
    return (n**32).bit_length() - 1

def val(n, p):
    """p-adic order of n! for prime p."""
    v = 0
    while n >= p:
        n //= p
        v += n
    return v

class Band:
    def __init__(self, D, E):
        self.D, self.E, self.T = D, E, E//8
        self.P = self.T + 2*E
        self.primes = [p for p, y in enumerate(prime_table(self.P)) if y]
        self.bits = [up(p) for p in self.primes]
        self.prefix = [0]
        for v in self.bits:
            self.prefix.append(self.prefix[-1] + v)
        self.top = [val(E - 1, p) for p in self.primes]
        self.count = bisect_right(self.primes, E)

    def cap(self, r, R, J):
        """A gcd is at most 2^(z/32)*(j/J)^s, uniformly in j >= J."""
        assert 1 <= r <= self.E <= R <= self.P
        h = up(J + self.T + self.E)
        s = z = 0
        for i in range(self.count):
            p = self.primes[i]
            q, e = p, 1
            while q*p <= R:
                e += 1
                q *= p
            high = (self.top[i] + e)*self.bits[i]
            low = val(r - 1, p)*self.bits[i] + h
            if low < high:
                z += low
                s += 1
            else:
                z += high
        z += self.prefix[bisect_right(self.primes, R)] - self.prefix[self.count]
        return z, s

    def endpoint(self, J, right):
        """Return a proven upper bound on a (right) or c (left)."""
        lower, upper = 0, self.E  # a,c <= d-1
        while lower + 1 < upper:
            r = (lower + upper)//2
            R = self.T + self.E + (self.E if right else r)
            z, s = self.cap(r, R, J)
            if r >= s and r*lo(J if right else J-r+1) > z:
                upper = r
            else:
                lower = r
        return upper - 1

    def middle(self, J, A, C):
        B = self.D - A
        if B <= C:
            return False
        z, s = self.cap(B, self.T+B+self.E, J)
        return (B >= s+C and
                B*lo(J-B+1) > z + C*up(J+self.T+C))

    def exclude(self, J):
        assert J >= self.E
        return self.middle(J, self.endpoint(J, True), self.endpoint(J, False))

def intervals(low, high):
    result = []
    while low <= high:
        e = min(high, low + low//32)
        result.append((low, e))
        low = e + 1
    return result

def medium():
    ceiling = 2**26
    bands = intervals(56, 65535)
    n = ceiling + 2*65535
    # Descending thresholds let us mark each large prime's multiples once.
    sieve = prime_table(n)
    smooth = bytearray(b'\x01') * (n + 1)
    cursor = n + 1
    count = 0
    for D, E in reversed(bands):
        band = Band(D, E)
        if band.exclude(D*D):
            continue
        assert D*D < ceiling and band.exclude(ceiling), (D, E, 'upper')
        assert cursor > band.P
        while True:
            p = sieve.rfind(b'\x01', band.P+1, cursor)
            if p < 0:
                cursor = band.P + 1
                break
            smooth[p::p] = b'\0' * (n//p)
            cursor = p
        count += 1
        K = D//7
        begin, end = D*D-E+1, ceiling+band.T+E
        assert 1 <= begin < end <= len(smooth)
        assert smooth.find(b'\x01'*(K+1), begin, end) == -1, (D,E,'run')
        assert band.middle(D*D, K, K), (D,E,'middle')
    print(f"Spans 56..65535 covered by {len(bands)} bands, {count} using a smooth-run sieve.")

def residual(j, t, d, b, c):
    y = j + t + d
    return (perm(j, d) + perm(y, d)
            - perm(j, b)*perm(y, d-b) - perm(j, c)*perm(y, d-c))

def crossing(t, d, b, c, lower):
    """The only possible integral root, or None."""
    a = d-b
    if a*(t+2*d-a) <= c*(t+c):
        return None
    if residual(lower, t, d, b, c) < 0:
        return None
    hi = lower
    while residual(hi, t, d, b, c) > 0:
        hi *= 2
    while lower < hi:
        mid = (lower + hi)//2
        if residual(mid, t, d, b, c) > 0:
            lower = mid + 1
        else:
            hi = mid
    return hi if residual(hi, t, d, b, c) == 0 else None

def small():
    count = 0
    for d in range(2, 56):
        for t in range(d//8 + 1):
            for b in range(1,d):
                for c in range(1,b+1):
                    assert crossing(t,d,b,c,d*d) is None, (t,d,b,c)
                    count += 1
    print(f"Spans 2..55 checked for {count} choices of (d,t,b,c).")

def elementary():
    for m in range(30):
        weight = m - m//2 - m//3 - m//5 + m//30
        assert weight in (0, 1)
        if 1 <= m <= 5:
            assert weight == 1
    theta = 0
    for v, prime in enumerate(prime_table(65535)):
        if prime:
            theta += up(v)
            assert theta*694 <= 1120*32*v
    print("Checked the Chebyshev period and the theta bound below 65536.")

def controls():
    # The exact solver should still find the expected examples outside this wedge.
    examples = [(19,7,3,1,1), (52,21,5,2,1)]
    for z in range(3,101):
        j = z*(z-1)//2
        for d,b,c in [(2,1,1),(3,2,1),(4,2,2)]:
            if d <= j:
                examples.append((z*z-d,j,d,b,c))
    for n,j,d,b,c in examples:
        assert comb(n,j-d)+comb(n,j) == comb(n,j-b)+comb(n,j-c)
        assert crossing(n-2*j,d,b,c,d) == j
        assert 8*(n-2*j) > d or j < d*d
    print(f"Recovered {len(examples)} positive controls including rows 19 and 52.")
    tested = 0
    for E in [3, 7, 16, 38, 65]:
        band = Band(E,E)
        J = E*E
        for j in [J, J+1, 2*J+1, 15*J]:
            for r in range(1,E+1):
                z,s = band.cap(r,band.T+E+r,J)
                for t in range(band.T+1):
                    g = gcd(perm(j,r),perm(j+t+E,E))
                    assert (g*J**s)**32 <= 2**z*j**(32*s)
                    tested += 1
    print(f"Validated {tested} gcd bounds by direct integer comparison.")

if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O to keep assertions enabled.")
    elementary()
    controls()
    small()
    medium()
