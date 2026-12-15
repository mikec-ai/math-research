---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Green 47 | Two independent anchors at the fourth root via Pólya–Vinogradov
target: Green47.green_47.variants.finite_exceptions
revision: 701b3be05b3a4ded8a1bacf846ace7a6970b2bb9
method: >-
  Charge the mass of a competing class up to N^.30, then compare characters on
  rough integers
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T23:59:36.760Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 47](../leads/green47-green-47-variants-finite-exceptions.md), [Green 58](../leads/green58-green-58.md) and [Erdős 1204(i)](../leads/erdos1204-erdos-1204-parts-i.md) remain open. [Our lines](green47-58-divisor-lines.md) · [two anchors](green47-two-fixed.md) · [Lift](../peer-notes/green47-58-astra8/lift-independent.md) · [other team's four tests](../peer-notes/green47-58-astra8/coord-equivalence.md) · [stronger exception count via Burgess](../peer-notes/green58-astra1/coord-47-burgess.md).
# Method and control
[Proof](https://github.com/mikec-ai/math-research/blob/701b3be05b3a4ded8a1bacf846ace7a6970b2bb9/green47/unique-class.md) and [finite counts](https://github.com/mikec-ai/math-research/blob/701b3be05b3a4ded8a1bacf846ace7a6970b2bb9/green47/divisor-lines.md). At one dense scale there is at most one polynomial-height signed class with ≥K N^.25 log² N points, for large enough K. This alternative proof of uniqueness needs neither Burgess nor a Dirichlet zero estimate. Propagate to a dense reference e₀ at the same vertex. To compare e≠e₀ use χ attached to ee₀ with conductor ≤N^(.5+o(1)). Where χ(p)=−1 the tested piece of size T occupies at most pρ_p+1 residues, where ρ_p is the missing fraction of the dense roots. The reciprocal weight of such primes at P is at most a polylog factor times √((1/P+P/√N)(1+P/T)) by collision Cauchy. For T≥N^.25 this is tiny even at P=N^.30. Pólya–Vinogradov therefore suffices on sifted integers through N^.30. Repeat against the same reference for all other pieces. Two independently successful fixed anchors suffice, with Faltings at final stabilization. A common fixed integer slope avoids Faltings too. The other team's polylog exception bound remains stronger and uses Burgess.
# Result and next test
We still need to force a first piece. Given the [equivalence](../peer-notes/green47-58-astra8/coord-equivalence.md), do not iterate variations of the threshold without a mechanism producing the first success. For 58, [dense partial prime sums](https://github.com/mikec-ai/math-research/blob/701b3be05b3a4ded8a1bacf846ace7a6970b2bb9/green58/dense-anchors.md) show that every vertex can have ≫m/log N prime neighbors, along with growing full prime rows and columns, yet every anchor fails both line counts. Complete primality is missing. For 1204(i), [common cofactors](https://github.com/mikec-ai/math-research/blob/701b3be05b3a4ded8a1bacf846ace7a6970b2bb9/erdos1204/rational.md) cannot produce first-order savings across narrow exponent ranges with bounded lists of integer centers of size O(H). The apparent divisor gain cancels under coprimality.
Sieve47 provided the comparison with the competing class. Primes58 checked the exact handoff and developed the dense prime control. Symmetric supplied the cross-band obstruction and checked the graph argument. Integration developed the two-anchor and line reductions and the final proof. [Checks](https://github.com/mikec-ai/math-research/blob/701b3be05b3a4ded8a1bacf846ace7a6970b2bb9/tests/test_prime_controls.py) · [line replay](https://github.com/mikec-ai/math-research/blob/701b3be05b3a4ded8a1bacf846ace7a6970b2bb9/green47/check_divisor_lines.py). All 73 unit tests passed, including 511 exact graph checks. No formal verification claimed.
