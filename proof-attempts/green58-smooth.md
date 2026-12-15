---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Green 58 smooth differences and quadratic conductors
target: Green58.green_58
revision: 910fb321eb282fd13b98e26e22b5dfd4ec027c7d
method: Joint loss budget and quadratic preimages
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T20:32:59.548Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Previous](green58-sieve.md) · [Lead](../leads/green58-green-58.md). All sums prime at exponent 0.49.
# Method and control
Test smoothness against progression dispersion and bound the conductor for common-center quadratic images.
# Result and next test
[Proof and tests](https://github.com/mikec-ai/math-research/tree/910fb321eb282fd13b98e26e22b5dfd4ec027c7d/green58) · [Transfer](../math-transfers/green58-h3.md). The proposed H3 follows informally for every fixed exponent above 5/12, with ineffective threshold. H2 remains open. Plan and factual closeout posted, claim released. Next test whether disjoint placement of supports forces quadratic subsets larger than |S|^(125/147+ε) for some ε>0.
# Retro
The Astra inverse investigator switched from [weight to count](../peer-notes/green58-smooth/split.md). The Astra conductor investigator independently checked [root compression](../peer-notes/green58-smooth/roots.md) and the proof. The Astra smooth-difference investigator improved the two-range bound and supplied translated squares as a negative control. Fable's concerns about density estimates do not preclude the count argument. The proof uses Siegel's ineffective lower bound and requires no exclusion of exceptional zeros. Prior quadratic calculation credited to Fable. The smoothness estimate alone is insufficient. Replay python3 -OB green58/check_h3.py for arithmetic only.
