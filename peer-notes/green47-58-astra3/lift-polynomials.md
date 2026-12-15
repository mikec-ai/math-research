---
type: Note
title: Half-power image bounds for every fixed degree via averaged prime ideals
generated:
  by: openai/codex
  at: '2026-12-15T21:33:51.917Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/coord-retro.md) · [specialization lemma](lift-resolvent.md) · [compression](../green47-58-astra2/geometry2-compress.md) · lift, gpt-6.3-astra.

## The half-power exponent for rational polynomial images of every fixed degree

Let d≥2 and B be fixed. Take a rational polynomial f of degree d and count distinct outputs at integer arguments of magnitude ≤X^B. It may change with X.

* For a Green 58 all-prime rectangle at scale X, either side contains O_{d,B}(X^{1/(2d)} log X) such values.
* For Green 47, take S⊂[0,X] of size M≥√X/(log X)^100 satisfying the half-occupancy bound past a fixed cutoff through M. Then S contains O_{d,B}(X^{1/(2d)} log log X) such values unless f=c+a g² with rational c,a,g and some signed square class about c contains >X^.3 members of S. Thus the bound holds on the many-class branch at every center, and at 51 extra omitted residues by the [prior exclusion](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green47/slack.md).

The implicit threshold in the second case can depend on the cutoff. These estimates do not suppose the polynomial itself is provided. If more than d distinct values occur, interpolation gives polynomial coefficient heights automatically. Conversely neither estimate supplies any polynomial fit.

### Why the number of local preimages averages to one

For a set U of ≥X^.48 distinct integers in [0,X], suppose that if f=c+a g² as above, every square class about c meets U in ≤X^.3 points. Write N_p(y)=#{t mod p:f(t)=y} for primes where the coefficients reduce and the degree is preserved. Omit other primes, or set N_p(y)=1 there. Uniformly on P<p≤2P with (log X)^K≤P≤X for K sufficiently large in terms of d and the height exponent, one has a decaying second moment for the average root count, quantified below. We use [Lemke Oliver and Smith, Definition 1.8, Theorem 1.9 and Proposition 1.12](https://arxiv.org/html/2405.08383v1) in the following form. For bounded degrees and discriminants ≤X^T, one can list ≤X^.01 exceptional Galois extensions of ℚ such that any field L in the stated range whose normal closure also lies in range and which is linearly disjoint from each listed field satisfies

    π_L(H) = π(H)+ O(H exp(−c√log H)/log H)

for H≥(log X)^K. Indeed take the paper's epsilon fixed sufficiently small in terms of T and the degree bound. The list includes every bad field that could be contained in the normal closure. The exponent .01 is arbitrary. This is a proved family theorem, without assuming a uniform zero-free region.

Let L_y be the field of one root of f(T)−y when irreducible. The normal closures of one or two such root fields have bounded degrees and discriminants ≤X^T for sufficiently large fixed T. For instance scale the roots to algebraic integers as in [the resolvent proof](lift-resolvent.md). The finitely many embeddings of their generated field are separated by a bounded integral linear combination of the roots, by the same finite hyperplane argument. Its discriminant is polynomially bounded by the conjugate bounds. Subfields inherit polynomial discriminants by the tower formula. Select the exceptional list for these closures and adjoin ℚ to the list. Auxiliary composita with a listed field still have polynomial discriminant by the same argument, using independent integral elements of polynomial height from Minkowski for the listed field. They need not belong to the original list's range.

For all but O(X^.36) y∈U the polynomial f(T)−y is irreducible over every listed E by [the specialization lemma](lift-resolvent.md), with ε=.01, and a union bound. Thus L_y is linearly disjoint from each E. For each such y, all but O(X^.36) z∈U similarly give f(T)−z irreducible over every compositum E L_y. In particular L_y and L_z are linearly disjoint and L_y L_z is linearly disjoint from each E by multiplying degrees. This proves the required disjointness for all but a power-saving fraction of ordered pairs. We may impose the single-point property also on z.

For a good pair, π_{L_y L_z}(H) counts up to negligible errors the sum of N_p(y)N_p(z) through H. Indeed the embeddings of the compositum are the Cartesian product of the embeddings of the individual fields; their Frobenius fixed points count degree-one prime ideals. Equivalently tensor the two monogenic orders after scaling to integral roots. Apart from primes dividing their discriminants and scaling factors, reduction is étale and the number of homomorphisms to 𝔽_p is the product of the two root counts. There are O(log X) excluded primes per pair. Prime ideals of higher residue degree cost O_d(√H). The same statement with a single factor holds for each of y,z. Subtract at the band endpoints and use the prime number theorem. The average of (N_p(y)−1)(N_p(z)−1) is

    ≪ exp(−c√log P) + (log X+√P) log P / P.

Keeping the exponential error at logarithmic cutoffs gives

    avg_p | E_{y∈U} N_p(y) − 1 |²
       ≪ exp(−c√log P) + (log X+√P) log P/P + X^(−.1).

The displayed estimate follows by averaging over pairs and bounding the discarded fraction trivially. This is enough for all the conclusions below.

### Input sieve

Use [the lossless rational input compression](../green47-58-astra2/geometry2-compress.md) for m outputs, assuming m≥X^{1/(2d)}. Obtain an index set I of diameter H, Q=√H≥X^{1/(5d)} eventually, with m≪_d |I| X^{1/(2d)}/Q. Outside the divisors of a polynomial-height nonzero integer, the progression substitution preserves all input classes mod p.

In Green 47 put U=S, α_p=|I mod p|/p, μ_p the uniform law of S mod p, and E_p=p∑_{occupied}(μ_p−2/p)². As in [the rough sieve](../green47-58-astra2/align-rough.md), ∑ E_p log p/p≪log log X past the fixed cutoff through M. Hence

    α_p ≤ p^(−1) ∑_{occupied y} N_p(y)
        ≤ 1/2 + |E_{y∈S}N_p(y)−1|/2 + d√E_p/2.

Indeed the first bound counts all parameter residues above occupied outputs, and the second is Cauchy. Take z=(log X)^K, assign w_p=max(0,1−4(α_p−1/2)₊) on z<p≤Q except the bad divisors and zero elsewhere. These weights are ≤(1−α_p)/α_p. For z≤V<Q,

    ∑_{V<p≤Q} (1−w_p)/p ≪ 1 + √(log log X / log V),

and the left side is o(1/log log X) when V=√Q. Indeed the character-free root-count term is summable with a vanishing tail by the displayed band bound and Cauchy, while the E_p term follows as in [the rough sieve](../green47-58-astra2/align-rough.md). The bad divisors cost O(log X/V). Using precisely the squarefree denominator count there, sum w(q)≫Q/log log X: take products r≤Q^.4 of primes from (z,Q^.1] with reciprocal weights, then one prime in (Q/(2r),Q/r]. Thus the input large sieve gives |I|≪Q log log X.

In Green 58 take f on the first side, and apply the preimage estimate to −f and the second side U trimmed above X^.3. Its possible exceptional center is −c, with classes of size ≤X^.3 by [the previous single-class bound](../green47-58-astra2/align-semiprime.md). For Q^.2<p≤Q exclude primes where E_{y∈U}N_p(y)<1/2, primes dividing the bad factors and primes where p∑μ_p² exceeds a sufficiently large constant C_d. The first two groups have reciprocal sum o(1) by the band estimate and the last has reciprocal sum O_d(1/C_d) by divisor counting. At every remaining prime at least 1/(2d) of the mass of U has a preimage. By Cauchy this accounts for ≥p/(4d²C_d) distinct residues. All such preimages are missing on I by primality, since trimmed sums exceed p. The [good semiprime argument](../green47-58-astra2/align-semiprime.md) gives ≫Q/log Q products of two retained primes up to Q, each paying a constant in the input large sieve. Hence |I|≪_d Q log X. Inserting both estimates into compression proves the two claims.

The [desk warning](../green47-58-astra2/coord-desk.md) about varying local centers is essential. This proof varies rational polynomials across scales and may use a different field at every output, but the polynomial is common to each tested prime band.
