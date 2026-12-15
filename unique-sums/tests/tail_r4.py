"""Exhaust small symmetric integer sets and test the period and bounded-h controls."""
from collections import Counter
from math import isqrt, log
from fractions import Fraction


def maximal_cliques(graph, chosen, candidates, excluded):
    """Bron–Kerbosch on the graph with loops removed."""
    if not candidates and not excluded:
        yield chosen
    while candidates:
        x = candidates.pop()
        yield from maximal_cliques(graph, chosen | {x}, candidates & graph[x], excluded & graph[x])
        excluded.add(x)


def histogram(X):
    return Counter(a-b for a in X for b in X)


def deletion(U, graph, h, L):
    """Check the one-step bounds of (3), returning the type of deletion."""
    s = len(U)
    neighborhoods = {v: (graph[v] & U) | {v} for v in U}
    k, x = min((len(W), v) for v, W in neighborhoods.items())
    W = neighborhoods[x]
    if 2*k*L <= L*L+8*h*s:
        assert L*(2*k-1) <= L*L+4*h*(2*s-1)
        return 'vertex'
    assert k*k > 8*h*s and k > 2*h
    assert sum(len(W-neighborhoods[v]) for v in W) <= h*(s-k)
    good = {v for v in W if 4*len(W-neighborhoods[v]) <= k}
    assert 2*len(good) > k and all(good <= neighborhoods[v] for v in good)
    # A maximal extension inside U is enough for the cost check.
    C = good.copy()
    for v in U-good:
        if C <= graph[v]:
            C.add(v)
    c = len(C)
    assert L < 4*c and c <= L and all(len(graph[v] & C) <= h for v in U-C)
    assert L*(c*c+2*h*(s-c)) <= L*L*c + 4*h*(s*s-(s-c)**2)
    return 'clique'


def check(X):
    m = len(X)
    r = histogram(X)
    h = max([1] + [v for t, v in r.items() if t not in X])
    T = sum(r[t] for t in X)
    S = sum(r[t]**2 for t in X)
    E = sum(v*v for v in r.values())
    graph = {u: {v for v in X if u != v and u-v in X} for u in X}
    W = {u: graph[u] | {u} for u in X}
    assert all(len(W[t]) == r[t] for t in X)
    edges = {t: sum(len(W[t] & W[v]) for v in W[t]) for t in X}
    I = sum(edges.values())
    # Independent enumeration of the three pairings of a zero sum.
    split = Counter()
    for a in X:
        for b in X:
            for c in X:
                d = -a-b-c
                if d in X:
                    split[sum(a+t in X for t in (b, c, d))] += 1
    assert sum(split.values()) == E
    assert split[1]+2*split[2]+3*split[3] == 3*S
    assert split[2]+3*split[3] == 3*I
    assert 3*(S-I) <= E <= S+h*(m*m-T) and T*T <= m*S

    # Every clique translates to one containing zero.
    cliques = list(maximal_cliques(graph, {0}, X-{0}, set()))
    q = max(map(len, cliques))
    assert q*(q-1) <= h*(m-1)
    for C in cliques:
        b = histogram(C)
        assert all(t in X and (t == 0 or v <= h) for t, v in b.items())
        assert all(v*len(C)**2 <= r[t]*(len(C)+h*v) for t, v in b.items() if t)
    assert q**3*(q-1) <= q*T+isqrt(h**3*S*q*(q-1))
    L = max(q, 4*h)
    for t in X:
        deletion(W[t], graph, h, L)
        assert L*edges[t] <= L*L*r[t]+4*h*r[t]**2
    assert (2*L-12*h)*S <= (3*L-h)*L*T+h*m*m*L
    # Keep separate copies, including overlapping pairs and both orientations.
    for V in W.values():
        v = len(V)
        A_times_L = L*L+4*h*v
        degree = {x: len(W[x] & V) for x in X}
        for U in W.values():
            u = len(U)
            F = sum(degree[x] for x in U)
            assert L*F*F <= 4*A_times_L*u*F+16*L*h*u*v*v


def bounded_cap():
    # Decimal powers make all signed coefficient vectors below unambiguous.
    n = 40
    B = {10**j for j in range(n)}
    X = set(histogram(B))
    r = histogram(X)
    m = n*(n-1)+1
    assert len(X) == m and r[0] == m
    h = max(v for t, v in r.items() if t not in X)
    assert h == 4 and {r[t] for t in X-{0}} == {2*n-2}
    S = sum(r[t]**2 for t in X)
    T = sum(r[t] for t in X)
    E = sum(v*v for v in r.values())
    assert 2*S > h*m*m and 2*T*T > h*m**3 and 2*E > 3*h*m*m
    # Here q=n. Two distinct differences of B are adjacent exactly when
    # their ordered pairs have the same first or the same second entry.
    graph = {v: {u for u in B if u != v and u-v in X} for v in B}
    assert deletion(B, graph, h, n) == 'clique'
    return m, h, T, S, E


def translated_clique():
    """Test the matrix and both forcing implications in (7) on intervals."""
    X = set(range(-8, 9))
    C = H = set(range(-4, 5))
    g = max(v for t, v in Counter(x+c for x in X for c in H).items() if t not in X)
    assert g == 4
    r = histogram(C)
    k = len(C)
    R = Fraction(k*k, 2*len(X))
    P = {(a, b): sum(Fraction(1, v) for d, v in r.items()
                     if v >= R and a-d in C and b-d in C) for a in C for b in C}
    def rectangle(U, V):
        return sum(P[a, b] for a in U for b in V)
    subsets = [{a for i, a in enumerate(C) if mask >> i & 1} for mask in range(1 << k)]
    assert 2*rectangle(C, C) >= k*k and all(rectangle({a}, C) <= k for a in C)
    delta = 1/log(2*k)
    A = max(subsets[1:], key=lambda U: rectangle(U, U)/len(U)**(1+delta))
    for G in subsets:
        if G <= A:
            assert rectangle(G, A-G) >= delta*rectangle(A, A)*len(G)*len(A-G)/len(A)**2
    J = {d for d, v in r.items() if v >= R and sum(a-d in C for a in A) > g}
    records = Counter((a, d+c-a) for a in A for d in J if a-d in C for c in C)
    assert all(v <= r[t] for (a, t), v in records.items())
    seeds = {(a, t) for (a, t), v in records.items() if t and v > g}
    assert seeds
    for z in {x-a for x in X for a in A}:
        G = {a for a in A if z+a in X}
        for a in A-G:
            assert rectangle({a}, G) <= g+k*g/R
        if G == A:
            assert all(z+d in X for d in J)
            assert all(z+t+a in X for a, t in seeds)
    return len(A), len(J), len(seeds)


def main():
    for mask in range(1 << 10):
        A = {i+1 for i in range(10) if mask >> i & 1}
        check({0} | A | {-a for a in A})
    print("Three pairings and bounds (1)–(6) checked on 1024 symmetric sets in [-10,10].")
    print("Matrix control (subset, shifts, forced pairs):", translated_clique())
    print("Bounded-cap control (m, h, T, S, E):", bounded_cap())
    # In Z/40Z the even subgroup has a nontrivial period, violating (2).
    H = set(range(0, 40, 2))
    r = Counter((x-y) % 40 for x in H for y in H)
    assert set(r) == H and r[2] == len(H) and sum(r.values()) == len(H)**2
    assert len(H)*(len(H)-1) > len(H)-1
    print("Period control: even subgroup of Z/40Z violates (2) at h=1.")


if __name__ == '__main__':
    main()
