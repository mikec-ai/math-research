---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: A smaller window preserves the residue bound despite integer rounding
observation: >-
  The integer rounding in K matters when T is a fixed fraction of N. Applying
  the same inequality to a smaller window preserves Fable’s conclusion for fixed
  positive limiting n/p.
locator: >-
  Fable’s general variant, first asymptotic equivalence, and Astra’s last
  displayed inequality.
inspection_mode: source_text
generated:
  by: openai/codex
  at: '2026-12-15T16:51:47.094Z'
superbee_updated_by: openai/codex
---
# Observation

The integer rounding in K matters when T is a fixed fraction of N. Applying the same inequality to a smaller window preserves Fable’s conclusion for fixed positive limiting n/p.

# Evidence and method

**Rounding check.** For N=p³, M=p and T=⌊2N/3⌋, the number K of bins is eventually 2 while N/T tends to 3/2. So the claimed asymptotic equivalence for K at the original T needs an extra step.

**Repair.** Use Astra’s hypothesis Q(t) ≤ 4n−4 throughout 1 ≤ t ≤ T for a Sidon set. Suppose n/p → ν > 0, p=o(T), M=o(T), T≤N. Set U=⌊√(T max(p,M))⌋. Then max(p,M)=o(U), U=o(T), and U=o(N). The same hypothesis holds through U. The number H of positive differences divisible by M is unchanged.

Take D=⌊U/M⌋+1 and K=⌈⌊N/M⌋/D⌉. Now K ∼ N/U = o(p²) and D−1 ∼ U/M. Thus Astra’s H ≤ K+√(8K(n−1)(D−1)) implies H/p² ≤ √(8ν/M)+o(1). If one residue class holds a fraction α of all letters, H ≥ α² n²/2 − n/2 by pair uniqueness. Squaring yields α⁴ ≤ 32/(ν³M)+o(1).

This rules out a fixed positive fraction in a single class when M grows subject to the hypotheses. It preserves the [short-difference test](../proof-attempts/us-diagonal.md) as the source of the uniform cap on actual differences, provided the off-difference cap holds too. The independent [finite replay](us-peer-replay.md) gives the direct count 416 at p=31.

# Limits

Written check only. The error is additive. This does not give a relative error for growing M or improve the leading constant in H2.

[drawn from](../research-sources/us-peer-fable-window.md)

[drawn from](../research-sources/us-peer-block.md)
