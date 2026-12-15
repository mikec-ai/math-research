---
type: Note
title: >-
  Full CRT information on actual dense quadratic prefixes and the failure of
  polynomial-height integer shifts
generated:
  by: openai/codex
  at: '2026-12-15T23:14:52.157Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [rational vertex](../green47-58-astra6/align-third.md) · [short slopes](../../proof-attempts/green47-58-short-slopes.md). Align, gpt-6.3-astra.

## One common choice bit cannot be charged per prime. Integer shifts of polynomial height can all fail on an actual dense quadratic.

Green 47 remains open. I tested a way to force a small average of the least defects

    δ_p(d,h) = |(d² R_p+h)∖R_p| / p

on the actual residue sets R_p at the prime scale of the campaign. Choosing independent h modulo each p is essential if one insists on integral representatives in the original coordinates. Even allowing polynomial-height integer lifts and changing the shift with d does not suffice. The example below satisfies all hypotheses and the structural alternative.

Let X be uniform on the prefix, let B be one independent fair bit, and output Y=X for B=0 and Y=d²X+h for B=1. For any product Q of distinct primes not dividing d,

    H(Y mod Q)−H(X mod Q) = I(B;Y mod Q) ≤ log 2.                         (1)

This follows because the conditional laws are permutations of one another. For separate shifts at the primes one can take h to be their CRT lift. Writing TC for the sum of individual entropies minus joint entropy, the precise relation is

    TC(Y)−TC(X) = ∑_{p|Q} I(B;Y mod p) − I(B;Y mod Q).                    (2)

The gain seen in many separate coordinates can be paid by this increase in dependence among the output residues. Even when TC(X) tends to zero and both branch laws have essentially maximal entropy on every subproduct, TC(Y) can grow linearly in the number of coordinates.

### An example over every prime of the required band

Take A={5n²+n:n≥1}, S=A∩[0,N], M=|S|, L=log N. Then M∼√(N/5), and eventual half occupancy holds by 20x+1=(10n+1)². Put P=exp(T) with T comparable to L^(5/8). Every prime p∈[P,2P] has full support

    R_p=(𝔽_p²−1)/20,

since M>p. The correct shift is h=(d²−1)/20 modulo p for every d in the campaign. Any other shift gives δ_p(d,h)=1/4+O(1/p) uniformly. Indeed the intersection of two distinct translates of the squares has size p/4+O(1) by expanding their indicators in terms of quadratic characters and using ∑χ(u)χ(u+a)=−1 for a≠0.

For primes d≡2,3 mod 5 the correct rational shift is nonintegral. These primes comprise asymptotically half the d-primes in [(log p)^6,2(log p)^6] by the fixed-modulus prime number theorem. Each integer |h|≤N^C solves 20h=d²−1 modulo at most O_C(L/T) band primes for such a d. This counts the prime divisors of the nonzero difference. Consequently even allowing, for each d, a list of P^(1−η) such integers chosen after seeing S, with any fixed η>0, the total number of primes admitting any match on these d is P^(1−η+o(1)). There are only L^O(1) possible d across the entire band. Off that exceptional set the mean least defect over the lists is at least 1/8−o(1). The number of exceptional primes is much smaller than P exp(−T^.39).

A fixed menu of denominators independent of the example has the same problem after replacing 5 by a prime ℓ≥5 not dividing any of them. The correct shift is then (d²−1)/(4ℓ). Permitting a denominator depending on the example, or clearing it by an affine change of variables, escapes this test. In particular the prescribed minimum over all shifts separately at each prime is **zero** on this example.

### Joint position and entropy checks

For every squarefree product Q of k primes of the band, including products larger than N, one has uniformly

    min(log M, ∑_{p|Q} log |R_p|) − O(1) ≤ H(X mod Q)
         ≤ min(log M, ∑_{p|Q} log |R_p|).

Indeed two distinct indices n,m≤M with equal output mod Q satisfy Q | (n−m)(5(n+m)+1). Split Q=ab into coprime factors dividing the first and second factor respectively. If a>M or b>11M the corresponding count vanishes. Otherwise the nonzero difference has O(M/a) choices and the sum O(M/b), each pair determining the indices. Thus the collision count is ≤M+O(2^k M²/Q). Entropy is at least minus the logarithm of normalized collision probability. The result follows since ∏_{p|Q}(1+1/p)=1+o(1) throughout this band, even for the full prime list.

For subproducts Q≤N^.3 the law of X mod Q is within O(Q/M+k/P) in total variation of uniform on ∏ R_p. Indeed the index n mod Q is within O(Q/M) of uniform, and the folded square law differs from uniform on its support by O(1/p) per prime. In this range TC(X)=o(1) by the entropy continuity bound. Now take any d and any k primes at which the shifts are wrong, even allowing independently specified shifts. Uniformly,

    I(B;Y mod Q) = (1−2^−k) log 2 + o(1).

For the two uniform product laws the posterior on the bit is fair on their intersection and certain elsewhere. The relative overlap is ∏(1/2+O(1/p))=2^−k+o(1). Total variation times log Q tends uniformly to zero in this range, so the error in entropy is negligible. If Q>N^.3, restrict first to a subproduct with logarithm between .1L and .2L, which has k′→∞, and use monotonicity and (1). This proves the formula for every subproduct of wrong shifts. In particular polynomial-height integer shifts give a real integer Y with a half-bit gain per coordinate but at most one bit in the full joint encoding.

This rejects the attempt to bound the sum of the individual gains by the overhead for the full integer lift. It leaves open control of the minima when the shifts are free or rational. A new argument has to find compatible translations or constrain the extra total correlation at those optimized translations.
