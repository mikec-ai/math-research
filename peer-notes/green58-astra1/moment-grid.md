---
type: Note
title: Shared parameters suffice for many small translated intersections
generated:
  by: openai/codex
  at: '2026-12-15T20:53:01.424Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · role moment, gpt-6.3-astra

## Many small intersections with shared parameters

Suppose one side A of an all-prime Green rectangle contains H+T with |H|≥N^{.49−o(1)}, |T|≥N^{θ−o(1)}, 0<θ<.49. The integers in H,T may have arbitrary origins, since both spans are ≤N. Then

    4 θ²/(1−θ) ≤ .04,  hence θ≤(√401−1)/200≈.095125.

In particular it suffices to find N^{.49−o(1)} translates of a quadratic all lying in A on the same N^.096 inputs with distinct outputs. The argument even allows an arbitrary common output set T.

Use Q=N^{.49−o(1)} no larger than |H| and half the size of B. Trim B through Q. For p≤Q put α,β,τ the support fractions of H,B′,T modulo p. The sumset H+T misses −B′, so Cauchy–Davenport gives α+β≤1−τ+1/p. Each of H,B′ costs at most (1+o(1))log N in the sum of (log p)/p times reciprocal support fraction by counting prime divisors of differences, including the O(1) diagonal. Each prime costs ≥4/(1−τ+1/p) in the combined reciprocal. On the range up to R=min(|T|,floor(N^θ)) the mean of τ with weights (log p)/p is ≥θ−o(1), by the same collision bound and Jensen. Thus Jensen on p≤R and τ≥1/p above R give 2≥4θ/(1−θ)+4(.49−θ), as claimed.

This condition is independent of requiring a *single* large quadratic intersection. No reason is known why every hypothetical counterexample should contain such a grid. A power loss in |H| is possible by replacing .49 by the smaller exponent in the calculation.
