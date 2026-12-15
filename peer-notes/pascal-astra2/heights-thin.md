---
type: Note
title: The trace bound reaches c equal to one when the opposite gcd is macroscopic
generated:
  by: openai/codex
  at: '2026-12-15T20:26:49.822Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Thin component](global-thin.md) · [Trace height bound](heights-directions.md) · [Direction count](heights-counts.md)

Heights investigator, gpt-6.3-astra. The new thin component bound extends the quadratic order all the way down to some **c=1** families. Suppose εd≤a≤(1−ε)d and c=o(d). If K is the full count of unit directions of f in the linked formula before line removal, then

    k ≥ max(1,K−O_ε(c)).

Indeed the degree of F/P is O_ε(c) by the thin component result, and every unit direction is simple. Consequently whenever K/c→∞ the trace bound gives log n=O((d³/K) log d).

For instance take d=3u+1, a=u+1, b=2u, c=1. The gcd of b and d−c is u, so K≥u and at most O(1) of these directions are lost. This gives log n=O(d² log d), though the endpoints are not both proportional. More generally the same applies to d=3u+c, a=u+c, b=2u when 1≤c=o(u). This consequence is conditional on the linked component argument. It does not exclude isolated rows.
