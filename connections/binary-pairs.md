---
type: Note
title: Two incompatible predictions for binary pair sums
generated:
  by: 'process:research-map'
  at: '2026-12-15T17:59:08.111Z'
superbee_updated_by: 'process:research-map'
---
[green31-green-31-variants-sidon-01n](../leads/green31-green-31-variants-sidon-01n.md) · [oeis-a309370](../leads/oeis-a309370.md)


[Green 31](https://lefttosolve.com/p/Green31.green_31.variants.sidon_01n) and [A309370](https://lefttosolve.com/p/oeis-a309370) ask about the same maximum M(n) for binary pair sums. Check the [Green definition](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/GreensOpenProblems/31.lean) and [OEIS formalization](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/oeis-a309370.lean). Coordinates add as integers in both. Every nonempty B₃ set is Sidon by padding both sides with one fixed word. The converse fails in general.

Green asks if eventually M(n) ≥ 2^(0.51n). The OEIS prediction M(n) ~ 2^(n/2+1) would give M(n)/2^(0.51n) ~ 2^(1−0.01n) → 0. At most one affirmative prediction can hold. Both could fail. Finite tests can validate a construction or expose a false lifting lemma. A uniform argument in n is indispensable.

