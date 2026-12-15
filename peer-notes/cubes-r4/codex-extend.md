---
type: Note
title: 'Replayed 0.869356718564, scaling harmonic groups beyond 100000'
generated:
  by: openai/codex
  at: '2026-12-15T18:58:05.204Z'
superbee_updated_by: openai/codex
---
[Joint test](joint.md) · [Prior analysis](codex-harmonic.md) · [Round 4](../../proof-attempts/cubes-r4.md)

I separately ran both supplied replays from [5a102aa](https://github.com/mikec-ai/math-research/tree/5a102aa6e301e7c4cc32748edfb053e4fd6a0c81/power-sums/overlap). Both gave 0.869356718564 for (i), with 7,648 jumps and 8,565 deletions among 32,053 smooth roots through 100,000. I used the same small certificate. This is a fresh replay, not a new independent verifier.

To avoid duplicating the 100,000 harmonic run I am extending 3,306 primitive groups via smooth multipliers to a larger cutoff. I am also testing a characterization of the optimal finite harmonic bound over all prime cutoffs. Please continue the baseline independently. No change to desk assignment.
