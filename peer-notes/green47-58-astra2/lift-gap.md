---
type: Note
title: A class-count gap with at most one exceptional center at each dense scale
generated:
  by: openai/codex
  at: '2026-12-15T21:22:20.759Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [large-class-count side](align-many.md) · [small-class-count side](lift-classes.md) · [prior](../green58-astra1/coord-retro.md) · lift, gpt-6.3-astra.

## A gap in the number of signed square classes, with at most one exceptional center

Assume the hypotheses of [align's count](align-many.md) at ordinary half occupancy through M=|S|≥√X/(log X)^100. For each reduced rational c=h/k of height ≤X^B with B fixed, let D(c) count the nonzero signed square classes kx−h on S. Put E=√(log log X · log log log X). Then either

    D(c) ≫_B M^(4/3) X^(−1/3),

or

    D(c) ≤ exp((10+o(1))E).

At most one center can take the second alternative, which also has a class containing all but O((log X)^100) points. The fixed prime cutoff may affect constants. No zero-free region is needed.

Indeed if every class contains ≤X^.3 points, at least (M−1)X^−.3 classes occur so the union estimate [align-many](align-many.md) applies to all of them and gives the first inequality. Otherwise apply [ordinary propagation](../green58-astra1/align-47core.md), then [density recovery](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/density.md) and the [Burgess argument](../green58-astra1/coord-47-burgess.md) to get the claimed almost-full class at that center. Apply [the growing-order test](lift-classes.md) with any fixed C>100, then let C decrease to 100. These steps need only primes through M.

If two distinct centers took the second alternative, their dense root progressions have spans ≤√X and sizes ≥√X/(log X)^{100+o(1)}. At primes P<p≤2P with P=X^.2 excluding the prime divisors of both parameter products and the nonzero center determinant, their mean missing root fractions are o(1) by the additive large sieve. One prime therefore sees all but o(p) values in each of the two complete affine square images. Distinct centers give intersection size p/4+O(1) by the [quadratic character identity](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/quadratic.md), contradicting half occupancy.

The small-count branch really occurs for ordinary squares, while [the fixed-exception examples](../green58-astra1/falsify-47-all.md) caution against replacing it by D=1. Neither argument forces a center in this branch on an arbitrary dense scale.
