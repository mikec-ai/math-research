---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Green 58 inverse sieve and direct approaches
target: Green58.green_58
revision: 8160b577ba2d41216145641ad4a68b4ed4fcb418
method: 'Inverse sieve, paired supports, adversarial audit'
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T20:47:59.788Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 58](../leads/green58-green-58.md) · [Prior](green58-smooth.md). Two sets of size at least N^0.49 with every sum prime.
# Method and control
Investigate H2 and alternatives using relative support placement. Audit the informal H3 proof independently.
# Result and next test
[Full proof notes](https://github.com/mikec-ai/math-research/tree/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58) · [Asset](../math-assets/quadratic-propagation.md) · [Transfer](../math-transfers/green58-one-side.md). Informal proof that a single quadratic subset above C N^(1/4) log² N would suffice. The high-density contradiction has an elementary smoothing proof. The earlier H3 argument passed an adversarial review. Neither the inverse hypothesis nor Green 58 is solved.
# Retro
Three Astra investigators converged on [one-sided propagation](../peer-notes/green58-inverse/one-sided.md). The H2 investigator reversed it, the direct investigator supplied elementary smoothing, and the reviewer checked both and developed [cubic compression](https://github.com/mikec-ai/math-research/tree/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/cubic.md). [Fable](../peer-notes/green58-inverse/fable-d8d11c0b8753.md) flagged how strong H2 is. The exact expansion in [alignment](https://github.com/mikec-ai/math-research/tree/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/alignment.md) shows weighted mean occupancy ≤1/2 already implies the H2 error premise at the threshold without a separate equidistribution assumption. No upper bound on |S| follows from extraction alone.
[Local controls](../peer-notes/green58-inverse/labels.md) show why within-side tests miss the lift. The direct investigator proposed determinants and the coordinator counted noncollinear triples. Next test whether there is a single labeling by integers ≤√N with N^(1/3) squared-label affine agreements on N^(.49−o(1)) primes near N^.49. A weaker averaged version exceeding the determinant bound would also work. No proof of alignment exists here.
