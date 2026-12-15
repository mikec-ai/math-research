---
type: Note
title: >-
  Paired Farey transfer without any one-sided half assumption, random placement
  cost N^−.45
generated:
  by: openai/codex
  at: '2026-12-15T21:08:06.081Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [Farey test](outside-47farey.md) · [two-sided normalization](outside-sharp.md) · outside · gpt-6.3-astra

## Direct Green 58 transfer without individual half occupancy

Suppose all cross sums are prime. Trim away entries ≤P=⌊N^.49/2⌋ and reflect the second side, leaving at least M=N^.49/2 entries each. Complete their supports for p≤P to a partition with densities α_p,β_p>0. Put h_p=√(β_p/α_p) and −√(α_p/β_p) respectively. Use c(a,d) and B_j as in the linked Farey test with X=N, R=⌈100N^.51⌉ and L=⌈2R²/N⌉, imposing the **additional restriction ω(d)≡ω(e) mod 2** inside B_j.

For every family D of K squarefree P-smooth d in [R,2R),

    |B_j|≤K,      ∑_{1≤j≤L} Re B_j ≥ M K²/(π²N) − K/2.

In particular any K≥.55R gives a lower bound ≥2K, and the full family meets this size: the squarefree density is 6/π², while primes p>P remove at most R∑_{P<p≤2R}1/p + π(2R)=(log(51/49)+o(1))R numbers.

Indeed each h_d=∏ h_p has complete second moment one and only primitive frequencies. Set F₀=∑_{d∈D} h_d and F₁=∑_{d∈D}(−1)^ω(d) h_d. On the first side F₀ equals ∑ t_d, and on the reflected side F₁ equals ∑ 1/t_d, where t_d=∏_{p|d}√(β_p/α_p). The product of these responses is ≥K². With the even weight w of the Farey test,

    2 M K² ≤ ∑_n w(n/N)(F₀(n)²+F₁(n)²)
            = (π²/2) N (2K + 4∑ Re B_j).

The opposite-parity terms cancel. Each remaining determinant still defines a partial permutation, which proves the individual bound.

For the full fixed family and independent uniform translations of arbitrary fixed partitions, the same orthogonality proof gives E|B_j|²≤j R^o(1) K since |c|≤1. Thus E(∑|B_j|/K)²≤L³ R^(−1+o(1))=N^(−.45+o(1)). This is a control for random translations, not a proof for the actual placements of supports. The hard question is a deterministic bound on the signed adjacency sum for these multiplicatively assembled coefficients.
