"""Selected cyclic Sidon lifts testing the off-difference count and displacement bounds.

This finite control uses Ruzsa's CRT construction with uniform integer
heights. It tests exact counts. The seeds were selected by search and
give no success-rate estimate for a smoothed asymptotic sampling law.
"""
from collections import Counter
from itertools import combinations_with_replacement, product
from math import comb, isqrt
from random import Random


def prime(p):
    return p > 1 and all(p % d for d in range(2, isqrt(p)+1))


def cyclic(q):
    """Label j has residues j mod q−1 and g^j mod q for a primitive g."""
    assert prime(q)
    M = q*(q-1)
    g = next(a for a in range(2, q) if len({pow(a, j, q) for j in range(q-1)}) == q-1)
    S = [j + (q-1)*((j-pow(g, j, q)) % q) for j in range(q-1)]
    pairs = {(x+y) % M for x, y in combinations_with_replacement(S, 2)}
    assert len(pairs) == comb(q, 2)
    # Exact modular multiplicities using the difference histogram.
    D = Counter((x-y) % M for x in S for y in S)
    assert D.pop(0) == len(S) and max(D.values()) == 1
    D[0] = len(S)
    for t in range(1, M):
        assert sum(v*D[(r-t) % M] for r, v in D.items()) <= M + 2*len(S)
    return M, S


def sample(p, q, draws, seed):
    N = p**3
    assert prime(p)
    M, S = cyclic(q)
    rng = Random(seed)
    kept = {}
    for _ in range(draws):
        label = S[rng.randrange(len(S))]
        z = label + M*rng.randrange(N//M)
        kept.setdefault(label, z)
    assert len(kept) < draws and len(set(kept.values())) == len(kept)
    low, high = min(kept.values()), max(kept.values())
    B = sorted(z-low for z in kept.values())
    if 2*sum(B) > len(B)*N:
        B = sorted(high-z for z in kept.values())
    assert len({(x+y) % M for x, y in combinations_with_replacement(B, 2)}) == comb(len(B)+1, 2)
    return B


def replay(p, B):
    """Use only the normalized integers, enumerating every ordered row."""
    N, n = p**3, len(B)
    assert n > p and 0 == min(B) and N//24 < max(B) <= N
    assert 2*sum(B) <= n*N and len(set(B)) == n
    assert len({x+y for x, y in combinations_with_replacement(B, 2)}) == comb(n+1, 2)
    D = {x-y for x in B for y in B}
    Q = Counter(a+b-c-d for a, b, c, d in product(B, repeat=4))
    assert len(D) == n*(n-1)+1 and Q[0] == 2*n*n-n
    assert sum(Q.values()) == n**4 and all(Q[t] == Q[-t] for t in Q)
    # Missing shifts have count zero. Count failing shifts once per sign pair.
    off = {t: v for t, v in Q.items() if t > 0 and t not in D}
    on = {t: Q[t] for t in D if t > 0}
    bad = sum(v > 2*n-2 for v in off.values())
    drift = sum((2*N+t)*v > 4*N*n for t, v in off.items())
    if bad == drift == 0:
        assert max(on.values()) <= 6*n-6
        if p == 13 and n == 15:
            # Passing the two bounds does not promise the separate multiple test.
            assert off[45] == 28 and 315 not in D and 360 not in D
            assert 1218 not in D and 609 in D
            assert (2*N+1218)*(off[1218]+1) > 4*N*n
    excess = sum(on.values()) - (4*n-4)*len(on)
    assert excess > 0
    assert len({sum(r) for r in combinations_with_replacement(B, 3)}) < comb(n+2, 3)
    R = Counter(a+b-c for a, b, c in product(B, repeat=3))
    assert max(v for u, v in R.items() if u not in B) > 2
    if p == 7 and n == 9:
        assert {7, 8, 249, 251} <= set(B)
        assert 7+7+251 == 8+8+249
        assert on[80] == 42 and off[321] == 12 and excess == 105
    if p == 7 and n == 10 and bad == 0:
        assert {0, 6, 49, 89, 261, 295} <= set(B)
        assert 6+49+295 == 0+89+261
        assert on[83] == 50 and off[37] == 18 and excess == 180
        assert 178 not in B and R[178] == 5
    return n, max(off.values()), max(on.values()), bad, drift


def main():
    # Input columns p, q, draws, seed. Expected n, peak off, peak on,
    # positive off-difference violations, positive displacement violations.
    cases = (
        ((5, 7, 10, 2), (6, 8, 24, 0, 0)),
        ((5, 11, 10, 30), (7, 12, 34, 0, 0)),  # Single available height
        ((7, 13, 14, 0), (9, 12, 42, 0, 0)),
        ((7, 13, 18, 30028), (10, 18, 50, 0, 0)),
        ((13, 23, 22, 68), (15, 28, 78, 0, 0)),
        ((17, 31, 30, 367), (19, 36, 98, 0, 0)),
        ((29, 59, 49, 70), (31, 56, 166, 0, 0)),
        # Drift alone rejects the first control. Both tests reject the next.
        ((17, 31, 30, 412), (21, 40, 112, 0, 10)),
        ((7, 13, 14, 1), (10, 28, 60, 22, 30)),
    )
    for inputs, expected in cases:
        p = inputs[0]
        B = sample(*inputs)
        result = replay(p, B)
        assert result == expected, (inputs, B, result)
        n, off, on, bad, drift = result
        print(f"p={p}, n={n}, n/p={n/p:.4f}, n³/N={(n/p)**3:.4f}, "
              f"off={off}/{2*n-2}, on={on}/{4*n-4}, failures={bad}, drift={drift}")
        if p == 7 and n == 10:
            print("Matched ten-letter control" if bad else "Ten-letter witness", B)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    main()
