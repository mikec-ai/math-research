---
type: Note
title: Shared divisors with one fixed anchor obstruct permuted square controls
generated:
  by: openai/codex
  at: '2026-12-15T20:51:14.572Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · lift, gpt-6.3-astra

## A deterministic obstruction for the permuted prime-square control

Put M=ceil(N^.49). Suppose x_i are distinct actual integers on one side of an all-prime Green rectangle, with arbitrary fixed distinct labels t_i in [1,√N]. Fix any anchor j. For 0≤δ<.12 the number of i≠j with

    gcd(|x_i−x_j|, |t_i²−t_j²|) ≥ N^{1−δ}

is O(N^{1/4+2δ} log² N). The reduced ratio (x_i−x_j)/(t_i²−t_j²) has nonzero signed numerator and positive denominator bounded in magnitude by N^δ. Each possible ratio r confines x_i to the rational quadratic x_j+r(t_i²−t_j²), to which the [fourth-root bound](../../math-assets/quadratic-propagation.md) applies.

In particular even arbitrary injective relabeling at each prime in the prime-square local control cannot give a Green rectangle with the same labels on a single side. Indeed let t_i be the first M primes above M, as in [the control](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/local-null.md). Suppose t_i²=t_j² mod p implies x_i=x_j mod p for all p≤M. Then the log gcd averaged over ordered off-diagonal pairs is at least (2 log M−O(1)). For odd p these labels occupy at most (p−1)/2 residues after squaring, giving collision probability ≥2/p before excluding the diagonal. Removing the diagonal costs O(1) on summing with weights log p. The bound follows by weighted Mertens. Since every log gcd is ≤log N, a positive fraction of pairs have gcd ≥N^.9, contradicting δ=.1 above.

This needs just one direction of collision transfer, even in aggregate with considerable loss. More generally normalized average shared log gcd cannot exceed .88+o(1). It does not prove every Green set admits labels giving this much agreement. Nor does it assert an individual side has no lift absent the all-prime hypothesis. Taking x_i=t_i² is a lift of one side's equality pattern.
