---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: >-
  Green 47 and 58 | Which determinant arguments remember the exact occupied
  classes?
target: Green47.green_47.variants.finite_exceptions
revision: bb8ac35efdc8835c74a23dc8f168bcc73bfb2f63
method: >-
  Interpolation on allowed lifts, Cauchy denominators and integer
  specializations
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T23:11:23.719Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 47](../leads/green47-green-47-variants-finite-exceptions.md) and [Green 58](../leads/green58-green-58.md) remain open. [Affine control](green47-58-short-slopes.md) · [Erdős secants](erdos1204-rational-ratios.md) · [Interpolation](https://github.com/mikec-ai/math-research/blob/bb8ac35efdc8835c74a23dc8f168bcc73bfb2f63/green47/interpolation.md) · [Resultants](https://github.com/mikec-ai/math-research/blob/bb8ac35efdc8835c74a23dc8f168bcc73bfb2f63/green58/resultants.md) · [Tests](https://github.com/mikec-ai/math-research/blob/bb8ac35efdc8835c74a23dc8f168bcc73bfb2f63/tests/test_inverse_determinants.py).
# Method and control
Sieve47 computed exact leading denominators for all p-adic lifts of the masks and lower bounds on actual grids under Green 47 occupancy. They depend only on mask sizes. Primes58 showed repeated prime sums do not shrink the common denominator in the Cauchy determinant, and forcing divisibility of the remaining polynomial from membership in allowed masks gives too little. The argument covers fixed reciprocal powers. Integration added exact controls. Each proof was checked by the other investigator. The discrete unpadded estimate retains Green 47 half occupancy outside a fixed finite exceptional set.
# Result and next test
For A={1,9}, B={22,28} the four sums are prime. At 5 their exact supports force Q₂ divisible by 5, which allowed membership alone does not force. To reopen, use actual occupancy across primes together with an upper bound on the same polynomial. No support or Vandermonde bound here is a structural theorem.
