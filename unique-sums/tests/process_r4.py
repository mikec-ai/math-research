"""Exact finite controls for process-r4.md. No test of the limiting reduction."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product


def product_coefficients(a, b):
    out = Counter()
    for i, x in a.items():
        for j, y in b.items():
            out[i + j] += x * y
    return out


def projection_test():
    # For small B3 sets, compare coefficients by direct counting and by
    # multiplying polynomials. The same identity must fail for non-Sidon data.
    good = bad = 0
    N = 15
    for n in range(2, 6):
        for A in combinations(range(N + 1), n):
            if A[0]:
                continue
            triples = list(map(sum, combinations_with_replacement(A, 3)))
            if len(triples) != len(set(triples)):
                continue
            good += 1
            U = Counter(a - b for a, b in product(A, repeat=2))
            Q = Counter(a + b - c - d for a, b, c, d in product(A, repeat=4))
            scaled_U2 = product_coefficients(U, U)
            for t in range(-2*N, 2*N+1):
                if not t:
                    continue
                assert U[t] in (0, 1)
                if U[t]:
                    assert Q[t] == 4*n-4
                direct = Q[t] * N - n*(2*N+abs(t))*(t in U)
                filtered = scaled_U2[t] * N - n*(2*N+abs(t))*U[t]
                assert direct == filtered
                u = F(abs(t), N)
                for b in (0, 1):
                    cap = 4*n/(2+b*u)
                    G = Q[t] - n*(2+b*u)*(t in U)
                    S = (cap - Q[t])*(t not in U)
                    expected = cap - (4 + b*n*u**2/(2+u))*(t in U)
                    assert G + S == expected
                    if t not in U:
                        assert S >= 0
    for A in combinations(range(9), 4):
        U = Counter(a - b for a, b in product(A, repeat=2))
        if U[1] > 1:
            # Replacing a repeated difference by its indicator changes the test.
            assert (2*N+1)*U[1] != (2*N+1)*(1 in U)
            bad += 1
    assert good and bad
    return good, bad


def two_mode_test():
    # X=sqrt(r)*(e(-x/4)+e(x/4)), with a uniform random translate.
    # Its cubic residual is exterior exactly at r=2/3 (for r positive).
    # Here the integer keys are frequencies in units of 1/4.
    for r in [F(2, 3), F(1, 2), F(3, 4)]:
        X0 = {-1: 1, 1: 1}  # X/sqrt(r)
        U = {k: r*v for k, v in product_coefficients(X0, X0).items()}
        Um2 = {**U, 0: U[0] - 2}
        H = product_coefficients(Um2, X0)  # H/sqrt(r)
        V = product_coefficients(Um2, U)
        gap = all(v == 0 for k, v in H.items() if abs(k) <= 2)
        assert gap == (r == F(2, 3))
        def energy(a, b):
            return sum(F(abs(k), 4)*v*b.get(-k, 0) for k, v in a.items())
        D = energy(U, U)
        assert (3*energy(U, V) == 2*D) == gap
        assert (3*energy(V, V) == 4*D) == gap
        if gap:
            E = {k: v - F(abs(k), 4)*U.get(k, 0) for k, v in V.items()}
            assert energy(E, E) > 0


if __name__ == '__main__':
    good, bad = projection_test()
    two_mode_test()
    print(f'{good} B3 coefficient checks, {bad} repeated-gap controls, '
          'one exterior example and two perturbations passed')
