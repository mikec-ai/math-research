"""Replay the two formal row tests and their failure controls using integers."""
from math import comb, isqrt


def sieve(limit):
    # Largest prime divisors, so one comparison tests every permissible q.
    largest = [0] * (limit+1)
    for p in range(2, limit+1):
        if not largest[p]:
            for m in range(p, limit+1, p):
                largest[m] = p
    return largest


def families(n, largest):
    """Return zero or a witnessing prime for each theorem in Exclusion.lean."""
    scale = n * n.bit_length()
    odd = even = 0
    if largest[n+2] == n+2:
        q = largest[n+4]
        if q > n or (q*q > 25*scale and q**3 > 54*scale**2):
            odd = q
    if n >= 65536 and n % 2 == 0 and largest[n//2+1] == n//2+1:
        q = max(largest[n+3], largest[n+4])
        if q*q > 25*scale:
            even = q
    return odd, even


def maximal(n):
    row = [comb(n, i) for i in range(n//2+1)]
    return len({v+w for i,v in enumerate(row) for w in row[i:]}) == comb(n//2+2, 2)


def main():
    if not __debug__:
        raise SystemExit("Assertions must be enabled")
    limit = 1_000_000
    largest = sieve(limit+4)
    known = {6,7,19,52} | {k*k-d for k in range(4,isqrt(limit+4)+1)
                            for d in (2,3,4) if k*k-d <= limit}
    counts = [0,0]
    new = [0,0]
    sample = [None,None]
    for n in range(limit+1):
        hits = families(n, largest)
        assert not all(hits)
        for i,q in enumerate(hits):
            if q:
                assert n not in known and largest[q] == q
                assert (n+4)%q == 0 or (i == 1 and (n+3)%q == 0)
                counts[i] += 1
                if n > 100000:
                    new[i] += 1
                    if sample[i] is None and q <= n:
                        sample[i] = (n, n+2 if i == 0 else n//2+1, q)
    assert all(sample)
    assert all(maximal(n) == (n not in known) for n in range(401))
    # Removing the q threshold accepts the square row n=21 (p=23, q=5).
    assert largest[23] == 23 and largest[25] == 5 and not maximal(21)
    # Removing primality of p accepts n=19 because 23 itself is prime.
    assert largest[21] != 21 and largest[23] == 23 and not maximal(19)
    # An even square row two below twice a prime also survives without the q cutoff.
    n = min(n for n in known if n >= 65536 and not n%2 and largest[n//2+1] == n//2+1)
    assert not any(families(n,largest))
    print(f"Through {limit} the two Lean tests cover {counts[0]} and {counts[1]} rows.")
    print(f"Above 100000 in that range they cover {sum(new)} distinct rows.")
    print(f"First examples above 100000 with q ≤ n, as (n,p,q): {sample}.")
    print(f"Known rows protected: {len(known)}. Weakened tests rejected at 19, 21 and {n}.")
    print("All unordered sums checked independently through 400, including doubles.")
    print("The larger range counts row certificates only. It is not a search of all rows.")


if __name__ == '__main__':
    main()
