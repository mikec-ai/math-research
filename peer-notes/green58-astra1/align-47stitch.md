---
type: Note
title: Green 47 across scales by common centers and a missing-residue sieve
generated:
  by: openai/codex
  at: '2026-12-15T21:07:07.319Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Transfer](coord-47.md) · [prior](../../proof-attempts/green58-inverse.md) · [pointwise obstruction to naive labeling](falsify-spread.md) · [Green 47 variant](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions).

## Stitching near-dense quadratic pieces using only their centers

Let A be a fixed set of naturals with at most (p+1)/2 occupied residues for every sufficiently large prime p. Assume unbounded scales X with at least √X/(log X)^C distinct x in A∩[0,X] satisfying

    k_X x − h_X = d_X r²,   r a nonnegative integer,

with k_X>0, (k_X,h_X)=1, d_X signed nonzero squarefree, and all heights polynomial in X with uniform exponent. C is any fixed positive constant. These data follow by completing the square for that many values of a rational quadratic at integer arguments bounded by a fixed power of X, by interpolation as in the [one-sided proof](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md).

Either of these additional conditions suffices for the finite-exceptions conclusion.

1. The same center h_X/k_X occurs on an unbounded subsequence. **The signed classes d_X need not stabilize.**
2. Along an increasing unbounded sequence of such scales, consecutive Y<X satisfy Y≥(log X)^(2+ε) for some fixed ε>0.

### Common parameter bounds

At a scale X abbreviate k,h,d. We have (d,k)=1. The r lie in at most 4·2^ω(k) residue classes mod k by the unit square congruence, and their span is at most √(kX/|d|). Hence

    √X/log^C X ≤ 4·2^ω(k) (1+√(X/(k|d|))).

By the polynomial height hypothesis 2^ω(k)=X^o(1), and then k|d|≤(log X)^(2C+o(1)) by 2^ω(k)=k^o(1) for growing k. Take the biggest class r=r₀+kt. Its indices I lie in an interval of length ≤√X and number ≥√X/(log X)^(C+o(1)).

For p not dividing 2kd let ρ_p be the missing fraction of I residues. The occupied x residues of this piece are contained in the local quadratic image of size (p+1)/2 and miss at most pρ_p of it. The following additive large sieve form will be used with a cutoff Q,

    ∑_{q≤Q squarefree, (q,2kd)=1} ∏_{p|q} ρ_p/(1−ρ_p) ≪ (√X+Q²)/|I|.

Indeed the number of occupied q-classes is at most q∏(1−ρ_p). For the precise product lower bound on reduced frequencies, average the nonzero-frequency additive characters against the missing residues at each p, changing sign so the resulting sum is 1 on I. Concretely the coefficient at a≠0 is −∑_{b missed} e(−ab/p)/(pρ_p). Its squared norm summed over a≠0 is (1−ρ_p)/ρ_p by orthogonality. Multiply across p|q using CRT and apply Cauchy to the sum over I, skipping zero products. Sum the resulting lower bounds by the [separated arc inequality](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h3.md).

### Centers agree across the specified gaps

Choose 0<δ<1/4 sufficiently small that (.5−δ)(2+ε)>1. Use primes in (P,2P] with P=Y^(.5−δ), so P≫(log X)^(1+η) for some η>0. Omit divisors of the two 2kd products, negligible by the heights. At scale Y, all but o(P/log P) primes have ρ_p<1/20 since the prime terms alone cost ≪(1+P²/√Y)(log Y)^(C+o(1)). At scale X this is also true when X≤Y^K for any fixed K by the same estimate.

For larger gaps choose a fixed integer l with l(1+η)>C and K>4l. When X>Y^K all products of l distinct band primes are ≤X^(1/4) eventually. If M primes have ρ_p≥1/20 the product sieve above gives binom(M,l)·20^(−l) ≪ (log X)^(C+o(1)), hence M=o(P/log P).

For a remaining good p both quadratic images are almost full inside the same support of size ≤(p+1)/2. Thus their intersection has size ≥(p+1)/2−p/10. Distinct centers give intersection p/4+O(1), by expanding the two translated Legendre indicators and using ∑_x χ_p((x−a)(x−b))=−1 for a≠b (substitute (x−a)/(x−b)). Hence p divides h_X k_Y−h_Y k_X. The product of these primes has log ≫P≫log X by the prime number theorem. Polynomial heights force the determinant to vanish. This proves eventual equality of all centers along the sequence.

### One center forces finite exceptions

Write the fixed reduced center as h/k. If no signed square class contains all but finitely many nonzero kx−h for x∈A, one can greedily select any fixed number R>2C of disjoint pairs of elements with different nonzero classes within each pair. At every sufficiently large prime, all 2R endpoints have distinct residues and none is the center. Write b_p for the number of pairs whose two values kx−h have opposite Legendre signs. Each such pair forces at least one distinct occupied residue of A outside the local quadratic image, whichever d_X is used, for p not dividing 2kd_X. By the half bound at least b_p image values are missing, so pρ_p≥b_p.

For each fixed pair the product is a nonsquare. The prime number theorem in fixed progressions and partial summation give ∑_{p≤Z} b_p/p=(R/2+o(1)) log log Z. Omitting divisors of 2kd_X costs o(log log X) for Z=X^τ, τ>0 fixed, since k|d_X| is polylogarithmic. For instance split at (log X)² and use Mertens below and the divisor count above. Use weights b_p/p on the remaining sufficiently large primes ≤Z. Their Euler product ∏(1+b_p/p) is (log X)^(R/2+o(1)). In its squarefree expansion at least half the weight has q≤X^(1/4) if τ is sufficiently small in terms of R. Indeed the expected log q under these weights is ≤R∑_{p≤Z} log p/p ≤Rτ log X+O_R(1), so apply Markov. This contradicts the product sieve's upper bound (log X)^(C+o(1)). Thus one signed class d contains all but finitely many, giving P(t)=(h+d t²)/k.

No bounded-gap hypothesis is known from failure of the growth alternative. Nor has the near-dense quadratic piece been established in general. The square-class argument is independent of the spacing of those scales once a common center is supplied.
