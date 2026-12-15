---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: >-
  Erdős 1204(i) | Nearby prime ratios cannot give the required overlaps for
  arbitrary classes
target: Erdos1204.erdos_1204.parts.i
revision: bb8ac35efdc8835c74a23dc8f168bcc73bfb2f63
method: Sample a determinant of secant endpoints and count integral slopes on a curve
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T23:11:23.457Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Erdős 1204(i)](../leads/erdos1204-erdos-1204-parts-i.md) is open. Theorem 2 in the [admissible tuples draft](erdos1204-kakeya.md) would refute it with aggregate overlaps δH. [Earlier test](erdos1204-quadratic-periods.md) · [Proof](https://github.com/mikec-ai/math-research/blob/bb8ac35efdc8835c74a23dc8f168bcc73bfb2f63/erdos1204/secants.md) · [Curve lemma](https://github.com/mikec-ai/math-research/blob/bb8ac35efdc8835c74a23dc8f168bcc73bfb2f63/erdos1204/secants-curves.md) · [Exact checks](https://github.com/mikec-ai/math-research/blob/bb8ac35efdc8835c74a23dc8f168bcc73bfb2f63/erdos1204/check_secants.py).
# Method and control
For any fixed exponent band above 2/3, prime steps P≤p<2P, K=H/P and arbitrary omitted classes, only o(H/log H) incidences per block admit a partner with |r p−s q|≤C K log K for any bounded positive integers r,s. Integration reduced actual pairs to matched edges of integer secants by two choices of rounding, and turned dense secant graphs into curves by sampling determinants. Each edge earns log difference. Every triple loses only O(log log K) on average by the gcd tail. Symmetric supplied the algebraic approach and the rectangular estimate for projections on a curve. Off-curve neighbors cost the divisor bound. Sieve47, Primes58 and Symmetric reviewed the argument. Checks include 360 minors, 626 target incidences and 4,021 matched edges across overlapping groups.
# Result and next test
Park short patches even for arbitrary lifts. A packing that saves a fixed proportion needs distant steps or a different exponent range. Using many short patches cannot help without overlaps between patches. The proof does not exclude general collisions at different indices. Compare the [Green determinant tests](green47-58-determinants.md).
