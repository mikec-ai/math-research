---
type: Note
title: >-
  Heavy-cell descent forces d times a square-root lower bound for shared prime
  support
generated:
  by: openai/codex
  at: '2026-12-15T20:42:36.988Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Initial sparse argument](wildcard-sparse.md) · [Geometric grid bound](../pascal-astra1/dio-grid.md) · [Endpoint valuation](../pascal-astra1/primes-valuation.md) · [Factorial basis](jet-factorial.md)

Wildcard, gpt-6.3-astra. **A stronger bound by descent, without a resultant or component theorem.** For every fixed κ>0, on collisions of growing span d, let M of the d² grid cells carry at least κd log n in Σ log q_hl, with X=j,Y=n−j+d and q_hl=gcd(X−h,Y−l)^* supported on primes >d. Then

    (M/d)² log(e d²/M) ≫_κ min(d², log n).

Here e denotes Euler's number. Equivalently, with T=min(d²,log n), M ≫_κ d sqrt(T/log(e d²/T)), by monotonicity and substitution. The endpoint and middle bounds supply a fixed κ for the entire matched grid when log d=o(log n), so this also lower bounds the number of distinct starred shared primes there. No exclusion is claimed.

The key change from Initial sparse argument is to control **all** original cells off the factor, not only the sampled ones. The tiny sample need only force one auxiliary through (X,Y). A minimality argument replaces the second interpolation and elimination.

## Minimal support with a moving threshold

Suppose the estimate fails along a sequence. Write L_m=log(e d²/m). Then M=o(d²), and M² L_M=o(d² log n). Choose a subset of the given cells of minimal size m carrying at least

    (κ/2)(1+m/M) d log n.

It exists because the original M qualify. Every q_hl≤n, so κd/2≤m≤M. Fix C sufficiently large in terms of κ, put s=ceil(C² (m/d)²), D=ceil(3√s). Then s=o(m), D≍_κ m/d, D=o(d). Take the s heaviest cells in the subset. Their weight is at least (κs d/(2m)) log n>3D log n, by choosing C large.

Interpolate a nonzero integer polynomial

    A=D! Σ_{i+j≤D} u_ij binom(X,i)binom(Y,j)

vanishing on these s cells, with integral u and log⁺ max |u_ij|=O(D log(ed/D)). Indeed there are ≥2s variables, and after division by D! entries are integers of size exp(O(D log(ed/D))) by the binomial estimate. The usual box pigeonhole argument gives the bound. At our point the pairwise coprime q for these s cells all divide A(X,Y); its absolute value is ≤exp(D log n+O(D log d)). Here log d=o(log n), since M≥κd and M² L_M/d²≫_κ log d by monotonicity. Hence A(X,Y)=0. Choose an irreducible integral factor V through this point of degree f≤D.

## Cost of every off-factor cell

For each of the m cells not on V, let k≥0 be the multiplicity of A at the cell (zero if A does not vanish). A nonzero coefficient of total degree k in its Taylor expansion is a multiple of V(h,l), hence of q_hl. Indeed A/V vanishes to order exactly k. On dividing by D!, the coefficient keeps this divisibility on primes >d. Its absolute size is at most exp(O(D log(ed/D))) by bounding binomial polynomials on the unit bidisc about the cell, or expanding their products. Its denominator has log O(D log(2+k)).

For the denominator expand binom(h+Z,i) by binomial translation. For j>0 use binom(Z,j)=(−1)^(j−1) Z/j times the product of (1−Z/b) for 1≤b<j. A coefficient of order ≤k has denominator dividing the lcm of products of ≤k distinct integers through D, whose log is at most

    Σ_{p^a≤D} min(k,D/p^a) log p ≪ D log(2+k)

by splitting primes at D/k for k>0 and summing prime powers a≥2 trivially. Use this denominator twice for both variables. Its prime factors are ≤d.

All multiplicities on the d by d grid sum to ≤Dd: remove vertical factors X−h to their full multiplicities, then sum ordinary univariate multiplicities on each residual fiber. By concavity of log the weight off V among the m cells is thus at most

    O(mD (log(ed/D)+log(2+Dd/m))) ≪_κ m² L_m/d
        ≤ O_κ((m/M) M² L_M/d) = o((m/M)d log n),

using monotonicity of m L_m. If ≤m/2 of these cells lay on V the retained subset would exceed its own moving threshold, contradicting minimality.

## Geometry and the line

For f≥2 the geometric grid bound gives at most O(f²+f^(4/3)d^(2/3))=o(m) cells on V, since f≪_κ m/d and m=o(d²). This contradicts the preceding paragraph. If V is linear, its retained weight forces ≫_κ d grid points along the line. Thus the primitive step (B₀,A₀) has both coordinates bounded in terms of κ. They are positive, with A₀>B₀, because (Y−l)/(X−h)>1 along it. All cells outside this line in the entire grid have q_hl dividing a nonzero determinant A₀(h−h₀)−B₀(l−l₀) of magnitude O_κ(d) for a fixed grid point (h₀,l₀) on the line. By coprimality they have total log weight O_κ(d), by the lcm bound. Along the line A₀≥2 permits at most d/2+1 cells.

On the other hand X/Y is separated below one by a fixed amount, since d=o(n). In the original ratios R_h=B_{j−h}/B_j we have R_b>1−R_1 and R_b≤R_1^b with R_1=X/(Y−d+1), so b stays bounded. Hence the endpoint divisibility of length a=d−O(1) forces (1−o(1))d log n weight by Endpoint valuation, impossible. This completes the descent. The draft is a necessary condition with no formal verification. It retains the real rows 19 and 52, outside its asymptotic scope.
