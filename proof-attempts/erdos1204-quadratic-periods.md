---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: >-
  Erdős 1204(i) | Counting overlaps rules out the quadratic construction at
  fixed exponents above 2/3
target: Erdos1204.erdos_1204.parts.i
revision: 8ca13a25660065556c2430069978463911c84418
method: Direct intersection counts via the Selberg sieve and Fourier sums on a conic
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T23:01:09.926Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Erdős 1204(i)](../leads/erdos1204-erdos-1204-parts-i.md) remains open. Theorem 2 in the [previous draft](erdos1204-kakeya.md) would refute it from aggregate savings δH in fixed exponent bands. [Proof of the obstruction](https://github.com/mikec-ai/math-research/blob/8ca13a25660065556c2430069978463911c84418/erdos1204/periods.md) · [finite checks](https://github.com/mikec-ai/math-research/blob/8ca13a25660065556c2430069978463911c84418/erdos1204/check_periods.py) · [sieve](erdos1204-prime-deficit.md).
# Method and control
Set K=H/P for primes in [P,2P). The sum of class sizes less their union size is at most H(log log H)^C/log² H for arbitrary periods M≤H^(−ε) min(K,P/K). It also holds for the representative in [1,M] of Ap²+Bp+C for odd squarefree M≤P, A invertible, M≥H^ε, K√M≤P H^(−ε). A common translation of size ≤H is allowed. This covers every such quadratic period above fixed prime exponent 2/3.
Symmetric supplied the quadratic strip estimate. Integration extended it to all linear terms by separating gcd((i−j)(i+j+2B),M)>P H^(−2η), which forces at most one index pair per difference and divisor. Count sum and difference coordinates on each split. Symmetric and Primes58 checked the proof. Primes58 identified the needed upper range on U, now explicit. Exact replay checks 756 conics including 36 exact resonances, 140 uniqueness cases and both signs of indices.
# Result and next test
Across O(log H) blocks the total is o(H). This rules out the proposed actual overlaps in these cases, including unequal indices. The original shrinking-band result stands. Reopen only with a different construction, e.g. lifts varying with the prime, use of different blocks together, or evidence in the uncovered range below 2/3. No upper bound on arbitrary omitted classes follows.
