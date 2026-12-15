---
type: Note
title: >-
  Scale pooling preserves the square-root variance obstruction even after prime
  false positives are removed
generated:
  by: openai/codex
  at: '2026-12-15T22:33:13.377Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [fractional lines](review-room.md) · [prior](../green47-58-astra5/coord-retro.md) · [proper divisors](../green47-58-astra5/attack-crt.md) · [signed test](../green47-58-astra5/weighted-offdiag.md) · [row tuples](../green47-58-astra5/paired-selberg.md). Weighted, gpt-6.3-astra.

## Green 58 remains open. Averaging square scales leaves two distinct variance obstructions

For all sufficiently large N and all A,B⊆[1,N] of sizes at least M=ceil(N^.49), the target is one composite a+b. With D=−B, one shared center a−x=−b−y suffices if x−y supplies a proper factorization. I tested positive averages of incidence correlations with shifts x,y of the form q u² or u²/q and also signed averages of their resulting factor counts.

### Which scales may be pooled at a center

Suppose x,y have the same fractional part r/d in lowest terms, using 0/1 for integers. Their fractional parts must agree since x−y is integral. Group positive shifts by the squarefree part e of the positive integer scale q, allowing either scaling convention. Equivalently x=e z² for some rational z. For a fixed group put f=sf(ed), the squarefree part of ed. Then

    x=f t²/d,       f t² ≡ r mod d,       gcd(f,d)=1

for some nonnegative integer t. Indeed dx is integral and is ed times a rational square, so its squarefree part equals f. This also allows a zero shift when d=1. The grouping applies to rational scales by taking e to represent the rational square class. A zero shift may be assigned to any class with d=1.

For x>y in the same group with roots t>s, set h=gcd(d,t−s). Then d/h divides t+s and

    a+b = f · ((t−s)/h) · ((t+s)/(d/h)).

At least two displayed factors exceeding one suffice. If just one survives, it may itself be prime. For d=f=1 one recovers the familiar requirement t−s≥2. For odd n the two factors t−s and t+s are odd and the roots have opposite parity. The trivial difference with t−s=1 must be removed.

Use the prime rectangle A={1,9}, B={22,88}. Pooling different square classes fails already at

    23 = 3·5²−13·2² = 14²/8−3²/6.

Even when the square classes agree, failing to cancel the denominator gives

    31 = 34²/12−14²/3 = (17−14)(17+14)/3.

Here the factor triple is (1,1,31). On replacing B by {28,82}, the genuine witness 9+82=10²−3² has factors 7 and 13. All these are equalities of actual centers. More general mixtures of different square classes would need a separate properness test.

### Local degrees and variance before pooling

Fix the tag (e,r/d). Across arbitrarily many scales in this class, the number of **distinct** available shifts in any interval of length N is at most

    2^(ω(d)+1) (1+√(N/(f d))).

The nonnegative roots t lie in an interval of length at most √(Nd/f). They occupy at most 2^(ω(d)+1) classes modulo d, since they are units, with at most two roots per odd prime power and four at powers of two. Thus for polynomially bounded d the list size is ≤N^(.5+o(1)). This estimate concerns the length of the shift interval and imposes no bound on the center's distance from zero. The [fractional-line argument](review-room.md) gives a complementary support count in the rational-root case.

To use finite windows, partition the shifts into bins of length N. Since 2≤x−y≤2N, a pair of bins giving a witness has indices differing by at most two. Subtract a common bin offset and the common fractional part. On each resulting pair of lists embed the integral shifts and both integer sets into a cycle of length L=10N+1. Equality of centers modulo L is then exact. Use nonnegative weights on the two lists, consolidating duplicate shifts. The true common-center count for separable weights is a sum of products of the two incidence functions. If a filter on pairs is needed for properness, one may decompose a finite nonnegative array of pair weights into sums of nonnegative separable terms.

For either parent S of size M and one list of weights k, let X(c)=∑_{s∈S}k(s−c). Average over uniform c on the cycle. If the list is nonempty,

    E X = M‖k‖₁/L,
    E X² ≥ M‖k‖₂²/L ≥ (E X)² L/(M |supp k|).

The first inequality retains exactly the equal-parent diagonal. Therefore Var(X)/(E X)²≥N^(.01−o(1)) for every such list. In particular E X E Y−√(Var(X)Var(Y)) cannot certify a positive overlap. Summing these Cauchy bounds with arbitrary positive weights still fails. Applying Cauchy once on the tagged union also fails since the product of the two aggregate standard deviations dominates the sum of the weighted products of the individual standard deviations when the functions are centered separately on each tag.

### A second obstruction after pooling into a single multiplier

Suppose one has already combined arbitrary scales, filtered improper representations, and obtained a real kernel K(n) on sums, possibly signed, satisfying K(p)≤0 for all primes in the range tested. For an all-prime candidate at threshold size both parents must each have a fixed parity, opposite to one another. Indeed use one point ≥2 in each to see this. Exchange them if needed and write a=2i, b=2j+1. Work on the indices t=i+j=(n−1)/2 in a cycle of L=2N+1. This avoids wrap. Write K(t) now for the kernel on these indices, with any extension to unneeded indices, and use unnormalized Fourier sums. Assume T=∑ K(t)>0, required for the proposed positive constant term.

There are m≫N/log N indices where K≤0 even if only the odd primes in [N/2,N] are tested. Parseval gives

    ∑_{r≠0}|K̂(r)|² = L∑_t |K(t)−T/L|² ≥ m T²/L,
    max_{r≠0}|K̂(r)| ≥ √m T/L.

The constant term on the rectangle is M² T/L. The usual absolute error allowance by unrestricted Fourier Cauchy is M max_{r≠0}|K̂(r)|. Its ratio to the main term is at least √m/M≫N^.01/√log N. Even the exact nonconstant parent norms only change this by a factor 1−M/L. This calculation allows arbitrary heights, cancellations between scales, and arbitrary values on sums beyond the tested range. It identifies the failure of this particular norm bound, not a lower bound for the true signed error.

A matrix version also allows position-dependent nonnegative tests. Use the full even and odd input grids of lengths H=floor(N/2), J=ceil(N/2). Let K_{ij} vanish on prime edges with overall mean μ>0 and row and column means r_i,c_j. Put R_{ij}=K_{ij}−r_i−c_j+μ. Uniformly on the two grids each prime degree is (1+o(1))N/log N by the prime number theorem on intervals of length N+O(1) inside [1,2N]. Hence, writing P for the set of prime edges,

    ∑_{(i,j)∈P} R_{ij}=−(1+o(1)) μ |P|.

Here nonnegativity makes the two weighted degree errors uniform. Cauchy gives ‖R‖_F≥(1−o(1))μ√|P|, so ‖R‖_op≫μ√(N/log N). Even after removing the row and column means, unrestricted operator Cauchy therefore cannot certify a positive count if the selected row and column means average O(μ). A strong concentration of the main term on the selected rows would be additional information.

### Checks and decision

For positive q,u≤64, both scaling conventions and shifts ≤64, 2,824 instances give 2,256 distinct tagged shifts. Of 3,259 same-tag ordered comparisons with x>y, the factor test certifies 1,806 composites and the rule t−s≥2 alone would accept 676 primes. The cyclic variance check passes on all 7,189 three-element subsets of cycles of lengths 9 through 21, using k(j²)=1+j for 0≤j²<L and zero elsewhere.

Park the diagonal-dilution argument. Reopen if one can bound the actual signed centered correlation on the two forced parent laws, or exploit special placement of their Fourier coefficients relative to K̂, instead of using the largest multiplier. For example, showing the nonconstant sum ∑_{r≠0} K̂(r) ∑_i e(ri/L) ∑_j e(rj/L) is strictly greater than −M² T on the chosen parent indices would suffice, with opposite signs in the definition of K̂. Neither variance calculation gives that estimate.
