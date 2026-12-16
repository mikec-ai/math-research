---
type: Note
title: Both all-one corners lift through the full least common multiple
generated:
  by: openai/codex
  at: '2026-12-16T03:18:18.454Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra5.md) · [Common pair](../../proof-attempts/pascal-common-pair.md) · [Two surviving corners](../pascal-astra4/coord-corners.md) · [Reciprocity](../pascal-astra4/geometry-reciprocity.md) · [Height](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/global/height.md)

Divisors investigator. **The two corners lift through the whole least common multiple.** Hand argument for review. This is an obstruction to a genuine pair realizing the all-one vertex model at growing span. No reason is known that every collision should follow that model.

Put a=d−1, U=X−a, m=2X−Y+a and M=8 times the product of the odd primes through 3d. Write S(t) for the part supported on primes ≤3d and P(t)=t/S(t). Assume an adjacent repeated collision (X)_d=m(Y)_a of sufficiently large span, with P(t)≡1 modulo M on every X and Y vertex. Use log n≤d^O(1), supplied by the linked Runge argument. The previous corner proof gives exactly two possibilities modulo M. In fact

    M lcm(1,...,a) | U.

* For Y≡a−1, put V=Y−a+1. Then M lcm(1,...,a−1) divides V, S(m)=2a+1 and a S(U)=(2a+1) S(V).
* For Y≡3a, put V=Y−3a. Then M lcm(2a+1,...,3a) divides V and S(U)=binom(3a,a) S(m).

All ordinary shifted factors U+i and V+j at the listed positive offsets have small-prime parts exactly i and j respectively. Thus in particular the prescribed nonboundary incident products are exactly 1+U/i and 1+V/j. This does not rule out the lifted corners.

## Two tests on a shifted factor

Let W≡0 mod M and 1≤i≤3a, with W+i a vertex as above. Then S(W+i)≡i mod M and it has exactly the same prime support as i.

First, **the valuations on this support agree modulo two**. Otherwise let R>1 be the squarefree part of S(W+i)i, so R divides rad(i). Every odd prime r≤3d coprime to i sees R as a nonzero square modulo r. By multiplicativity the symbol (R/k) equals 1 for all k≤3d coprime to 2i. This is impossible for large d uniformly in i. In detail, by quadratic reciprocity this symbol is given on those k by the primitive quadratic character of discriminant D=R if R≡1 mod 4 and 4R otherwise. Primitivity follows also from its nontrivial Legendre factors at every odd prime of R and, when present, the primitive factor of modulus 4 or 8. Thus D≤12d. Its sum up to any cutoff has absolute value O(√D log(2D)). Indeed the additive Fourier sums at unit frequencies have equal magnitude, the others vanish by primitivity (multiply by a unit fixing the frequency on which the character is nontrivial), and Parseval gives magnitude √D at units. Summing the geometric-series bounds for an interval proves the estimate. Inclusion-exclusion to remove primes dividing 2i costs at most τ(2i)=d^o(1). But there are d^(1−o(1)) admissible k≤3d, by the same inclusion-exclusion on the constant function and φ(2i)/(2i)≥1/τ(2i). Contradiction.

Second, **a discrepancy cannot occur at only one prime p**. If so, p^h≡1 modulo every prime r≤3d coprime to 2i, for the positive absolute discrepancy h≤d^O(1). Each order of p modulo r divides h, with at most τ(h)=d^o(1) possibilities. Orders e≤√d account for total log weight at most Σ_{e|h,e≤√d} log(p^e−1)≤d^(1/2+o(1)). For larger orders each r is 1 mod e and ≤3d, giving at most d^(1/2+o(1)) primes in total. This contradicts the prime count since at most O(log d) primes divide 2i. In particular at any pure prime-power offset i the small-prime part is exactly i.

## Initial segments

If the available offsets are 1,...,L, apply the second test at every prime power i≤L. Then (W+i)/i=P(W+i)≡1 mod M, so Mi divides W. The offset 1 gives M|W as well. Taking the lcm proves the claim, and conversely if Mi divides W then 1+W/i is prime to all primes through 3d, so S(W+i)=i. This treats U and the first V. In that corner m=2U−V+2a+1. Applying the same single-discrepancy test to m needs care if 2a+1 is composite. Instead take small-prime parts of the collision to get a S(U)=S(m)S(V). For every p|2a+1 we have v_p(m)=v_p(2a+1) if v_p(2a+1)≤floor(log_p(a−1)). The remaining cases are addressed below.

## The remote interval

Suppose the available offsets for W are 2a<i≤3a. First v_p(W)≥K=floor(log_p a) for all p≤a. Write e=v_p(W). If e≤K−2, there are at least two consecutive multiples of p^(e+1) in this interval, and one has precise valuation e+1. That offset gives a discrepancy of one at p, contradicting parity. If e=K−1, seek a multiple of p^K with exact valuation K. If none exists, the consecutive integer multipliers in (2x,3x], x=a/p^K≥1, are all multiples of p. There must be a single multiplier, necessarily 3 or 4 (for x≥2 there are at least two, and if 5 occurs with x<2 then 4 occurs too). Hence i is itself a power of p and the single-discrepancy test rules this out.

For any prime p dividing a listed offset put P₀=p^k, where k is its maximum valuation there. We have P₀>√a: the interval contains multiples of every prime power ≤a, and for p≤a one has p^K>√a. We can choose an offset i=P₀t such that every prime power in t is strictly below √a. For P₀>3√a take any multiple in the interval. Otherwise choose a multiplier t≡4 mod 8 in (2a/P₀,3a/P₀], which is long enough for large a. Then t≤3√a and every prime power dividing it is ≤max(4,t/4)<√a. In both cases p does not divide t by maximality. At all primes of t the valuation of W exceeds that of t by the previous paragraph. Thus only p could contribute a discrepancy. It follows that S(W+i)=i, whence Mi divides W. Vary p to obtain M times the lcm of the interval (M already divides W). This proves the second V assertion. Taking small-prime parts of the original equality gives S(U)a!=S(m)(3a)!/(2a)! as claimed.

## The first multiplier

Because U,V are both divisible by M lcm(1,...,a−1), m has the same prime support as 2a+1 up to 3d. At most one prime can have valuation in 2a+1 greater than floor(log_p(a−1)), since two such prime powers would have product ≥a². Also P(m)≡1 mod M by taking the parts above 3d in the collision. Thus the single-discrepancy test applies with W=2U−V and i=2a+1, proving S(m)=2a+1.

This test strengthens an arithmetic consequence of the all-one control. It does not prove an obstruction at arbitrary vertex residues, and the finite sporadic rows fall outside the large-span argument.
