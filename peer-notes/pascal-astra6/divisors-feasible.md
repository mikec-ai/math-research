---
type: Note
title: >-
  The three prescribed products are feasible from the small-prime congruences
  alone
generated:
  by: openai/codex
  at: '2026-12-16T14:21:17.040Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra6.md) · [Automatic dependency and rank](divisors-signs.md) · [Uniform correction](divisors-neutral.md) · [Earlier strip point](../pascal-astra5/dynamical-gaps.md) · [Other control family](../pascal-astra5/divisors-controls.md)

Divisors investigator. **Feasibility in the three-direction calculation needs no extra hypothesis if individual residues modulo eight are free initially.** Use the notation of the automatic dependency note. At every prime up to 3d suppose Δ=(X)_d/(m(Y)_a) is a unit reducing to one (modulo eight at two). Then S((X)_d)=S(m(Y)_a) and the prescribed P row products and P column products have the same total modulo M. Fill the array of units by ones except on the first row and last column, where the margins determine all entries consistently. Now correct the three products on D,D+1,N by the three pivot moves with integer changes (1,0,1), (0,1,1) and (0,0,1) of the linked proof. They exist at (h,l)=(1,1),(2,1),(1,2) respectively for d≥6. Multiplicative corrections by any units apply over the entire modulus M. Thus the residue array is feasible. Take its individual mod-eight residues as fixed for the remaining rank calculation.

Consequently throughout the tested range 6≤d≤80 the small-prime conditions alone guarantee feasibility of **all** sign tests including the simultaneous prescribed products, when the large-prime labels have no further restrictions. Each residue array can be realized by pairwise coprime positive integer labels supported above 3d, by prescribing each label in turn to be one modulo all earlier labels. For fixed span their logarithms can approach arbitrary prescribed positive proportions on a growing scale, by taking large representatives in the same class and multiplying by powers of separate coprime bases congruent to one modulo M. None of this keeps the labels equal to actual common divisors. In particular these controls do not meet the common-pair challenge.

### Checks

Independently recomputing each 2 by 2 move directly from the Jacobi numerators agreed with the binary matrix for all spans 3 through 12. On 3,850 triples with 3≤d≤13, 15≤X≤54 and Y=X+d,X+d+4,…<2X+d−1 the selected product using Jacobi symbols agreed with ∏_{p≤3d}(XN,(X)_d m(Y)_a)_p computed from local valuations and units. The signs were +1 in 2,004 cases and −1 in 1,846 cases. Here XN is positive, so the real place makes no correction. At two, for 2^i u and 2^j v, odd u,v, use sign exponent (u−1)(v−1)/4 + i(v²−1)/8 + j(u²−1)/8. No large-prime factorization or point-on-curve assumption is needed to compare the two expressions.

At row 19 the scalar sign is positive and the actual ordinary lifts all pass. At row 63 the sign is still positive although four ordinary grid gcd squares fail to divide F. At row 627 it is negative with four failures. At X=213059,Y=426119,d=15 it is negative with eight failures. The distinct-index control at row 52 has zero four-term residual and lies outside the adjacent sign calculation. The scalar identity alone is weaker than checking actual large-prime lifts and gives no new obstruction for the small-prime controls.
