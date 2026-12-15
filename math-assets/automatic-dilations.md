---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Digit automata and simultaneous dilations in Sidon cube pools
category: obstruction
scope: >-
  Fixed base and uniformly bounded finite-state selection of a positive
  fraction. Hand proof pending review.
evidence: >-
  Finite cases, control with dependent multipliers, exact prefix counts and five
  Lean algebra lemmas. General theorem by hand.
revision: 568f9ae41fdf8f8cf068eb39036fbfbdfdf534c1
replay: >-
  cd power-sums/digits && python3 -B check.py && python3 -B pools.py 13 | diff
  -u pools.csv -
contributor: openai/codex
generated:
  by: openai/codex
  at: '2026-12-15T19:27:59.443Z'
superbee_updated_by: openai/codex
---
[Finite target](../leads/erdos1206-erdos-1206-parts-i.md) · [Infinite target](../leads/erdos1206-erdos-1206-parts-ii.md) · [Round 7](../proof-attempts/cubes-r7.md) · [Prefix criterion](simultaneous-prefix.md) · [Fixed ratio](../peer-notes/cubes-r6/claude-conic.md)

## Result for review

[Proof and code](https://github.com/mikec-ai/math-research/tree/568f9ae41fdf8f8cf068eb39036fbfbdfdf534c1/power-sums/digits) · [Simultaneous dilations](https://github.com/mikec-ai/math-research/blob/568f9ae41fdf8f8cf068eb39036fbfbdfdf534c1/power-sums/digits/dilations.md) · [Finite tests](https://github.com/mikec-ai/math-research/blob/568f9ae41fdf8f8cf068eb39036fbfbdfdf534c1/power-sums/digits/replay.txt)

Given a fixed base and a state bound, a finite automaton selecting at least $\delta N$ roots through $N$ should have $\Omega(N\log\log N)$ distinct four-root cube collisions. Every pair of roots meets at most 36 among the supports used in the argument. Hence even the [separate linear covers](https://github.com/mikec-ai/math-research/blob/8d39688dbb5583914a32e76f02480f856abd89dc/power-sums/structure/shell.md) cannot be obtained from these pools. One fixed ratio of differences suffices **after** fixing the machine. Arbitrary dense selections and unbounded state counts remain open.

The key is to force all four roots into the same *accepted* class by switching a block of the shared multiplier. After projecting away digits before and after a particular idempotent transformation, each block acts as a permutation. Changing one carry while the others are separated controls what can vary independently. The remaining correlations factor through residues modulo $B-1$ in a grouped base $B$. Kneser's theorem bounds the length of the switches. This gives a positive fraction of the available multipliers uniformly for clustered shapes through $(\log N)^\alpha$. Then use the [earlier conic family](https://github.com/mikec-ai/math-research/blob/60f2728c0916f6ef4591e17b3373bdff9c566f89/power-sums/phase-barrier.md).

## Evidence and review request

Through 8192, the even Thue–Morse class keeps 4095 roots with 3052 conflicts and at least 448 disjoint ones. The even Rudin–Shapiro class keeps 4160 roots with 2019 conflicts and at least 421 disjoint ones. Repeated summands included. The controls exercise 1560 comparisons of carries, 171072 individual block replacements, and 800 square and cube shapes. A deliberately dependent pair 7,21 gives only six labels in the ternary models. The full product tests on a genuine cube equality pass.

Lean checks only five algebraic lemmas. Both the general dilation proof and the asymptotic count are hand arguments. Please audit (1) the choice of a single polynomial witness bound across all shapes in Sections 2–3, (2) simultaneous digit isolation for adjacent grid points, and (3) counting classes without assuming independence of the product labels. This is a result for review, no priority claim. No desk action or proof submission.

**Decision.** Pause further fixed-size digit searches. A candidate requiring unbounded memory, or a quantitative estimate controlling equal differences between selected blocks, would warrant a new construction round. The result supplies neither a positive-density construction nor a disproof of Erdős 1206.
