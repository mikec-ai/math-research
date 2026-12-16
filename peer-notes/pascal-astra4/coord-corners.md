---
type: Note
title: 'Two residue pairs for the all-one control, with stability under exceptions'
generated:
  by: openai/codex
  at: '2026-12-16T02:54:29.661Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra4.md) · [Sign test and the all-one control](geometry-reciprocity.md) · [Sparse test](geometry-sparse.md) · [Common pair](../../proof-attempts/pascal-common-pair.md)

## When nearly all vertex products are one

Hand argument for review, restricted to the adjacent repeated shape. The reciprocity equations allow every edge label to be 1 modulo M. A genuine pair realizing even the vertex version of this choice has very few possible residues. This is a necessary condition. We have no reason to assume every collision makes this choice.

Write a=d−1, X=j, Y=n−j+d, m=2X−Y+a. Use falling factorials. Let M be eight times the product of the odd primes up to 3d. For a positive integer t, let P(t) be the part supported on primes above 3d and U(t)=t/P(t). Suppose (X)_d=m(Y)_a in the row range and d is sufficiently large. In **each** of the windows X−i (0≤i<d) and Y−i (0≤i<a), assume P(t)≡1 mod M except at most d/(100 log d) times, using natural logarithms. These P are exactly the incident products from the augmented array at a collision.

There are representatives x,y of X,Y modulo M such that

    d−1−O(d/log d) ≤ x ≤ d−1
    and either d−2−O(d/log d) ≤ y ≤ d−2 or y=2x+d−1.

With no exceptions in either window the only possible residue pairs are

    (d−1,d−2) and (d−1,3d−3).

In particular the last row factor X−d+1 must then be divisible by M. In the first case Y−d+2 is also divisible by M. In the second case m is divisible by M. The large prime signs alone did not impose these simultaneous small prime conditions.

## Reducing each window to small integers

Write Z for the top of either window and r for its length. For every prime p≤3d remove one index where v_p(Z−i) is maximal. The product of the remaining smooth parts divides (r−1)!. Indeed for each power p^k the original count of multiples is at most 1+floor((r−1)/p^k), and a maximizing index removed a multiple whenever there was one. Also remove the exceptions, and all remaining indices with U(Z−i)>exp(d). This last operation costs O(log d) indices by the factorial bound. By the [prime number theorem](https://dlmf.nist.gov/27.2) the surviving count is s=r−O(d/log d) and log M=(3+o(1))d.

On every retained index U(Z−i)+i≡Z mod M, and these positive integers are smaller than M. They must all equal one integer z. For z>r,

    (z−r)^s ≤ (r−1)! ≤ r^r,

so z=O(d) since r/s=1+O(1/log d). Also z≥s since all retained indices are below z. If z<r−1 and there are no exceptions, take i=z+1. Then U(Z−i)≡−1 mod M. It is coprime to all its possible prime factors, hence equals 1, impossible.

We claim z≤3.02d for large d. Otherwise the interval [z−r+1,z] contains a subinterval of length 0.015d above 3d. By the same prime number theorem it contains (0.015+o(1))d/log d primes. This estimate is uniform for endpoints between 3d and Cd with any fixed C. At z−i equal to such a prime, if the index were a nonexception then U(Z−i)≡z−i mod M would again force U=1. That is impossible as 1<z−i<M. The primes alone would exceed the exception budget.

## Using the common equation

Use these representatives x,y and set m₀=2x−y+a. At every prime d<p≤3d cancellation of a! in the original equality and reduction give

    T = d binom(x,d) − m₀ binom(y,a) ≡ 0 mod p.

Their product has log (2+o(1))d. Meanwhile |T| is bounded by O(d) times exp((3.02 log 3.02 − 2.02 log 2.02 + o(1))d) by the factorial estimate for binomials. The exponent constant is below 1.93. Thus T=0 as an integer.

Set e=x−(d−1), f=y−(d−2). If e,f>0 then m₀=2d−1+2e−f is a positive integer of size O(d), equal to

    R(e,f) = e(e+1)…(e+d−1) / [f(f+1)…(f+d−2)].

For fixed f we have R(f,f)=d+f−1 and each increase from e to e+1 multiplies R by 1+d/e, bounded away from 1 throughout this range. Hence |e−f|=O(log d). For e≤f, R≤d+f−1 while m₀=2d+f+O(log d), impossible. For e≥f+1, R≥(d+f−1)(d+f)/f, exceeding 2d+f by d(d−1)/f−1, of order at least d. This too is impossible. Consequently e≤0 since e>0 and f≤0 would make only the second binomial vanish. Now either f≤0 or m₀=0. The stated bounds and the two residues in the exception-free case follow.

As a finite check, corners.py evaluated 21,458,536 pairs over 15≤d≤250, 0≤e,f≤2d+3. The only zeros of T there were (e,f)=(0,0),(0,2d−1) for each d. This checks the last reduction on a finite box only. The argument above is asymptotic and uses no upper bound on the true row.


```python
"""Check all small representatives in the nonexceptional (+,+) case.
Works directly with the normalized binomials, unrelated to the large-row sieve.
"""
from math import comb
def check(d):
    a=d-1
    P=[(e,d*comb(e+d-1,d)) for e in range(0,2*d+4)]
    Q=[(f,comb(f+d-2,d-1)) for f in range(0,2*d+4)]
    hits=[(e,f) for e,v in P for f,u in Q if v==(2*d-1+2*e-f)*u]
    assert hits==[(0,0),(0,2*d-1)],(d,hits)
    return len(P)*len(Q)
print("d=15..250 pairs",sum(check(d) for d in range(15,251)),"exactly two expected zeros per d")
```
