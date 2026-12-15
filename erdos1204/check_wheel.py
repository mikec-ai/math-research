"""Small exact diameters for arbitrary and reflection-symmetric admissible sets.

Independent replay of para1lel's Left to Solve notes #1181789 and #1181791
https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i.R1.H1
The signed-root enumeration is separate. No asymptotic inference.
Run with python3 -OB check_wheel.py or add --show for witnesses.
"""
from itertools import combinations
from math import gcd, isqrt, prod
import sys


def primes(k):
    return [p for p in range(2, k + 1) if all(p % a for a in range(2, isqrt(p) + 1))]


def valid(t, k):
    return (len(t) == len(set(t)) == k and
            all(len({a % p for a in t}) < p for p in primes(k)))


def wheel(k, cap=13):
    # CRT translates any admissible set into units. Consecutive k units
    # minimize span at a fixed start, including across multiple wraps.
    modulus = prod(primes(min(cap, k)))
    units = [a for a in range(modulus) if gcd(a, modulus) == 1]
    n = len(units)
    units.extend(units[j % n] + (1 + j // n) * modulus for j in range(k - 1))
    bound = min(units[i+k-1] - units[i] for i in range(n))
    for i in range(n):
        if units[i+k-1] - units[i] == bound:
            t = tuple(a - units[i] for a in units[i:i+k])
            if valid(t, k):
                return bound, t
    return bound, None


def symmetric(k, lower):
    # For k>=2 the same parity forces an integer midpoint. For odd k
    # the midpoint is selected. Each missed residue forces its opposite.
    need = k // 2
    ps = primes(k)

    def visit(roots, i):
        if len(roots) < need:
            return None
        if i == len(ps):
            return roots[:need]
        p = ps[i]
        for r in range(k % 2, p // 2 + 1):
            left = [a for a in roots if a % p not in (r, -r % p)]
            result = visit(left, i + 1)
            if result is not None:
                return result
        return None

    # Multiples of the primorial give a guaranteed stopping point.
    for h in range((lower+1)//2, need * prod(ps) + 1):
        roots = visit(list(range(1, h+1)), 0)
        if roots is not None:
            t = tuple([-a for a in reversed(roots)] + [0]*(k % 2) + roots)
            if not valid(t, k) or t[-1] - t[0] != 2*h:
                raise ArithmeticError((k, t))
            return t
    raise ArithmeticError(k)


def main():
    print("k projected exact symmetric")
    for k in range(1, 25):
        bound, t = wheel(k)
        if t is None:
            bound, t = wheel(k, 17)
        s = symmetric(k, bound)
        d = s[-1]-s[0]
        if t is None and d == bound:
            t = tuple(a-s[0] for a in s)
        if t is None or not valid(t, k) or t[-1]-t[0] != bound:
            raise ArithmeticError(("uncertified diameter", k))
        if k <= 6:
            # Direct check with left endpoint zero, independent of wheels.
            for sym, goal in ((False, bound), (True, d)):
                best = min(a[-1] for tail in combinations(range(1, goal+1), k-1)
                           if valid(a := (0,)+tail, k)
                           and (not sym or all(a[-1]-v in a for v in a)))
                if best != goal:
                    raise ArithmeticError((best, goal))
        print(k, bound, bound if t else "?", d)
        if "--show" in sys.argv:
            print("  unrestricted", t, "symmetric", s)


if __name__ == "__main__":
    main()
