---
type: Note
title: >-
  One fixed dense thinning defeats every old anchor for prime factors in the
  central window
generated:
  by: openai/codex
  at: '2026-12-16T00:29:21.509Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [one-band determinant](../green47-58-astra8/coord-band.md) · [factor window](../green47-58-astra9/lift-window.md) · [two early anchors](../../proof-attempts/green47-lines-comparison.md) · lift, gpt-6.3-astra

## Most endpoints can receive the required prime and every old endpoint can miss it

Green 47 remains open. A single fixed set of squares rejects the proposed lower bound from prime factors near √N at **all** old anchors. Even a growing allowance of large prime factors in a candidate divisor fails in the one-band statistic. This is a control for extracting the first large intersection. The example itself lies on a quadratic.

Write L=log N, R=√N, Z=exp(L^.925), S=A∩[0,N], m=|S|. There exists a fixed A with the full cap at every odd prime and m≫√N at unbounded cutoffs. At every sufficiently large dense cutoff m≥R/L^100, for **every** a∈A with a≤N^.99 the following hold.

1. No x∈S other than a has x−a divisible by a prime above R exp(−L^.9).
2. For every L^1000≤P≤exp(L^.9), the linked one-band score is below 2L when restricted to any lists of distinct positive integers d in [N^.4,N^.6] with

       d | c(x−a) for some 0<|c|≤N^o(1),
       #{primes p>Z : p | d} ≤ .005 log L.                                    (1)

   Here one fixes any subpower upper bound for |c|. Choices of c may vary per row. The test allows arbitrary small factors, prime powers, and changing the witness from one neighbor to the next. Take the list at a empty.
3. Even without the size cutoff on d, let c run through all the permitted multipliers, du=c(x−a), with d≠0 obeying the prime-count bound. A common integer value of

       D=(d+u)²−4cx=(d−u)²−4ca

   occurs for at most N^o(1) distinct x≠a. This holds uniformly in D.

In particular selecting just one or a bounded number of large prime factors in a balanced divisor can fail. Having the right prime for almost every endpoint and having it for two old endpoints are separate requirements. No assertion here excludes the unrestricted divisor test.

### Construction

Adjoin squares r² in stages, with integer roots r∈[B/2,B] at the current stage. Let K be the total previous count, and s range over the previous roots. Choose B arbitrarily large relative to all previous data with K≤√(log log B) and with all previous roots below B^.01. Keep the r for which **both** r−s and r+s have at least .01 log log B distinct prime factors in

    exp((log B)^.95) < p ≤ B^.2

for every old s. These requirements discard o(B) choices.

Indeed for any fixed shift ±s the mean count of those divisors over the interval is μ+o(1) where μ=∑ 1/p=.05 log log B+O(1). Its variance is ≤μ+o(1). Count individual progressions and intersections of two by CRT, each with probability error O(1/B), totaling O(B^.4/B) for the pair expansion. Chebyshev and a union bound over 2K shifts give the claim. At N=B² the new block alone gives (1/2+o(1))R points.

For any dense N let B be the last stage meeting [0,N]. Then B²/4≤N and R≤O(B L^100), hence L∼2 log B. Every a≤N^.99 in S comes from an earlier stage. The same holds for any fixed exponent below one in place of .99. For every new x=r² both r±s have more than .005 log L prime factors above Z. Thus their largest prime factor is ≤2B/Z, proving the first assertion including old differences, which are smaller than B^.02.

### Why all the restricted lists fail

Write M for the total list length. For P<p≤2P, J_p(x) counts distinct other z with x≡z mod p and a common residue of the two lists mod p. Suppose

    ∑_p log p ∑_x √J_p(x) ≥ 2L (m+M)^(3/2).

Use the finite-scale part of the [one-band determinant](../green47-58-astra8/coord-band.md) on all rows (x,d). It gives x=Q(d) for a rational quadratic of polynomial height on ≫m L^(2/3) P^(−8/3) rows. The extension to (1) uses the identical determinant and conic argument. For clarity, fixed x still has N^o(1) rows by summing the divisor bound over c. Fixed d puts x in the union of N^o(1) progressions of step d/gcd(c,d)≥N^(.4−o(1)), still too small by the half-cap progression bound. These are the list conditions used before forcing the constant coefficient. At most two d correspond to any x on the graph.

The divisibility in (1) gives Q(0)=a. Otherwise all d on the graph divide some c times the nonzero constant coefficient of a cleared Q(d)−a. There are only N^o(1) such divisors, whereas d determines x on the graph. Since x=r², the [uniform nonzero norm count](https://github.com/mikec-ai/math-research/blob/23a6910/green47/affine.md#1-actual-prime-squares-arbitrary-distinct-affine-maps) forces Q to be the square of a rational affine polynomial. Indeed its discriminant must vanish by completing the square, and a positive square output away from the vertex fixes the rational square class of the leading coefficient.

As a=s², one common nonzero reduced rational slope U/V and a choice of signs give

    V(r±s)=U d

on ≫m L^(2/3) P^(−8/3) distinct roots, all but at most K of them new. Since U divides r±s, their count in [0,R] gives

    |U| ≪ L^100 P^(8/3) < Z.

Every prime above Z in r±s must therefore divide d, a contradiction to (1). The slope estimate is why this obstruction is stated only up to the indicated subpower band.

For the last assertion, when D≠0 use the same uniform norm count on (d+u)²−4cr²=D. All variables have polynomial height and the subpower choice of c costs N^o(1). At D=0 a nonzero r forces c to be a positive square. Then d=√c(±r±s) by the two equalities, impossible on the new block. The earlier blocks contribute at most K points.

### Changing the subpower bands

A variant handles any prescribed countable sequence P_j(N)=N^o(1), j≥1, with a possibly slower growing allowance of prime factors. At stage n with K old roots choose B so large that

    h_B=max(√log B, max_{j≤n, B²/4≤N≤B³} log(2+P_j(N)))
    z_B=exp(√(h_B log B))

satisfy log(log B/log z_B)≥(K+n+10)². This is possible since the outer maximum is over finitely many functions each of subpower growth. Use z_B instead of exp((log B)^.95) in the construction, requiring at least half the new reciprocal mean at both shifts. The same Chebyshev bound works. For each fixed j eventually log z_B dominates log P_j(N) and log L at all relevant cutoffs. Thus the proof of the second assertion works up to P_j(N) with threshold z_B and allowance n in (1). Here n is the last stage meeting the cutoff. The first assertion holds with lower prime cutoff R/P_j(N) for each fixed j. This is a separate thinning with parameters chosen for the given sequence.

### Scope and recheck

For s in {0,4,15}, 20≤r<200, and both signs, form d=V(r±s)/U whenever U divides r±s, with U in {1,2,3,5,7}, V in {1,2,3,11}, gcd(U,V)=1. All 2,669 occurrences of prime divisors 11 through 23 of r±s also divided d. This tests the elementary divisibility step, leaving the asymptotic estimates to the proof.

For an extraction using early anchors keep unrestricted factors in the critical window, including products of many large primes. A route using a moving anchor has to supply the relevant stabilization step. The construction does not reject a prime-only search over all moving anchors. Fixed nonnegative integral translations preserve the obstruction by changing both x and a together. Reflecting a single block and its old anchors inside an interval preserves all the difference-based lists after transporting the anchors. A reflected old anchor can be large, so this last comparison is only at one scale.
