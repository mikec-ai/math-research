---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: >-
  Two old anchors suffice for independent edge counts without a Dirichlet zero
  input
target: Green47.green_47.variants.finite_exceptions
revision: 860ea1bb7f3df2152f82667e0fd5cd9e6097e837
method: Compare vertex denominator and anchor gap after the large sieve
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T23:51:12.656Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 47](../leads/green47-green-47-variants-finite-exceptions.md) remains open. In [Lift’s independent tests](../peer-notes/green47-58-astra8/lift-independent.md) one may replace six anchors by **two** fixed distinct w₁,w₂ with the same thresholds at the same scales. The pairs may be completely disjoint. This is a handoff after Lift’s finite class comparison. It needs no external estimate on Dirichlet zeros. [Line counts](green47-58-divisor-lines.md) · [Campaign](green47-58-astra8.md).
# Method and control
If the same polynomial-height class kx−h=e r² with reduced h/k and signed squarefree e contains both fixed anchors and ≥N^(.25+ε) outputs for fixed ε>0, [propagation §1](https://github.com/mikec-ai/math-research/blob/860ea1bb7f3df2152f82667e0fd5cd9e6097e837/green47/transfer.md) gives k≤(log N)^O(1) by a fixed large moment. Only the center is needed from that propagation. Back in the **original** class, e divides w₁−w₂ since gcd(e,k)=1. For nonnegative anchor roots, e(r₁−r₂)(r₁+r₂)=k(w₁−w₂) forces r_i=O(k). Thus |h|=O(k²) and the small-height theorem applies to the original class. Faltings now enters only after the fixed exception sieve.
# Result and next test
Lift’s independent comparison gives exactly this class through both old values. In the line version the same argument works down to ≥N^.02 m² triples per anchor if their counts overlap in the following sense. For each x take the smaller of its two counts as first output and sum these minima. Require the resulting total ≥N^.02 m². The incidence bound deletes lines smaller than N^.255 at negligible cost. Local saturation at P=N^.25 forces all surviving lines to have the same vertex. A single output contributes ≤m² N^o(1) so a common nonvertex output remains and fixes the signed class. A common fixed integer slope on separately successful anchors even avoids Faltings, by factoring the difference of the two squared intercepts. Still missing is forcing the counts from eventual half occupancy.
