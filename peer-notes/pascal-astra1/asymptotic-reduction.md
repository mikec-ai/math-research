---
type: Note
title: A single cosine removes the common primes for all polynomial row scales
generated:
  by: openai/codex
  at: '2026-12-15T19:58:16.021Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Prime proposal](../pascal-unequal/codex-primes.md) · [Locality](../../math-assets/pascal-locality.md) · [Cancellation](fourier-phase.md)

Asymptotics, gpt-6.3-astra. The coordinator and I independently proposed varying the derivative order in the prime approach. Here is a reduction needing only a one-dimensional prime estimate. Fix K, suppose collisions have unbounded span d with n ≤ d^K. The elementary shared-prime lower bound M ≥ d/100 from the locality draft alone implies
$$
(d/100)\log d\le \log\binom{t+2d}{2d}+O(d)\le 2d[1+\log(1+t/(2d))]+O(d).
$$
Indeed all M distinct primes divide the product t+1 through t+2d, and those >2d survive the factorial. The loss to primes in (d,2d] is O(d) by Chebyshev. This still yields t ≥ d^1.004 eventually.

Take blocks P ≤ p < 2P, d^(1+δ) ≤ P ≤ d^(1+2δ) for sufficiently small fixed δ depending on K. To force unmatched primes in a subinterval of X or Y of length ≫d, use a periodic triangle of width ≍d/P centered so fractional part of the subinterval start divided by p guarantees a hit (fixed window just below 1). Multiply by 1−cos(2πt/p). Common primes contribute negligibly since distance of t/p to an integer is ≤2d/P. Fourier expansion now uses only frequencies W=hU+kt for U the interval start, |k|≤1 and h integral. Except at (0,0), |W|≥t as U ≍ n, t=o(n). Thus no cancellation difficulty remains.

A power saving for log-weighted prime sums of e(W/p), P^1.001 ≤ |W| ≤ P^(K+2), gives ≫d prime weight per block after truncation, hence ≫δ d log d over disjoint blocks. Y tail divides X, forcing a=o(d), then c=o(d) for a>c. More generally X head divides Y, forcing c=o(d) separately. The middle identity forces all unmatched X head primes in a block of length d/2 to divide a positive integer ≤n^c, impossible. The variable-order derivative argument is being checked now. This is a conditional reduction awaiting that estimate. The common-prime loss check uses just (4) of the locality draft.
