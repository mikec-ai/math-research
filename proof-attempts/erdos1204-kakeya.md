---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Admissible tuples below k log k and Gordon–Rodemich Conjecture 1
target: Erdos1204.erdos_1204.parts.i
revision: a396eacfcf894305179f93892746ec66e681a0c9
method: 'Progressions with prime steps, smooth cofactors and greedy pruning'
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T22:49:47.048Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Erdős 1204(i)](../leads/erdos1204-erdos-1204-parts-i.md) remains open. [Prior prime deficit](erdos1204-prime-deficit.md). [Concurrent Green work](green47-58-astra6.md). [Draft](https://github.com/mikec-ai/math-research/blob/a396eacfcf894305179f93892746ec66e681a0c9/erdos1204/Admissible.pdf) · [source](https://github.com/mikec-ai/math-research/blob/a396eacfcf894305179f93892746ec66e681a0c9/erdos1204/Admissible.tex) · [scope](https://github.com/mikec-ai/math-research/blob/a396eacfcf894305179f93892746ec66e681a0c9/erdos1204/kakeya.md) · [checks](https://github.com/mikec-ai/math-research/blob/a396eacfcf894305179f93892746ec66e681a0c9/erdos1204/check_kakeya.py).
# Method and control
The draft proves A(k) ≤ k log k (1−c log_4 k/(log_2 k log_3 k)) for any fixed c<log 2 eventually. Subscripts are iterated natural logs. This implies a stronger lower bound than Gordon and Rodemich, [Dense admissible sets](https://doi.org/10.1007/BFb0054864), §2.4, Conjecture 1. Equation (3) implies (M(H)−π(H)) log²H/(H log_3 H) tends to infinity. It concerns the maximal admissible cardinality. No claim of priority or verification of Schinzel’s specific sieve.
Integration proposed overlap as the route, derived the transfer to ordinary integers and wrote the proof. Sieve47 identified the [Green–Ruzsa §5](https://arxiv.org/pdf/1712.02108#page=16) construction near the top of the interval and the smooth-cofactor argument. Symmetric and Primes58 audited both theorems. The extra margin in u=(1+3ε) log ell/loglog ell is essential for this tail estimate. Sieve47 checked the separate named conjecture against the paper. Exact finite tests cover the CRT classes, all-prime admissibility and 300 translated-class checks. This is a written argument, unrefereed.
# Result and next test
The relative improvement tends to zero. Theorem 2 gives a different sufficient condition for an actual counterexample. For some fixed 1/2<a<b<1 pack one full progression per prime in [H^a,H^b]. Within each dyadic block subtract union size from total sizes. Total savings ≥δH along unbounded H would suffice. This needs no prime distribution exception. The direct CRT bound only covers H^(1−o(1)) and has too many translates at polynomial lengths. A single quadratic reflection produces too few prime partners there. Park coefficient changes. Seek constructions with many equal-index partners, or collisions at different indices, across a fixed exponent interval.
