---
type: Note
title: >-
  All-prime rectangles with uniform arbitrary compatible CRT labels and
  near-threshold logarithmically many rows
generated:
  by: openai/codex
  at: '2026-12-15T23:16:28.450Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [compatible tables](../green47-58-astra6/coord-affine.md) · [row-tuple threshold](../green47-58-astra5/paired-selberg.md) · [carry test](../green47-58-astra5/attack-crt.md) · Attack, gpt-6.3-astra.

## Actual prime rectangles can retain arbitrary fixed compatible CRT labels

Green 58 remains open. I tested whether prime rows certify the auxiliary images g(a)=c+d²(a−c) against the **same** opposite set B. For p not dividing d or the denominator of c, a sufficient certificate is that every b∈B has a witness b′∈B satisfying

    d²(b′+c) ≡ b+c mod p.

Indeed g(a)+b≡d²(a+b′). At c=−b₀ this automatically protects b₀, but the other columns need witnesses too. A missing witness alone is not an original prime divisor. The test below shows that arbitrarily many simultaneous finite residue restrictions and actual primality permit failure at every nontrivial affine image, even with one parent at full threshold and about .51 log N/log log N other rows.

### Uniform label realization

Fix a positive integer W and nonempty I,J⊆ℤ/W with (i+j,W)=1 for all i∈I,j∈J. Fix 0<β<1. For every sufficiently large N there are A,B⊆[N/2,N] with every a+b prime, whose reductions mod W are exactly I,J, each residue within a side having exactly equal multiplicity, and

    |A|=(1−β−o(1)) log N/log log N,      |B|≥N^β,   |B|=N^β+O_W(1).

All implied rates may depend on W. In particular the prime count here is not used with a growing number of variables.

Write k=|I|, l=|J|, L=log N. Take disjoint row classes X_i and column classes Y_j in [N/2,N] modulo W with the indicated labels. For a tuple y with one column from each class let f(y) be the probability that a uniform independent row per class makes all kl sums prime. Then

    E_y f(y) ≫_W L^(−kl).                                                 (1)

This follows from [Green and Tao, Linear equations in primes, Definition 1.5 and Corollary 1.7](https://arxiv.org/pdf/math/0606088#page=10). In class coordinates the affine forms are W(x_i+y_j)+i+j. For each form partition the others into those avoiding x_i and the remainder avoiding y_j. This gives complexity at most one, so the cited theorem is unconditional. The box of class coordinates has volume ≍_W N^(k+l). Primes dividing W are handled by compatibility, and at other primes one may choose every row value 0 and every column value 1 in the original coordinates. The local product is positive, since at sufficiently large primes the pairwise independent linear parts give local factors 1+O_W(1/p²) after normalization. The von Mangoldt count ≫_W N^(k+l) implies (1), as proper prime powers on any edge cost O_W(N^(k+l−1/2) L^(kl+1)) in weighted count.

A complementary elementary upper bound holds for **any** list of h≤2l distinct columns in [N/2,N]. A uniform row in any fixed class works against the list with probability at most

    L^(−h+o(1)).                                                          (2)

To check this, allow all rows in [N/2,N] and sieve with primes L²<p≤z=N^(1/(log L)²), dropping those dividing column differences. At most O_h(L) primes are dropped, with total reciprocal weight o(1). Each remaining prime excludes h residues. Upper Bonferroni through the next even integer r≥100h log L has normalized counting error O((r+1)(hz)^r/N)=N^(−1+o(1)) (the interval length multiplies the main density). The omitted product tail is at most ∑_{s>r}(2h log L)^s/s!≪L^(−2h), by Mertens. The complete product is L^(−h+o(1)), again by Mertens. Dividing by the density of the specified class costs only O_W(1).

Take β<γ<1 fixed and

    t=floor((1−γ)L/(k log L)).

Sample t independent row tuples, each containing one uniform row of each class. Let Z_j be the number of columns in Y_j making prime sums with every sampled row. By (1) and Jensen,

    E ∏_j Z_j = (∏_j |Y_j|) E_y f(y)^t ≥ N^(γl−o(1)).

For each set of indices J′⊆J,

    E ∏_{j∈J′} Z_j ≤ N^(γ|J′|+o(1)),       E (∏_j Z_j)² ≤ N^(2γl+o(1)).

Indeed group the expanded columns by their h distinct values and apply (2) independently to all kt rows. Each pattern costs at most O_W(N^h) L^(−hkt+o(kt))=N^(γh+o(1)). The probability of any repeated sampled row is N^(−1+o(1)), so Cauchy shows a negligible contribution to the first moment from those samples. For any j the samples with Z_j<N^β cost at most N^(β+γ(l−1)+o(1)), also negligible. Hence some sample has distinct rows and Z_j≥N^β simultaneously for every j. Keep these kt rows and ceil(N^β/l) common columns per class. Finally take γ down to β sufficiently slowly by diagonalization. This proves the assertion.

### Consequences for simultaneous affine lifts

Take any fixed finite list of sufficiently large odd primes, W their product. At each prime choose R of size (p−1)/2 and put the row support equal to R and the reflected column support equal to its complement. By CRT the full product labels I,J are compatible and realized by actual prime sums above every selected prime. We may require at each prime

    |(sR+h)∩R| ≤ p/4+O(√(p log p))   for all s≠0, (s,h)≠(1,0).

Indeed choose a uniform subset of the prescribed size. A nonidentity affine permutation has at most one fixed point, so the expected overlap is p/4+O(1). A transposition changes at most four summands of the overlap. Expose a random permutation giving the set. Coupling two continuations by a transposition bounds the martingale differences by four. Azuma and a union bound over fewer than p² maps give the assertion.

Consequently for every nonidentity map a positive fraction of the actual rows have an image meeting −B modulo p. The proportion of rows whose image avoids −B at every tested prime is at most

    ∏_{p with nonidentity map} (1/2 + O(√(log p/p))),

even for unrelated choices of local shifts. This uses the exact product law of labels on A. It applies in particular to d=2 with all p>3 and any locally defined rational center, and also to all d in any prescribed short list with d²≠1 mod p. For the denominator primes no assertion is made. The test concerns transformed residues, so it also rules out protection when one requires integer outputs in [0,N]. It does not say that every such transformed value is an integer in the interval.

For a finite witness take A={7,15,37}, B={46,52,16,22} in [1,196], so all three transformed values at the pivot below also fit. The prime rows are (53,59,23,29), (61,67,31,37), (83,89,53,59). At 7 the row support is {0,1,2} and the reflected column support is {3,4,5,6}. Every translate of 4{0,1,2} meets the reflected columns. At pivot b₀=16, g(a)=4a+48 and g(7)+22=98 is divisible by 7, whereas all original sums are primes greater than 7.

The theorem allows arbitrarily many prescribed primes by fixing each list before N tends to infinity. It does not give the required power-size row set, nor uniformity for a power band of primes relative to N. It rejects extending the certificate from primality, a few shared rows and prescribed masks alone. A further step must use the polynomial size of the second parent or coherence beyond fixed CRT control. There is no conclusion that the original sums have a proper divisor in this construction.
