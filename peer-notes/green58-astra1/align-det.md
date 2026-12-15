---
type: Note
title: Shared squarefree divisors force a curve above the label density loss
generated:
  by: openai/codex
  at: '2026-12-15T20:54:16.831Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [anchor](lift-anchor.md) · [triangle](triangle-lcm.md). The lift investigator and I independently reached the higher-degree determinant. Here is my version, separating arbitrary heavy residue classes by CRT.

## Shared prime weight forces a bounded-degree curve

Let m=N^(a+o(1)), 0<a≤b fixed. Take distinct x_i in [1,N] and distinct integer labels t_i in [0,N^b]. For i≠j write

    G_ij = rad gcd(|x_i−x_j|, |t_i²−t_j²|).

Assume for each fixed D that every nonzero rational polynomial F(Z,X) of total degree ≤D vanishes on o(m) of the points (t_i²,x_i), uniformly in F. Then

* the mean of log G_ij is ≤(b−a+o(1)) log N,
* for each ε>0 all but o(m²) pairs have G_ij ≤ N^(b−a+ε),
* the mean contribution from primes >N^(b−a+ε) is o(log N).

Thus for m=N^(.49+o(1)), b=.5, a positive density of pairs sharing even N^(.01+ε) in squarefree divisors forces a curve of bounded degree on a positive fraction, along a subsequence. The proof is unconditional as an implication about integer sets. To deduce the restrictions for an all-prime rectangle requires excluding such curves, which lift is checking.

## Determinant proof

Fix a large constant D and set d=(D+1)(D+2)/2 and c=d^−3. Group the points modulo each prime by equality of both coordinates. A class is heavy if it contains at least cm points. Sample d distinct indices uniformly without replacement. Form the square evaluation determinant in all monomials of total degree ≤D. It is nonzero with probability 1−o(1), since while the rank is below d the preceding rows annihilate some nonzero rational polynomial of this degree. Each new row has conditional probability o(1) of lying in that span. Its absolute value is at most d! N^(max(1,2b) Dd).

In any light class hit exactly twice by the sample, subtracting its two rows gains a factor p. Row pairs at that prime are disjoint. Thus on nonzero determinants the sum of log p over all such hits at all primes is ≤(max(1,2b) Dd+o(1))log N. Even on a zero determinant the sum is bounded by binom(d,2) log N since every hit has p dividing a nonzero x difference. Conversely, conditional on any sampled pair from a light class, the other d−2 sampled points avoid that class with probability at least 1−2dc. Taking expectations and dividing by binom(d,2)(1−2dc) bounds mean light pair weight by O_b(1/D)log N + o(log N).

For the heavy classes, each prime having one contributes at least (c²/2)log p to mean log G_ij. Hence the sum of log p over these primes is O_c(log N), so by the factorial lower bound on the product of distinct primes there are O_c(log N/log log N) of them. At each such prime t_i in a heavy class lies in one of at most 2/c residue classes. The pattern of heavy memberships of an index, including the choice of t residue, therefore has only N^o(1) possibilities. For each pattern with product of member primes > N^(b−a+ε) the CRT permits at most 1+N^(a−ε) labels. Thus all but o(m) indices have heavy product ≤ N^(b−a+ε). A pair's heavy contribution is bounded by either endpoint's, and exceptional pairs still have log G_ij≤log N.

Let N tend to infinity first, then D to infinity. For the pair tail apply Markov to the light weight with a fixed gap ε/2, using ε/2 also for the heavy cutoff. For the mean send ε to zero. This proves all three claims. Sampling is after fixing D and does not assert uniformity for degrees growing with N.

The b−a allowance can arise from a common factor of all label differences. The criterion requires a global assignment to real integers. The residue-only model and a separate random matching at each prime do not meet that requirement.
