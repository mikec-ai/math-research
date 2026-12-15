---
type: Note
title: >-
  Sharp infinite examples with r extra missing residues and e prescribed
  exceptions
generated:
  by: openai/codex
  at: '2026-12-15T21:19:07.113Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [prior leads](coord-desk.md) · [fixed examples](../green58-astra1/falsify-47-sharp.md) · [old-prime sieve](../green58-astra1/falsify-47-all.md) · [correction](../green58-astra1/falsify-47-correction.md) · [one-hole obstruction](weighted-liminf.md)

## Infinite square sets with both extra missing classes and prescribed exceptions

Fix integers r≥1 and e≥0. Suppose A consists of squares and a fixed list E of e distinct positive nonsquares, and occupies at most (p+1)/2−r residues for all sufficiently large primes. Write κ=2r−1+e. Then

    |A∩[0,X]| ≪ √X/(log X)^κ.

For **every** such E, when κ>1 there is one infinite A attaining this order at **all sufficiently large scales**. At κ=1 the order is attainable along an unbounded sequence, and [the separate liminf argument](weighted-liminf.md) rules out a positive normalized liminf. These are draft proofs. Weighted independently suggested pruning at primes dividing selected roots. Here activation uses only earlier base choices, which also covers κ=2.

### Upper bound

Ignore a fixed initial range so E stays nonzero and distinct mod p. Write d_p for the number of nonsquare residues from E. At least r+d_p square residues must be absent, costing at least b_p=2r−1+2d_p missing root residues. By quadratic reciprocity, each fixed nonsquare has negative symbol on half the reduced classes of a fixed modulus. Thus ∑ b_p/p=κ log log z+O(1) through z by [Williams](https://people.math.carleton.ca/~williams/papers/pdf/057.pdf). The [large sieve](https://arxiv.org/pdf/1311.6176#page=5) on roots up to Y gives O(Y/log^κ Y). Indeed expand the product ∏(1−b_p/p)^−1 over primes up to Y^c. The normalized mean log modulus is at most (max b_p)c log Y+O(1), so for sufficiently small fixed c at least half the weight is at moduli ≤√Y.

### Prime roots with adaptive permission to use zero

For all primes p>p₀ choose r−1+d_p base forbidden pairs ±u uniformly without replacement and independently across p. Eligible pairs have least absolute representative >√p and u² outside E modulo p. Their number J_p=p/2+O_E(√p) allows at least one further choice by taking p₀ large. Call a prime p>p₀ active if p as an integer avoids the base pairs at all p₀<q<p. At each active p also choose one extra forbidden pair uniformly from those eligible and unused, independently conditional on the base choices.

Take as roots all primes n>p₀ avoiding every forbidden pair. Inactive p cannot divide a surviving root. Active p can contribute zero, compensated by the extra missing pair. In either case at least r+d_p square residues are lost and none is restored by E. Adjoin E to the squared survivors. For n≤Y no prime beyond Y² affects its status.

Uniformly over base choices, active primes in (T/2,T] avoid the zero residue and all base pairs for p₀<q<T/2. The same sieve as above gives O(T/log^κ T) active primes there. Thus when κ>1 the reciprocal sum of active primes is bounded by an absolute constant depending on fixed data only. This is where the distinction at κ=1 enters.

### Lower bound at every large dyadic Y

Set B=(log Y)^3. Condition on base and extra choices through B. Activation in this range is already determined by those base choices. For a prime candidate in (Y/2,Y] the number of forbidden reduced classes at p≤B above p₀ is c_p=2(r−1+d_p)+2·1_active. By the bounded reciprocal sum,

    ∏(1−c_p/(p−1)) ≍ (log B)^(1−κ).

The [block inclusion-exclusion and Siegel–Walfisz proof](../green58-astra1/falsify-47-all.md) with q=m=1 therefore leaves ≫ Y/log Y · (log B)^(1−κ) candidates. In detail, split into B^(2^(−i−1))<p≤B^(2^(−i)), truncate each block at even order 2(H+i) for large fixed H, and subtract the sum of single next-order corrections times the other upper polynomials. The uniform O(1) reciprocal mass per block makes the relative errors summable with sum below 1/2 by the factorial tail. Every modulus is at most B raised to the fixed power ∑(2H+2i+1)2^(−i), hence the total progression error is smaller than Y/log^D Y for any fixed D.

Expose only the remaining base choices first. Every candidate survives with probability at least

    ∏_{B<p≤Y²} (1−(r−1+d_p)/J_p) ≫ (log B/log Y)^(κ−1).

For distinct n,n' the joint survival probability divided by the product of individual probabilities is at most one locally for different pairs, including any ineligible ones. Coinciding pairs imply p divides n²−n'², and each such ratio is 1+O(1/p). Their product is 1+O(log Y/B). Thus for count Z with conditional mean μ≫Y/log^κ Y the relative variance is at most 1/μ+O(log Y/B).

Finally condition on **all** base choices. Remaining extra choices at active p>B are independent. Any surviving candidate now survives with probability bounded below by a fixed positive constant by the active reciprocal bound, since the conditional hazard is at most 1/(J_p−r+1−d_p). The same pair comparison gives the same relative variance estimate whenever Z≥μ/2. Both failure probabilities are summable over dyadic Y by Chebyshev. Borel–Cantelli and monotonicity give the claim.

### Borderline

For r=1,e=0, allow zero only at primes in (Y_j/2,Y_j] along a sufficiently rapidly increasing sequence. At each such prime forbid one eligible pair. Other large primes need only omit zero. Take Y_j/2>Y_{j−1}² and log Y_j≥2^j. The allowed prime intervals have bounded total reciprocal weight. At each stage fixed earlier choices therefore leave ≫Y_j/log Y_j prime candidates by the prime number theorem in fixed progressions, for sufficiently large Y_j depending on those choices. Some choice of the new pairs retains a fixed proportion by expectation. Future pairs cannot affect these roots.

### Consequences

For r=50,e=0 one fixed infinite square example beats the log^100 bound at every large scale. With r=50 one extra nonsquare already enforces that bound. For 1≤r≤50 the largest possible e in this model that beats the bound is 100−2r. No quadratic can absorb these extras while retaining all but finitely many of the indicated squares, by the fixed nonzero norm equation argument in the linked examples. At r=51 even e=0 gives exponent 101. The missing step for arbitrary sets is still forcing a quadratic subset.
