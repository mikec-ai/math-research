"""Exact checks for R5. No floating point optimization or external packages."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations_with_replacement, product


def check_tent(N, n, full=False):
    M = 2*N
    q = 2*n*n-n
    a = F(n**4-q, M-1)
    # The triangular sequence is an autocorrelation. Both weights are positive.
    assert 0 < a <= 2*n-2 < q
    assert a*M + (q-a) == n**4
    if full:
        row = {t: (q if not t else a*(1-F(abs(t), M)))
               for t in range(-M, M+1)}
        assert sum(row.values()) == n**4
        assert all(0 <= v <= 2*n-2 and (M+abs(t))*v <= 2*M*n
                   for t, v in row.items() if t)
        # Compute the central coefficient after smoothing independently.
        L = 1
        while L**6 < N**5:
            L += 1
        central = sum(row[t]*(L-abs(t)) for t in range(1-L, L))/L**2
        assert F(n**4, M+L) <= central <= 2*n-2+F(q, L)


for p, n in [(7,10), (11,17), (13,20), (17,26), (101,159)]:
    check_tent(p**3, n, p <= 17)
for n in range(2, 1001):
    check_tent(((n+2)**3+3)//4, n)


def audit(B, N):
    n = len(B)
    triples = list(map(sum, combinations_with_replacement(B, 3)))
    assert len(set(triples)) == len(triples)
    Q = Counter(a+b-c-d for a,b,c,d in product(B, repeat=4))
    D = {a-b for a,b in product(B, repeat=2) if a != b}
    assert len(D) == n*(n-1) and all(Q[t] == 4*n-4 for t in D)
    cap = lambda t: min(2*n-2, F(4*N*n, 2*N+abs(t)))
    assert all(v <= cap(t) for t,v in Q.items() if t and t not in D)
    slack = sum(max(0, v-cap(t)) for t,v in Q.items() if t)
    assert slack <= (4*n-4)*len(D)
    # Parseval on the centered energies of every contiguous class partition.
    for cuts in range(1 << (n-1)):
        bins = [[]]
        for i, b in enumerate(B):
            bins[-1].append(b)
            if cuts >> i & 1:
                bins.append([])
        coefficients = Counter()
        for group in bins:
            coefficients.update(x-y for x,y in product(group, repeat=2) if x != y)
            assert sum(v*v for v in coefficients.values()) == sum(coefficients.values())
        assert sum(coefficients.values()) == sum(len(g)**2 for g in bins)-n
    return slack


assert audit((0,1,4,27), 27) == F(86986,1155) > 72
audit((0,30,31,52,148,225,270,319), 343)
print('R5 tent, smoothing, shared slack and spectral partition checks passed.')


def cyclic(K):
    h = [F(K, K+j) for j in range(K+1)]
    slopes = [x-y for x,y in zip(h, h[1:])] + [F(0)]
    weights = [x-y for x,y in zip(slopes, slopes[1:])]
    assert min(weights) >= 0
    for t in range(K+1):
        assert h[t] == h[K] + sum(w*(j-t) for j,w in enumerate(weights,1) if j > t)
    assert sum(w*j*j for j,w in enumerate(weights,1)) + (2*K+1)*h[K] == 2*sum(h)-1


for K in [2, 16, 54, 250]:
    cyclic(K)
print('R5 cyclic triangle decomposition passed.')


def finite_optimum(p, n):
    K = 2*p**3
    H = [F(K, K+t) for t in range(1,K+1)]
    q = 2*n*n-n
    loss = 2*sum(max(0, 2*n*h-(2*n-2)) for h in H)
    b = (n**4-q-4*n*sum(H)+loss)/(2*K)
    assert 0 <= 2*K*b <= 4*n*(n-1)**2
    assert q-2*n-loss-b > 0
    # Every larger size violates the summed drift inequality.
    m = n+1
    assert m**3-4*m*m+6*m-3 > 4*sum(H)


for p,n in [(3,6),(5,10),(7,13)]:
    finite_optimum(p,n)
print('R5 exact cyclic LP maxima at p=3,5,7 are 6,10,13.')
