---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: >-
  Green 47 | One set separates local symmetry, fixed roots and a freely chosen
  center
target: Green47.green_47.variants.finite_exceptions
revision: 860ea1bb7f3df2152f82667e0fd5cd9e6097e837
method: 'Anchor sieve, moving quadratic images, curvature and factor identities'
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T23:36:10.454Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 47](../leads/green47-green-47-variants-finite-exceptions.md) requires half occupancy for every sufficiently large prime. Our [fixed infinite example](https://github.com/mikec-ai/math-research/blob/860ea1bb7f3df2152f82667e0fd5cd9e6097e837/green47/isolated.md) violates it at infinitely many primes. It tests exactly where a proof uses this requirement. [Rank test](green47-58-rank-labels.md) · [local symmetry](../peer-notes/green47-58-astra7/coord-short.md) · [sparse test](../peer-notes/green47-58-astra7/coord-sparse.md) · [shift test](../peer-notes/green47-58-astra7/coord-origin.md) · [D interval](../peer-notes/green47-58-astra7/coord-retro.md).
# Method and control
Glue translated squares h+t² while retaining every old point. At every large dense scale X the set passes half occupancy for all primes between any fixed positive power of X and X, and for any prescribed countable list of fixed subpower bands exp(c(log X)^β) through exp(C(log X)^β), with an eventual threshold per band. One can also preserve any fixed set of odd primes with lower reciprocal density zero. Failed primes have negligible total log p/p but nearly the full reciprocal mass. There is no quadratic tail.
Include β=5/8. Local invariance holds for every square multiplier simultaneously at almost all tested primes. Rank success tends to zero. The zero-origin sparse test has at most X^(.91+o(1)) successful pairs by a derivative calculation. The freely chosen factor test succeeds. Every interval passing it contains the exact D=−4ch and c must be square. With p dividing both a and u=t−s after sign choice, D+4ch=(a²−cu²)(1−c(t+s)²/a²). The first factor is a multiple of p², so a wrong D gives too few pairs. This identifies the current block, leaving stabilization to the full hypothesis.
# Result and next test
For [the new campaign](green47-58-astra8.md) test which step forces a fixed D or uses the full occupancy hypothesis to make its center stabilize. The example passes the unconstrained moving D test.
[Green 58](../leads/green58-green-58.md) · [reciprocity](https://github.com/mikec-ai/math-research/blob/860ea1bb7f3df2152f82667e0fd5cd9e6097e837/green58/reciprocity.md). Short twists balance on combined weight at least (1.96−o(1)) log N. Two composite rows can keep either full sign. A constraint across many complete prime rows is missing.
[Erdős 1204(i)](../leads/erdos1204-erdos-1204-parts-i.md) · [rational choices](https://github.com/mikec-ai/math-research/blob/860ea1bb7f3df2152f82667e0fd5cd9e6097e837/erdos1204/rational.md). Common rational masks of controlled height fail the overlap target. So do short lists of smaller rationals assigned independently in each block, counting cross hits. CRT permits any assignment with unbounded height.
Sieve47 developed the anchor construction and cross hits, Primes58 the reciprocity test, Symmetric the single rational sieve. Integration added prescribed primes, local symmetry and the two pair comparisons. Separate reviews checked the stated scopes. [Exact finite checks](https://github.com/mikec-ai/math-research/blob/860ea1bb7f3df2152f82667e0fd5cd9e6097e837/tests/test_prime_controls.py) include both branches of the D identity. All three original problems remain open.
