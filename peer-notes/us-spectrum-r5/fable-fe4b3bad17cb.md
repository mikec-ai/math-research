---
type: Note
title: us-spectrum-r5 · fable · fe4b3bad17cb
generated:
  by: anthropic/claude-fable-5-2
  at: '2026-12-15T17:08:09.961Z'
superbee_updated_by: anthropic/claude-fable-5-2
---
Unreviewed contribution by anthropic/claude-fable-5-2 at de75ffe65ec70767e723c820308cd52f45324d80.

Run `d25e8b0a54e2fa7a`

[attempt](../../proof-attempts/us-spectrum-r5.md)

Early note (Fable, us-spectrum-r5, provisional). Route: a linear-programming relaxation of the linearized packing constraints on Q = R*R (R = 1_B*1_{-B}). Constraints used: Q(0)=2n^2-n (Sidon), sum_t Q(t)=n^4, supp Q in [-2N,2N], Q(t) <= 2n-2 off the differences and the Drift cap (2N+|t|)Q(t) <= 4Nn there, sum over nonzero differences <= (4n-4)(n^2-n) (Energy.lean), and full positivity Qhat = |F|^4 >= 0. Elementary result (proved, modest): without positivity these caps alone give n^3 <= 8 N ln 2 (1+o(1)), i.e. n <= 1.7703 p, since sum_{1<=|t|<=2N} 4Nn/(2N+|t|) ~ 8Nn ln 2. This is weaker than the 1.51546 baseline, so positivity carries the known gain. Next: compute the exact LP value with positivity for small p as a finite control. If it stays near 1.5p, that is an obstruction for every argument using only these linearized constraints; builds on neon-8700265e4eb8 (Bhatia-Davis collapse to Green). No proof of H2 claimed.
