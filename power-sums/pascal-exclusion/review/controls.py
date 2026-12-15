"""Check both directions of the pivot recurrence on exact binomial ratios."""
from fractions import Fraction
from math import comb, isqrt


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))


def pivot(n, d, j, k, q):
    t = n-2*j
    assert q > t+2*d and (n+k) % q == 0
    def f(x):
        return x*x-1 if k == 3 else x**3-4*x
    denominator = comb(n, j-2)
    for i in range(d+1):
        ratio = Fraction(comb(n, j-i), denominator)
        assert ratio.denominator % q
        assert (ratio.numerator*f(t+4)
                - (-1)**i*ratio.denominator*f(t+2*i)) % q == 0


def main():
    if not __debug__:
        raise SystemExit("Enable assertions")
    hits, eligible = [], 0
    tests = {3: 0, 4: 0}
    small = set()
    for n in range(4, 321):
        row = [comb(n, i) for i in range(n//2+1)]
        sums = set()
        for i, left in enumerate(row):
            for right in row[:i+1]:
                if left+right in sums:
                    hits.append(n)
                sums.add(left+right)
        if prime(n+2) and prime(n+4):
            assert n not in hits
            eligible += 1
        for k in (3, 4):
            q = max(p for p in range(2, n+k+1) if (n+k) % p == 0 and prime(p))
            for t in range(n % 2, min(n-5, 20), 2):
                j = (n-t)//2
                d = min(j, (q-t-1)//2, 15)
                if d >= 3:
                    pivot(n, d, j, k, q)
                    tests[k] += 1
                    if t <= 2:
                        small.add((k, t))
    assert len(small) == 6
    assert {19, 21, 52}.issubset(hits) and eligible > 0
    # n+2 prime alone cannot exclude the balanced span four.
    assert prime(21+2) and comb(21, 10)+comb(21, 6) == 2*comb(21, 8)
    # A concrete example beyond the finite search. Since log n < bit_length(n),
    # these entirely integral inequalities imply both thresholds of Test 2.
    p, q = 10_000_000_033, 84_745_763
    n = 2*p-2
    upper = n*n.bit_length()
    assert prime(p) and prime(q) and p+1 == 118*q
    assert p**4 > 9**4*upper**3 and q*q > 36*upper
    print(f"Test 2 thresholds pass at row {n}, with q={q}.")
    print(f"All-pairs check through row 320. {eligible} twin-prime rows clear.")
    print(f"Pivot checks. {tests[3]} at n+3 and {tests[4]} at n+4, including t=0,1,2.")


if __name__ == '__main__':
    main()
