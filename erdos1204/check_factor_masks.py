"""Replay the local factor, parity reduction and log convolution exactly."""
from fractions import Fraction as Q
from itertools import product
from math import prod


def factors(n):
    out = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        out[n] = 1
    return out


def check(h, primes):
    all_classes = 0
    for flags in product([0, 1], repeat=len(primes)):
        allowed = {p for p, bit in zip(primes, flags) if bit}
        masks = [range(1, p) if p in allowed else [0] for p in primes]
        counts = [0] * (h+1)
        for a in product(*masks):
            all_classes += 1
            for n in range(1, h+1):
                counts[n] += all(n % p != b for p,b in zip(primes,a))

        step = 2 if 2 in allowed else 1
        odds = allowed - {2}
        scale = prod((Q(p-2,p-1) for p in odds), start=Q(1))
        denom = prod(map(len, masks))
        euler = prod((1+Q(1,p-2) for p in odds), start=Q(step))
        if scale*euler != step:
            raise ArithmeticError('Euler product')
        def f(r):
            fs = factors(r)
            if set(fs).intersection(primes) - allowed:
                return Q(0)
            return prod((Q(p-1,p-2) for p in fs if p in odds), start=Q(1))

        for n in range(1,h+1):
            expected = scale*f(n//step) if n % step == 0 else 0
            if expected != Q(counts[n],denom):
                raise ArithmeticError((n,flags,'class average'))
            # Compare the coefficient of each log p separately.
            for p,b in factors(n).items():
                c = Q(1,p-2) if p in odds else Q(0)
                rhs = sum(f(n//p**j)*(1-(-c)**j)
                          for j in range(1,b+1) if p in allowed or p not in primes)
                if b*f(n) != rhs:
                    raise ArithmeticError((n,p,flags,'log identity'))
    return all_classes


if __name__ == '__main__':
    print(check(80,[2,3,5,7,11,13]),'complete masks checked on [1,80]')
