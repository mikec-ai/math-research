---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: >-
  Green 47 and 58 | A deterministic rank test and partial matching of a single
  prime per pair
target: Green47.green_47.variants.finite_exceptions
revision: 23a6910fcb224b442b5b1f9d81498e57d7c2aee0
method: 'Weighted incidence determinants, short labels and high precision square roots'
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T23:20:25.159Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 47](../leads/green47-green-47-variants-finite-exceptions.md) and [Green 58](../leads/green58-green-58.md) remain open. [Other team](green47-58-astra7.md) · [wrong integer shifts](../peer-notes/green47-58-astra7/align-bit.md) · [prior determinants](green47-58-determinants.md) · [Erdős secants](erdos1204-rational-ratios.md) · [prior squared labels](https://github.com/mikec-ai/math-research/blob/23a6910fcb224b442b5b1f9d81498e57d7c2aee0/green58/shared-divisors.md) · [explicit formula](https://github.com/mikec-ai/math-research/blob/23a6910fcb224b442b5b1f9d81498e57d7c2aee0/green47/rank-labels.md) · [shared argument](https://github.com/mikec-ai/math-research/blob/23a6910fcb224b442b5b1f9d81498e57d7c2aee0/green47/labels.md) · [tests](https://github.com/mikec-ai/math-research/blob/23a6910fcb224b442b5b1f9d81498e57d7c2aee0/green47/check_labels.py).
# Method and control
For either dense Green 47 prefixes or threshold Green 58 parents, seek integer labels from 0 to N^.9, possibly repeated. On a positive fraction of pairs require distinct labels and one prime above N^.05 dividing both the label difference and the original difference. A large weighted score forces a curve with many points. Outside points share negligible prime weight with a fixed curve. The rectangular integral-point estimate leaves only a rational quadratic. This rules out such labels for Green 58. In 47 at most half the original collision weight is recoverable by labels in any fixed exponent band from .05 to .5. Do not insist on lifting every residue. Remainder, quotient and common modular inverse controls fail.
For 47 sort the prefix, L=log N, c_i=1+ord₂(i), T=floor(√N/L^300). Use y_i=floor(T√(c_i x_i)). Positive limsup probability of the same pair test is equivalent to the structural conclusion when the counting bound fails. No input on Dirichlet zeros in this version. Three separated points of common c force a polylogarithmic vertex height by interpolation, so the fixed-exception sieve and Faltings apply. On a fixed quadratic one multiplier already supplies the pairs.
Integration extended the secant method to repeated labels and added the precision factor to Primes58’s deterministic rank assignment. Symmetric and Sieve47 developed the half-weight obstruction. All three reviewed both proofs. Checks include 6,708 rank roundings and 13,981 congruences.
# Result and next test
The first unproved step in 47 is a positive proportion of pairs for the specified function under half occupancy alone. The corresponding 58 assignment would have to reflect the actual prime rectangle. A choice made independently at each prime or retaining all local agreements cannot fill either gap.
