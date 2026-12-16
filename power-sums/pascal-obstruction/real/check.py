"""Exact diagnostics for sharp-strip controls. Standard library only."""
from fractions import Fraction as Q
from math import comb, gcd, isqrt, prod
from random import Random


def primes(a, b):
    return [p for p in range(a, b + 1)
            if p > 1 and all(p % i for i in range(2, isqrt(p) + 1))]


def falling(x, k):
    return prod(x-i for i in range(k))


def count(x, k, p):
    """v_p((x)_k) via counts at powers p, p^2, ..."""
    t = 0
    q = p
    while q <= x:
        t += x//q - (x-k)//q
        q *= p
    return t


def enclosure(d, target=0):
    """Enclose rho and w with exact endpoints, using only the first root."""
    a = d-1
    # The map r -> (1+r^d)/2 contracts by at least a factor two here.
    assert d >= 16 and d*3**a < 4**a
    bits = max(10*d, 2*target + 4*d) + 160
    z = 1 << bits

    def down(x, exponent):
        # Product in fixed point rounded down after each step. Error < exponent
        # units by induction since x/z <= 1.
        y = z
        for _ in range(exponent):
            y = (x*y) >> bits
        return y

    lo = z//2
    while True:
        nxt = (z+down(lo, d))//2
        if nxt == lo:
            break
        assert lo < nxt
        lo = nxt
    # At a fixed point of the rounded map the exact map differs by < d units.
    hi = lo + 2*d
    assert hi <= 3*z//4
    r, s = Q(lo, z), Q(hi, z)
    powers = [Q(down(lo,a),z), Q(down(hi,a)+a,z)]
    bounds = [d*w-2 for w in powers]
    assert max(bounds) < 0
    quotients = [(d*a*(1+w)/2 - a*(a-1)*y)/t
                 for w in powers for y in [r,s] for t in bounds]
    return r, s, min(quotients), max(quotients)


def probe(x, y, a, box, extra=1, thin=False):
    d = a+1
    n = x+y-d
    m = 2*x-y+a
    assert d <= x <= n//2 and 0 < m < x and n % 8 == 0 and n > 52
    assert all(isqrt(n+i)**2 != n+i for i in (2,3,4))
    r, s, w0, w1 = box
    bound = 10*d**3 if extra == 1 else 4356*d**12
    if thin:
        bound = d**6//64
    assert -bound <= y*(x-s*y-w1) <= y*(x-r*y-w0) < 0
    f, g = falling(x, d), falling(y, a)
    residual = f - m*g
    primitive = gcd(f, (y-a)*g, x*g)
    assert 0 < residual < f and residual % (24*extra*primitive) == 0
    assert f % g != 0  # The other endpoint fails.
    for p in [2,3,5,7,11]:
        assert f % p**(count(x,d,p)+1) != 0
        assert f % p**count(x,d,p) == 0
    return n.bit_length()


def early(a, step):
    d = a+1
    x = ((a-1) << a) + step
    y = 2*x+1
    assert a*a <= step <= 2*a*a
    bits = probe(x,y,a,enclosure(d))
    assert falling(y,d) % x == 0
    common = gcd(falling(y,d), falling(x,d))
    block = falling(x,d//2)
    assert common % block == 0
    # Every nonzero offset contribution from p>d divides the offset product.
    for p in primes(2,d):
        while common % p == 0:
            common //= p
    assert (block*prod(range(1,2*a+2))**2) % common == 0
    print(f'early d={d}, bits={bits}, shared bits above d={common.bit_length()}')


def convergents(a, box, target):
    r,s,_,_ = box
    z = (r+s)/2
    pp,qq,p,q = 0,1,1,0
    while z:
        k = int(z)
        pp,qq,p,q = p,q,k*p+pp,k*q+qq
        if q >= 1 << target and Q(p,q) > s:
            assert p*qq-q*pp == 1 and q < 1 << (target+a+10)
            assert p-r*q < Q(1,q) and Q(1,2*q) < r*qq-pp and s*qq-pp < Q(1,q)
            return p,q,pp,qq
        z = 1/(z-k)
    raise AssertionError


def jet(a, p, h, l):
    """Choose an affine class lifting one grid point modulo p to F=0 mod p^2."""
    def der(k, i):
        return prod(i-j for j in range(k) if i != j)
    lift = (2*h-l+a)*der(a,l)*pow(der(a+1,h),-1,p) % p
    assert 0 < lift < p
    return h+p*lift, l+p


def late(a, thin=False):
    d = a+1
    target = d*d if d == 50 else 3*a
    box = enclosure(d, target)
    p,q,pp,qq = convergents(a,box,target)
    t = round(q*(box[2]+box[3])/2)
    y0 = -t*pow(p,-1,q) % q
    x0 = (p*y0+t)//q
    assert q*x0 == p*y0+t
    # Moderate-size test of the local mechanism. Use modulus 24, not P from
    # the asymptotic proof. Test 2^3 and 3 after common-factor normalization.
    J = 1 if thin else primes(4*d,5*d)[0]
    h,l = a//3,a//2
    xx,yy = (0,0) if thin else jet(a,J,h,l)
    D = 24*J*J
    def crt(v,b):
        return v+J*J*((b-v)*pow(J*J,-1,24) % 24)
    xk = crt(xx, a-14)
    yk = crt(yy, 2*(a-14)+1)
    uk = (qq*(xk-x0)-pp*(yk-y0)) % D
    vk = (p*(yk-y0)-q*(xk-x0)) % D
    N = d**3//100 if thin else d**6
    rng = Random(a)
    pool = primes(d+1,4*d-1)
    for _ in range(5000):
        u = rng.randrange(N+(uk-N)%D,2*N,D)
        v = rng.randrange(8*N+(vk-8*N)%D,9*N,D)
        x,y = x0+p*u+pp*v, y0+q*u+qq*v
        assert x%D == xk%D and y%D == yk%D
        assert (2*x-y+a)%24 == 0 and gcd(x,24) == 1
        if any(count(x,d,r)-count(y,a,r)<e for r,e in [(2,3),(3,1)]):
            continue
        matching = [r for r in pool if x%r < d and y%r < a]
        if len(matching) < 3 or not any(x%r >= d and y%r < a for r in pool):
            continue
        bits = probe(x,y,a,box,J,thin)
        if not thin:
            assert x%J == h and y%J == l
            assert (x-h)%(J*J) and (y-l)%(J*J)
        label = "tight" if thin else f"lift at {J}"
        print(f'late d={d}, bits={bits}, {label}, other shared primes={matching}')
        return
    raise AssertionError


def general_jets():
    tests = 0
    for d in range(3,25):
        J = primes(4*d,5*d)[0]
        for b in range(1,d-1):
            for c in range(1,min(b,d-b-1)+1):
                # Q(x) identity off the root includes d*(d-1)*g(x)/2.
                x = Q(2,3)
                mixed = lambda i: (i*(i-1)*x**(i-1)
                                   +(d-i)*(d-i-1)*x**i)
                twice = mixed(d)+mixed(0)-mixed(b)-mixed(c)
                g = x**d+1-x**b-x**c
                g2 = sum(sign*i*(i-1)*x**(i-2)
                         for i,sign in [(d,1),(b,-1),(c,-1)])
                assert (twice-d*(d-1)*g ==
                        2*b*(d-b)*x**b + 2*c*(d-c)*x**c + x*(1-x)*g2)
                def check(x,y):
                    f,g,k,l = [falling(x,i)*falling(y,d-i) for i in (d,0,b,c)]
                    return f+g-k-l,gcd(f,g,k,l)
                for h,l in [(0,0),(c-1,d-b-1),(d-1,d-b-1)]:
                    x,y = h,l+J
                    inv = pow(prod(h-i for i in range(d) if i != h),-1,J)
                    for i in (1,2):
                        f,g = check(x,y)
                        assert f % J**i == 0
                        x += J**i*((-(f//J**i)*inv)%J)
                    f,g = check(x,y)
                    assert g%J == 0 and (f//g)%(J*J) == 0
                    tests += 1
                for p in (3,5,7):
                    z = 1
                    while z*p <= d:
                        z *= p
                    e = 4
                    z *= p**e
                    f,g = check(z*(p**e+1), z*(p**e-1))
                    assert (f//g)%p**e == 0
                    tests += 1
    print(tests,'general lift checks')


def digit_bias():
    tests = 0
    for K in range(2,8):
        R = K**3
        L = 8*R
        for p in primes(2,K):
            a = (1+sum(2**i for i in range(R,L,2)) if p == 2
                 else 1+(p**L-p**R)//2)
            x = a-(6 if p == 2 else 2)
            y = 2*x+1
            q = 1
            bias = 0
            for k in range(1,L+1):
                q *= p
                term = (a+1)//q-a//q + (x%q < (a+1)%q) - (y%q < a%q)
                if k > R:
                    assert term >= 0
                    if p > 2 or (k-R)%2 == 0:
                        assert term == 1
                bias += term
                tests += 1
            assert bias >= -R+(L-R)//2
    print(tests,'low-digit checks')


def controls():
    for n,j,d,b,c,expected in [(19,7,3,1,1,0),(52,21,5,2,1,0),
                               (63,26,3,1,1,-6240),(627,222,3,1,1,4483512)]:
        y = n-j+d
        t = lambda i: falling(j,i)*falling(y,d-i)
        assert t(0)+t(d)-t(b)-t(c) == expected
        assert (comb(n,j)+comb(n,j-d) == comb(n,j-b)+comb(n,j-c)) == (expected == 0)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O to enable assertions')
    controls()
    digit_bias()
    general_jets()
    for a,step in [(49,2587),(73,5699),(97,9779),(121,14915),(145,21115)]:
        early(a,step)
    for a in [49,73,97]:
        late(a)
        late(a,thin=True)
