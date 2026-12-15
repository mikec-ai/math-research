"""Finite parity and deletion controls for lift-r4.md. Assertions required."""
from collections import Counter
from fractions import Fraction
from itertools import product

from sidon_control import cyclic, prime


def planted_block():
    # Use a larger h than the asymptotic choice so repeated indices,
    # a prescribed gap near T and a triple collision all fit a small test.
    p, h, r = 2003, 11, 19
    assert prime(p) and prime(r) and h < r < 2*h
    T, W = p**2//16, 200
    d = list(range(1, 2*h-4, 2)) + [T-3, T-1]
    assert len(set(d)) == h and all(t % 2 and 1 <= t <= T for t in d)
    y = [W + 2*p**2*(2*r*i + i*i % r) for i in range(h)]
    P = [x+a for x, t in zip(y, d) for a in (0, t)]
    assert len(set(P)) == 2*h and max(P) <= p**3
    assert y[0]+2*y[3] == 2*y[1]+y[4]
    assert {a-b for a in P for b in P if 0 < a-b <= T} == set(d)
    for a, b, c, e in product(P, repeat=4):
        t = a+b-c-e
        if t == 0:
            assert sorted((a, b)) == sorted((c, e))
        if abs(t) <= T and t % 2:
            assert {a, b} & {c, e}


def clean_sample(P, T):
    """Delete the latest bulk index of each defect, keeping the planted block."""
    M, S = cyclic(13)
    raw = [1054, 1116, 298, 20, 656, 914, 742, 304, 738, 288, 268]
    seen, bulk, gaps = set(), [], {1, 3, 5}
    rejected = Counter()
    for z in raw:
        label = z//2 % M
        assert z % 2 == 0 and label in S and z//(2*M) < 11**3//(2*M)
        if label in seen:
            rejected['label'] += 1
            continue
        seen.add(label)
        if any(abs(z-x) <= T for x in bulk):
            rejected['bulk gap'] += 1
        elif any(abs(z-x) <= T for x in P):
            rejected['plant gap'] += 1
        elif any(a+b-c-d in gaps | {0} and not ({a, b} & {c, d})
                 and {a, b, c, d} & set(P) and z in (a, b, c, d)
                 for a, b, c, d in product(P+bulk+[z], repeat=4)):
            rejected['mixed'] += 1
        else:
            bulk.append(z)
    assert rejected == {'label': 1, 'bulk gap': 1, 'plant gap': 1, 'mixed': 2}
    return sorted(P+bulk)


def check(B, expected_first):
    N, n = 11**3, len(B)
    assert n == 12 and len(set(B)) == n and min(B) == 0
    assert N//24 < max(B) <= N and 2*sum(B) <= n*N
    D = {a-b for a in B for b in B}
    assert len(D) == n*(n-1)+1
    assert {t for t in D if 0 < t <= 11**2//16} == {1, 3, 5}
    Q = Counter(a+b-c-d for a, b, c, d in product(B, repeat=4))
    assert Q[0] == 2*n*n-n
    off = {t: v for t, v in Q.items() if t not in D}
    assert all(v <= 2*n-2 and (2*N+abs(t))*v <= 4*N*n for t, v in off.items())
    assert min(t for t in D if t > 0 and Q[t] > 4*n-4) == expected_first
    if expected_first == 19:
        assert all(Q[t] == 44 for t in (1, 3, 5))
        assert max(off.values()) == 20
        assert max(Q[t] for t in D if t) <= 6*n-6
    else:
        assert {0, 268, 245, 20} <= set(B) and 0+268-245-20 == 3
        assert Q[3] > 44
    print(f'p=11 n={n} short Q={[Q[t] for t in (1, 3, 5)]} '
          f'off peak={max(off.values())} first excess={expected_first}')


def main():
    k, delta = Fraction(109, 100), Fraction(1, 1000)
    assert k**2/16 + 32*k**3*delta**2 < Fraction(75, 1000)
    assert 38*k**4/27 + 96*delta**2 < Fraction(202, 100)
    a = Fraction(101, 100)
    assert 2*k**4*(2*a*a/3-k*k/6) - 8*(k-a)*k**5 > Fraction(37, 100)
    planted_block()
    B = clean_sample([0, 1, 242, 245, 726, 731], 11**2//16)
    assert B == [0, 1, 20, 242, 245, 298, 656, 726, 731, 914, 1054, 1116]
    check(B, 19)
    check(sorted((set(B)-{1054}) | {268}), 3)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled')
    main()
