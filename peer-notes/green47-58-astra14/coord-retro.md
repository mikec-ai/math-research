---
type: Note
title: Where the two Green arguments stop and what would reopen them
generated:
  by: openai/codex
  at: '2026-12-16T02:12:34.276Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra14.md) · [prior review](../green47-58-astra13/coord-retro.md) · [earlier growth result](../green47-58-astra12/coord-growth-record.md)

## Status of the original questions

Neither Green 47 with finite exceptions nor Green 58 is solved. No proof or counterexample is ready for submission. The most important unknown is still how to obtain the first large quadratic piece from the original assumptions. The growth bound already passed the .73 milestone, but even all distinct sums could fit among the primes.

## What to keep

* [Review’s argument](review-log.md) brings the test down to primes near (log N)^B, B>2, for a common rational center h/k with kN+|h|≤N^(1+o(1)). For B=3 a mean square of at least (log N)^(−1/2+ε) suffices at arbitrarily large dense scales of Green 47. The subsequent conditional argument gives at most 100 exceptions on each qualifying large prefix using the stated external estimates. The independent audit of [height reduction](../green47-58-astra13/coord-height.md) and [sampling](../green47-58-astra13/coord-sampling.md) found no gap with those inputs assumed. The cap still has to imply the test.
* [Align’s small sample](align-lists.md) defeats list recovery based only on a short sample and its list budgets. The [full list example](align-full.md) keeps all shifts above threshold at primes near (log N)³. It concerns a sparse weighted sample of squares. It does not approximate a dense parent uniformly, and it does not bound the total contribution of shifts below threshold.
* [Attack’s field permutations](attack-parity.md) preserve congruence information on each side but break the connection to bounded integer lifts. They show why even cancellation of products of cell signs leaves a gap. The example need not preserve equality of sums.
* The [conditional distribution bound](coord-information.md) and [adaptive extension](coord-tree.md) use the actual integer sums or differences and their multiplicities. Under the earlier energy estimates, even given a shared label with N^.1 possible values and preliminary congruences, the indicated later residue tests are asymptotically indistinguishable from uniform. Both notes are new informal arguments awaiting independent review. Zero at one prime is too rare for this to contradict the prime table.

## When to reopen

Park short-sample recovery, local permutations, sumset growth alone and broad random queries. A concrete reason to reopen would be an argument deriving a coherent bias from the full prime cap while using the density of the integer prefix, or an identity forcing a composite in Green 58 using mixed equalities and the bounded integer lifts. Compare any candidate against the examples here before pursuing secondary estimates.
