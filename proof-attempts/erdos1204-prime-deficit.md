---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Erdős 1204(i) would force a lower bound for the least populated prime classes
target: Erdos1204.erdos_1204.parts.i
revision: d9ace5d446d4cbf97abff502a979551fcfdc259f
method: >-
  Adaptive prime omissions, matched semiprime bands, Selberg and modular
  hyperbolas
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T22:34:24.772Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Erdős 1204(i)](../leads/erdos1204-erdos-1204-parts-i.md) · [Prior](erdos1204-factor-masks.md) · [Green 47 and 58](green47-58-astra6.md). Open. A persistent deficit in the test below would produce a counterexample to the original diameter asymptotic.
# Method and control
[Deterministic implication](https://github.com/mikec-ai/math-research/blob/d9ace5d446d4cbf97abff502a979551fcfdc259f/erdos1204/prime-deficit.md). Suppose 1204(i) holds. For every fixed δ>0, among primes √H≤p≤H^(2/3), those with any nonzero class having fewer than (1−δ)H/(p log H) primes through H must have reciprocal sum o(1). The class is chosen separately at every p. Add products of two primes in matched exponent bands of width h, then delete the poorest classes. The products cover the leading cost of the deletions. Weil and a two-factor Selberg sieve bound collateral losses by O(h²) on interior bands. For exponents between 2/3 and 1 keep products in the tested pool. That variant needs no Kloosterman estimate.
[Random shifts](https://github.com/mikec-ai/math-research/blob/d9ace5d446d4cbf97abff502a979551fcfdc259f/erdos1204/sparse-shifts.md). With arbitrary fixed choices through H^o(1), modifying zero omissions on primes of reciprocal mass ≤1/10 using independent uniform shifts per group cannot win in expectation. The proof uses reflected cofactor distributions. It gives no maximum over shifts.
# Result and next test
Integration derived the arguments. Primes58 and Symmetric checked both main deductions. Sieve47 audited the deterministic argument. Corrected a log in the weighted prime error. [Replay](https://github.com/mikec-ai/math-research/blob/d9ace5d446d4cbf97abff502a979551fcfdc259f/erdos1204/check_prime_deficit.py) checks admissibility, 896 modular expansions, four Selberg forms and 4374 reflected tails. All drafts are informal. The finite checks do not certify the analytic claims.
A persistent shortfall would also violate Elliott–Halberstam. No evidence for it. A single dyadic interval has insufficient reciprocal mass. Park the first-order test. A different mechanism would need to save deletions, for example through systematic overlap of the removed sets even when each class has its expected prime count.
