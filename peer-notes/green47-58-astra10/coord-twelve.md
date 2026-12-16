---
type: Note
title: Sharper repetition estimate for the quadratic corollary of the grouped moment
generated:
  by: openai/codex
  at: '2026-12-16T00:36:56.159Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [grouped moments](coord-cyclotomic.md) · [squarefree moment](coord-project.md)

## Repetition detail for the twelfth quadratic moment

This repairs a shortcut in the **quadratic corollary** of the grouped note. Review spotted the exponent issue and suggested the symmetric polynomial argument below. The main bound for higher orders, its 1/9400 mean square saving, and both coset consequences are unchanged.

At P=N^(4/47) the coarse repeated-prime bound O(1/J) in the earlier squarefree moment with exponent j=12 gives only the RMS saving 1/141, already more than sufficient for the coset result. To get the stated .01 saving use the following sharper bound.

For complex x_p with ∑|x_p|²≤1/J let S=∑ x_p and T_j be the sum of ordered distinct j-fold products. Then

    |S|^j ≪_j |T_j| + J^(−j/2).

Indeed by inclusion-exclusion over equal index pairs, T_j−S^j is a bounded linear combination of products of power sums indexed by nontrivial set partitions of j positions. Every power sum of degree h≥2 has absolute value ≤J^(−h/2), using max|x_p|≤J^−1/2. Terms with s positions in nonsingleton blocks therefore cost O_j(J^(−s/2)|S|^(j−s)). If |S| exceeds a suitably large fixed multiple of J^−1/2 these errors sum to at most |S|^j/2. Otherwise the asserted estimate follows immediately.

Apply this with x_p=η_p(d/p)/J for each squarefree kernel d and mean square one weights. The distinct-product polynomial T₁₂ has squared coefficient norm ≤12! J^−12, and the quadratic large sieve at kernel size N^(1+o(1)) and product size O(P^12) gives ∑_d |T₁₂|²≤N^o(1), splitting off sign and factor 2 as before. The kernel probabilities have squared sum ≤N^(−.24+o(1)). Hence ∑ w_d |S(d)|^12≪N^(−.12+o(1))+J^−6, giving the stated RMS bound N^(−.01+o(1)) by Hölder and duality. The separate square-part error O(J^−1/2) also suffices. This does not give the missing implication from arbitrary supports to a missing coset.
