"""Test saturation at the actual differences in the Erdős 241 reduction."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product
from math import comb, gcd


def parity(t, differences):
    return t % 2 == 0 and t//2 in differences


def multipliers(n, t, differences):
    return {m for m in range(n-1, n+2)
            if m*t % 2 == 0 and m*t//2 in differences
            and m % 2 == parity(t, differences)}


def residue_bound(B, Q, k, scores):
    n, N = len(B), max(B)
    sizes = Counter(x % k for x in B)
    for size in sizes.values():
        assert comb(size+2, 3) <= 3*(N//k)+1
    h = sum(comb(size, 2) for size in sizes.values())
    S = sum(size**2 for size in sizes.values())
    differences = Counter((a-b) % k for a, b in product(B, repeat=2))
    energy = sum(count for t, count in Q.items() if t % k == 0)
    assert differences[0] == S == n+2*h
    assert energy == sum(count**2 for count in differences.values())

    # Both upper bounds use the actual residue count, including the
    # contribution of equal pairs. Cross-multiply to keep every check exact.
    quad = 2*n*n-n + 4*(n-1)*(2*N//k+h)
    mixed = (2*n-3)*S + 2*n*(3*N//k+1)
    assert S*S <= energy <= min(quad, mixed)
    assert 4*h*(h+1) <= n*(n-1)+4*(n-1)*(2*N//k)
    extra = n*(n-1)+2*n*(3*N//k) - (4*h*h+6*h)
    assert extra >= 0 and (k-1)*extra >= (n*n-S)**2
    assert (k-1)*(k*energy - n**4) >= (k*S - n*n)**2
    scores["mixed" if mixed < quad else "quad" if quad < mixed else "tie"] += 1
    if B == (0, 1, 4) and k == 3:
        assert energy == 33 > 2*n*(3*N//k+1)  # ignoring the exceptional triples
    return h


def replay(B, examples, scores):
    n, N = len(B), max(B)
    differences = {a-b for a in B for b in B}
    Q = Counter(a+b-c-d for a, b, c, d in product(B, repeat=4))
    pairs = list(combinations_with_replacement(B, 2))
    representations = {}
    for x, y in product(pairs, repeat=2):
        t = sum(x) - sum(y)
        if t > 0 and t not in differences:
            representations.setdefault(t, []).append((x, y))

    allowed = {t for t in range(1, 2*N+1) if t not in differences
               and (2*N+t)*(2*n-3) <= 4*N*n}
    for t in range(1, 2*N+1):
        assert Q[t] % 2 == parity(t, differences)
    with_parity = {t for t in allowed
                   if (2*N+t)*(2*n-2-parity(t, differences)) <= 4*N*n}
    retained = {t for t in with_parity if multipliers(n, t, differences)}
    bound = sum(residue_bound(B, Q, m // gcd(m, 2), scores)
                for m in range(n-1, n+2))
    assert len(retained) <= bound

    high = 0
    for t, rows in representations.items():
        pos, neg = Counter(), Counter()
        m = 0
        for x, y in rows:
            assert not pos.keys() & set(x) and not neg.keys() & set(y)
            half = x[0] == x[1] and y[0] == y[1]
            pos.update(x[:1] if half else x)
            neg.update(y[:1] if half else y)
            m += 1 if half else 2
        # Subtract one copy of B in each slot, then transpose deficits.
        plus = (pos - Counter(B)) + (Counter(B) - neg)
        minus = (neg - Counter(B)) + (Counter(B) - pos)
        deficit = n - (Q[t]+1)//2
        assert deficit == plus.total() == minus.total() >= 1
        assert m*t == 2*(sum(plus.elements()) - sum(minus.elements()))
        assert abs(m-n) <= deficit and m % 2 == Q[t] % 2
        assert Q[t] <= 2*n-2 and (2*N+t)*Q[t] <= 4*N*n
        assert (2*N+t)*(Q[t]+parity(t, differences)) <= 4*N*n
        if Q[t] >= 2*n-3:
            high += 1
            assert t in retained and m in multipliers(n, t, differences)
            examples[B, t] = (Q[t], m, multipliers(n, t, differences))
    if B == (0, 1, 4, 13):
        assert 5 in with_parity - retained and Q[5] == 4
        assert 2 in retained and Q[2] == 3  # necessary condition is not sufficient
    return len(allowed), len(with_parity), len(retained), high


def main():
    examples = {}
    scores = Counter()
    count = old = baseline = new = actual = 0
    for n in range(2, 6):
        for tail in combinations(range(1, 33), n-1):
            B = (0, *tail)
            triples = combinations_with_replacement(B, 3)
            if len(set(map(sum, triples))) != comb(n+2, 3):
                continue
            before, middle, after, high = replay(B, examples, scores)
            count += 1
            old += before
            baseline += middle
            new += after
            actual += high
    print(f"{count} sets, positive shifts allowed by drift {old}, plus parity {baseline}")
    print(f"Retained by the multiple test {new}, attained {actual}")
    assert (count, old, baseline, new, actual) == (3994, 102136, 60624, 12594, 1670)
    assert scores == {"mixed": 7500, "quad": 4118, "tie": 364}
    print("Smaller energy bounds", dict(sorted(scores.items())))
    assert examples[(0, 1, 4, 13), 8] == (5, 3, {3})
    assert examples[(0, 1, 5, 12), 6] == (6, 4, {4})
    assert examples[(0, 1, 4, 15, 24), 5] == (8, 6, {6})


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without optimization so the checks execute")
    main()
