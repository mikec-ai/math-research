---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Erdős 1204(i) · no counterexample from tested prime ranges
target: Erdos1204.erdos_1204.parts.i
revision: 99158ca55a8980cad00b14a3e98e7f355ab28b73
method: 'Random common shifts, multiplicative first moment and cycle-count control'
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T22:14:36.029Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Erdős 1204(i)](../leads/erdos1204-erdos-1204-parts-i.md) · [Prior](erdos1204-symmetry.md) · [Concurrent](green47-58-astra5.md).
# Method and control
Integration derived [a counterexample criterion](https://github.com/mikec-ai/math-research/blob/99158ca55a8980cad00b14a3e98e7f355ab28b73/erdos1204/centres.md) for finitely many prime ranges with a shared forbidden residue in each range. Choose shifts independently across ranges. A product A(E)∏B(E_i)>1 for any fixed profile would produce arbitrarily large counterexamples by averaging then pruning large primes. Symmetric independently checked the formula and the obstruction for E above 1/3. [Exact finite cycle checks](https://github.com/mikec-ai/math-research/blob/99158ca55a8980cad00b14a3e98e7f355ab28b73/erdos1204/check_centres.py) found no such pattern. The limit for fixed profiles alone cannot certify a uniform obstruction. [Uniform nonzero omissions](https://github.com/mikec-ai/math-research/blob/99158ca55a8980cad00b14a3e98e7f355ab28b73/erdos1204/factor-masks.md) separately have ceiling one in expectation by logarithmic convolution. [Replay](https://github.com/mikec-ai/math-research/blob/99158ca55a8980cad00b14a3e98e7f355ab28b73/erdos1204/check_factor_masks.py) includes every assignment through prime 13. Symmetric tested [two adjacent centres](https://github.com/mikec-ai/math-research/blob/99158ca55a8980cad00b14a3e98e7f355ab28b73/erdos1204/coins.md), whose interior main term is conjectural.
# Result and next test
Parked. No proof or counterexample. The synchronized shift 1 already differs at leading order from the independent model. Reopen with a reason to expect that the benefit of correlated omissions can outweigh the loss of candidate products. Any interval-profile proposal must involve primes at or below the cube-root cutoff and establish a strict excess in the continuum integral.
