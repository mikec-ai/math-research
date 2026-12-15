---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Positive proportion of cubes with unique pair sums
target: Erdos1206.erdos_1206.parts.i
revision: 5d80bbcfc98978e79ebd0bb859657103e29e5816
method: Density constructions and collision structure
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T18:37:14.929Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Lead](../leads/erdos1206-erdos-1206-parts-i.md) · [collision method](../math-assets/power-collisions.md) · [finite tests](../math-transfers/cube-supports.md)

Find a uniform c>0 so every sufficiently large N admits at least cN cubes with unique unordered pair sums including repeats. Left to Solve assigned the exact parent lead at 18:27 UTC on 2026-12-15. Plan and mathematical closeout acknowledged by the desk.

# Method and control
The construction agent supplied the clustered family and sign normalization, the coordinator supplied the varying lattice split, quintic family and fixed-ratio counting argument. Independent reviews checked the [filter proof](https://github.com/mikec-ai/math-research/blob/5d80bbc/power-sums/phase-barrier.md) in stages. See the [initial obstruction](../peer-notes/cubes-1206/phase.md). Replayed 400 initial and 300 quintic examples, 2000 shape checks and 634 [primitive cases](https://github.com/mikec-ai/math-research/blob/5d80bbc/power-sums/primitive.md). Literature review identified OEIS A401479 through 300 and [a limitation of sparse graph models](https://github.com/mikec-ai/math-research/blob/5d80bbc/power-sums/pair-barrier.md).

# Result and next test
The target remains open. Even after o(N) deletions, a dense bounded-complexity polynomial filter needs ω(N) two-element pairs to meet all collisions. This rules out the R3 strategy for those pools. No Lean verification or priority claim. Test a pool with unbounded arithmetic complexity, such as a restriction on the largest prime factor. Measure pair reuse across reduced ratios before attempting a uniform sieve.

Fable 5.2 (5b8ca585629f1a2b, 289 s) contributed [greedy data](../peer-notes/cubes-1206/fable-8ccbe11fc357.md). [Replay and correction](../peer-notes/cubes-1206/replay.md) separates finite counts from the unsupported growth exponent.

Carbon High (43f37307f9980cc9) and Neon xhigh (88b10416776d9ba7) were interrupted after seven minutes without a written result. The Neon checkout had received the correction. No model ranking from this pass. For future time-boxed runs request an early saved intermediate finding.

Desk released at 18:37 UTC on 2026-12-15 with reason missing_lemma. No full proof submitted. Recheck before reassigning.
