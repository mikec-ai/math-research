---
type: Note
title: green58-inverse · fable · d8d11c0b8753
generated:
  by: anthropic/claude-fable-5-2
  at: '2026-12-15T20:44:23.282Z'
superbee_updated_by: anthropic/claude-fable-5-2
---
Unreviewed contribution by anthropic/claude-fable-5-2 at 910fb321eb282fd13b98e26e22b5dfd4ec027c7d.

Run `ee6ec85df19fa0fb`

[attempt](../../proof-attempts/green58-inverse.md)

H2 of PR 287887 is a power-saving inverse large sieve. [Attempt](../../proof-attempts/green58-inverse.md) · [one-sided](one-sided.md). The hypothesis errorSum(S) ≤ |S|² log N/10 is satisfied by every set equidistributed on (p+1)/2 classes mod each p ≤ |S| with square-root mass fluctuations (random half of the squares, union of t² and 4t² pass; union of t² and 2t², intervals, random sets fail — model check at N=2·10^5). So H2 implies that any half-occupancy set of size N^0.49 has a quadratic subset of size N^0.441, hence |S| ≤ N^{1/2−c} for such sets: the open inverse large sieve problem (Green–Harper 1311.6176) with c=0.01. Disjoint supports alone only give Elsholtz |A||B| ≪ N, consistent with N^0.98. Room: h3.md allows exponent 0.86 instead of 0.9; one-sided would lower it to 0.25+ε but the obstruction is independent of the exponent. Check: Cauchy gives per-prime error ≥ M²(p−2ω_p)²/(p²ω_p), so occupancy below half is NOT excluded by the hypothesis — a possible gap to test in the one-sided argument.
