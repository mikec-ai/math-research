"""Small exact controls for the proposed dilation lemma. Python 3.10+."""
from itertools import combinations, product
from math import gcd
from functools import lru_cache

# A ternary automaton on six states. Digit 1 resets the extra bit. On the
# resulting three states the group can be noncommutative.
IDENTITY = (0, 1, 2)
SWAP01 = (1, 0, 2)
SWAP12 = (0, 2, 1)
CYCLE = (1, 2, 0)
MODELS = ("free", "sign", "memory")


def require(ok, detail):
    if not ok:
        raise ValueError(detail)


def digits(n, size):
    require(0 <= n < 3**size, "overflow in digit block")
    return tuple(n // 3**i % 3 for i in reversed(range(size)))


def middle(size):
    return (3**size - 1) // 2


def act(model, state, word):
    a, flag = state
    for d in word:
        if d == 1:
            flag = 0
            continue
        if d == 0:
            perm = SWAP01
        else:
            perm = SWAP12 if model == "sign" else CYCLE
        if model == "memory" and flag:
            perm = (SWAP12 if d == 0 else SWAP01)
        a, flag = perm[a], 1 - flag
    return a, flag


def label(model, word):
    return tuple(act(model, (i, 0), word + (1,))[0] for i in range(3))


@lru_cache(maxsize=30000)
def f(model, x):
    size = 1
    while abs(x) > middle(size):
        size += 1
    return label(model, digits(middle(size)+x, size))


def parity(p):
    return sum(a > b for a, b in combinations(p, 2)) % 2


def times(x, y):
    return tuple(y[a] for a in x)


def inverse(x):
    return tuple(x.index(a) for a in range(len(x)))


def joint(model, shape, a):
    return tuple(f(model, m*a) for m in shape)


def centered_test():
    for model in MODELS:
        require(len({f(model, i) for i in range(-100, 101)}) == 6, "group size")
        require(any(times(f(model, i), f(model, j)) != times(f(model, j), f(model, i))
                    for i in range(12) for j in range(12)), "commutative example")
        for x in range(-36, 37):
            require(f(model, 3*x) == f(model, x), "centering")
            require(f(model, x) == label(model, digits(middle(10)+x, 10)), "padding")
            for y in range(-13, 14):
                require(f(model, 3**4*x+y) == times(f(model, x), f(model, y)), "split")
        if model == "sign":
            for x in range(-1000, 1001):
                require(parity(f(model, x)) == x % 2, "shared sign")
    print("Three noncommutative models passed padding and separated-product checks.")


def scan(model, shape, expected, limit=40000):
    hits = {}
    for a in range(limit):
        t = joint(model, shape, a)
        hits.setdefault(t, a)
        if len(hits) == expected:
            break
    require(len(hits) == expected, (model, shape, len(hits), expected))
    return hits


def independence_test():
    # All four entries are 1 mod 6, and form a genuine cube collision.
    shape = (583, 4921, 12901, 13135)
    a, b, c, d = shape
    require(a**3 + d**3 == b**3 + c**3, "seed")
    for model in MODELS:
        expected = 6**4 if model != "sign" else 6**4//8
        hits = scan(model, shape, expected)
        if model == "sign":
            require(all(len(set(map(parity, t))) == 1 for t in hits), "incompatible signs")
        print(f"{model}: {len(hits)} joint labels on a cube collision, last witness {max(hits.values())}")
    # When one multiplier differs by the base, the two labels coincide.
    for model in MODELS:
        tests = {joint(model, (7, 21), i) for i in range(-300, 301)}
        require(len(tests) == 6 and all(x == y for x, y in tests), "dependent control")
    print("Control with multipliers 7 and 21 gave 6 labels instead of 36.")


def carry_test():
    # Check ALL incoming carries for each individual coordinate. The two
    # unchanged exterior words in the full multiplication need no assumptions.
    shape = (7, 13, 19, 25)
    for model in MODELS:
        hits = scan(model, shape, 6**4 if model != "sign" else 6**4//8)
        s, size = 6, 15
        cases = 0
        for h, a in hits.items():
            if model == "sign" and any(map(parity, h)):
                continue
            block = (3**size + middle(size) + a)*3**s + middle(s)
            for multiplier, goal in zip(shape, h):
                gamma = (multiplier-1)//2
                for carry in range(multiplier):
                    high, out = divmod(multiplier*block + carry, 3**(1+size+s))
                    word = digits(out, 1+size+s)
                    require(high == gamma, "outside carry changed")
                    require(word[0] == word[1+size] == 1, "lost bounding digit")
                    require(word[1+size:] == digits(middle(s)+carry-gamma, s), "tail")
                    require(label(model, word[1:1+size]) == goal, "incorrect group label")
                    cases += 1
        print(f"{model}: {cases} exact block replacements with arbitrary incoming carry")


def end_to_end():
    # Exercise a whole switch inside real products. The exterior of each
    # product stays fixed as the block in the input changes.
    shape = (583, 4921, 12901, 13135)
    for model in MODELS:
        size, s = 20, 14
        hits = scan(model, shape, 6**4 if model != "sign" else 6**4//8)
        choices = [a for h,a in hits.items() if model != "sign" or all(not parity(v) for v in h)]
        # Multiplying in centered form produces a carry at both ends. Use
        # ordinary products below, so each label is evaluated without f().
        high, low = 5, 21
        word_size = 1 + size + s
        varied = []
        for a in choices:
            word = (3**size + middle(size)+a)*3**s + middle(s)
            m = (high*3**word_size + word)*3**6 + low
            varied.append(tuple(label(model, digits(L*m, word_size+17)) for L in shape))
        require(len(set(varied)) == len(choices), "full product switch")
        print(f"{model}: {len(choices)} distinct joint labels from full multiplications")



def grid_test():
    # Directly compare both quotients from Section 3. Here every coordinate
    # has small relative gaps, allowing a common run of digits away from i.
    shape = (421, 433, 439, 457)
    h, q, n, size = 4, 3**6, 15, 10
    checked = 0
    for i, L in enumerate(shape):
        for u in range(0, q, 29):
            for j in range(L):
                a = [3**n * (j*q+v) // (L*q) for v in (u, u+1)]
                valid = True
                for m in shape:
                    if m == L:
                        continue
                    v0, v1 = [(middle(n)+m*x)//3**(n-h) for x in a]
                    if v0 != v1 or 1 not in digits(v0 % 3**h, h):
                        valid = False
                        break
                if valid:
                    break
            require(valid, "could not separate a coordinate")
            for model, x in product(MODELS, (-3, -1, 0, 1, 3)):
                def lift(y):
                    return ((y-j)*pow(L, -1, 3**size)) % 3**size
                ax, az = lift(x), lift(0)
                cx, cz = (j+L*ax-x)//3**size, (j+L*az)//3**size
                pair = []
                for t, v in zip(a, (u, u+1)):
                    top = joint(model, shape, t+3**n*ax)
                    bottom = joint(model, shape, t+3**n*az)
                    value = tuple(times(p, inverse(r)) for p, r in zip(top, bottom))
                    rhs = times(times(f(model, cx), f(model, q*x+v)),
                                inverse(times(f(model, cz), f(model, v))))
                    require(value[i] == rhs, "selected coordinate")
                    pair.append(value)
                require(all(pair[0][k] == pair[1][k] for k in range(4) if k != i),
                        "leak to another coordinate")
                checked += 1
    print(f"{checked} two-point grid comparisons passed, including negative displacements.")


def shapes():
    seen = set()
    for modulus in (2, 6, 35, 72, 210):
        v = 1000*modulus + 1
        u = v + 12*modulus
        F = (u**4+u**2*v**2+v**4)//3
        G = modulus**2*(u**2-v**2)//4
        require(12*F*G == modulus**2*(u**6-v**6), "parameters")
        for h in range(100, 180):
            i, j = modulus*h+1, modulus*(h+1)+1
            require(gcd(i, j) == 1, "nonprimitive parameters")
            A, B = u*(F*i*i+G*j*j), v*(F*i*i-G*j*j)
            x, y = modulus*u*v**3*i*j, modulus*v*u**3*i*j
            cases = [(3, (A+x, B-y, A-x, B+y))]
            t, s = modulus*h*1000+1, modulus*h
            cases.append((2, (u*t+v*s, v*t-u*s, u*t-v*s, v*t+u*s)))
            for k, e in cases:
                a, b, c, d = e
                require(a > c > d > b > 0 and 100*a < 102*b, "ordering or clustering")
                require(all(z % modulus == 1 for z in e), "wrong residue")
                require(a**k+b**k == c**k+d**k, "no equality")
                require(u**(k-1)*(a-c) == v**(k-1)*(d-b), "ratio")
                normalized = tuple(z//gcd(*e) for z in e)
                require(normalized not in seen, "shape repeated")
                seen.add(normalized)
    print(f"{len(seen)} distinct clustered square and cube shapes passed.")


if __name__ == "__main__":
    centered_test()
    independence_test()
    carry_test()
    end_to_end()
    grid_test()
    shapes()
