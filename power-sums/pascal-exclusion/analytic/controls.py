"""Exact checks of the plateau geometry, residue transfer and failure controls."""
from fractions import Fraction as Q
from math import ceil, floor, isqrt


def windows(U, tau, delta):
    """Length of full inner plateaus inside full outer gates, losing partial units."""
    if tau is None:
        return max(0, floor(U)-ceil(U/2)) * delta/2
    return sum(max(0, floor((k+Q(3,8))*tau)-ceil((k+Q(1,4))*tau)) * delta/2
               for k in range(ceil(U/tau/2), floor(U/tau)))


def prime_list(n):
    flags = bytearray([1]) * (n+1)
    for p in range(2, isqrt(n)+1):
        if flags[p]:
            flags[p*p::p] = bytes((n-p*p)//p+1)
    return [p for p in range(2, n+1) if flags[p]]


def check():
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    primes = prime_list(2000*127)
    tests = 0
    witnessed = [0, 0]
    for d in [8, 29, 127]:
        for t in [0, 100*d-1, 100*d, 100*d+1, 1009*d]:
            Z = 8000*(t+d)
            small = t < 100*d
            P = (1000 if small else 10)*d
            U = Q(Z,P)
            for ell in [ceil(Q(d,d.bit_length()**2)), d//2, d]:
                tests += 1
                delta = Q(ell, 2*P)
                assert windows(U, None if small else Q(Z,t), delta) >= U*delta/128
                for p in primes:
                    if p > 2*P:
                        break
                    if p < P or 2*P*(Z%p) >= p*ell:
                        continue
                    if not small and 2*(t%p) > p:
                        continue
                    assert Z%p < ell and 2*(t%p) <= p
                    witnessed[int(small)] += 1
    assert min(witnessed) > 0
    # Without the large separation, both real frequencies can coincide.
    # For tau=1 a gate [1/4,3/8] misses every first plateau of width <=1/20.
    assert windows(Q(10), Q(1), Q(1,20)) == 0
    # Dropping the second support restriction can admit a shared prime even
    # with Z >= 8000*(t+d), P chosen correctly and first phase on the plateau.
    d, t, ell, p = 2, 201, 2, 29
    P = 10*d
    Z = p*60000 + 1
    assert p in primes and Z >= 8000*(t+d) and P <= p <= 2*P
    delta = Q(ell,2*P)
    assert delta/4 <= Q(Z%p,p) <= 3*delta/4
    assert 2*(t%p) > p and (Z-1)%p == (Z+t+1)%p == 0
    print(f"{tests} test windows, {sum(witnessed)} support incidences, both removals rejected.")


if __name__ == "__main__":
    check()
