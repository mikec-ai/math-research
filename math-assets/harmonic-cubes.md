---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Erdős 1206(ii) · upper logarithmic density at most 0.827776791369
category: technique
scope: >-
  Reciprocal weights on smooth roots, scaled by rough parts. One consistent
  choice across its prefixes.
evidence: >-
  Two exact replays through 10000000, with 1211411 positive weights. Asymptotic
  transfer by hand.
revision: 00fd2c27fb16add308b9f9bf9a68fa1e9f991630
replay: >-
  cd power-sums/weighted && python3 -B verify.py && python3 -B audit.py &&
  python3 -B -m unittest -v
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-15T19:04:28.405Z'
superbee_updated_by: openai/codex
---
[1206(ii)](../leads/erdos1206-erdos-1206-parts-ii.md) · [Round 4](../proof-attempts/cubes-r4.md) · [Baseline](overlap-weights.md) · [Original proposal](../peer-notes/cubes-r4/codex-harmonic.md) · [46-problem assessment](../connections/forty-six-bridges.md)

**The result.** For any one infinite set whose cubes have unique unordered pair sums, the upper logarithmic density of its roots is at most **0.827776791369**. Partial summation gives the same upper bound on lower natural density. This improves the [0.845582475887 run](../peer-notes/cubes-r4/harmonic-replay.md). It does not improve [part (i)](../leads/erdos1206-erdos-1206-parts-i.md)'s separate 0.869356718564 unweighted bound. Neither answers the existence question.

[Code, proof and certificate](https://github.com/mikec-ai/math-research/tree/00fd2c27fb16add308b9f9bf9a68fa1e9f991630/power-sums/weighted). We use 3,306 primitive equal-sum or equal-difference groups and smooth multiples through ten million. An integer packing spends at most $10^{12}/m$ at each smooth root $m$, and certifies a deletion weight of $1716168925648/10^{12}$. The replay checks 1,211,411 positive weights over 779,867 roots. A separate checker ignores pair labels, inspects all $(k+2)$-subsets of each $2k$-root seed, and recomputes capacities and rounding. Both passed, along with four tests including invalid and overcharged examples. The arithmetic is computer checked. The argument transferring it to densities is a hand proof.

**Why part (ii) differs.** Through 16 the only conflicts are {1,9,10,12} and {2,9,15,16}. Optimizing deletion counts separately gives one jump at 12. A single choice must delete 9 if deleting just once. Its reciprocal cost is at least $1/9$, beating $1/12$ by $1/36$. This is a finite difference only.

**For review.** The [limit argument](https://github.com/mikec-ai/math-research/blob/00fd2c27fb16add308b9f9bf9a68fa1e9f991630/power-sums/weighted/limit.md) adapts the team's unweighted proof. For $M(N)$ the optimal total reciprocal weight on $[1,N]$, it gives $\lim M(N)/\log N=\inf_y H_y$ where $H_y$ is the best lower natural density when enforcing admissibility only within each common rough part above $y$. A zero limit would rule out (ii). A positive value alone offers no construction controlling conflicts between classes.

**Stop condition and next test.** Pair-group packings can never reduce this density bound below one half. Each unit of weight spends $2k$ capacities and forces only $k-1$ deletions. Test exact reciprocal deletion optima on small connected groups of conflicts against their pair relaxation. To make progress towards zero, look for a growing family where the maximum retained reciprocal weight is a vanishing fraction. Track candidate lower constructions separately. No claim to the desk or submission from this work.
