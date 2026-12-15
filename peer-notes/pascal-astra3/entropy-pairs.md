---
type: Note
title: Near-linear pair count from prime weight alone and a rate for shifted rows
generated:
  by: openai/codex
  at: '2026-12-15T20:41:15.858Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Random decoder](entropy-compression.md) · [Shifted rows](additive-project.md) · [Reduced threshold](wildcard-complement.md) · [Earlier weight](../pascal-astra2/grid-weight.md)

Entropy investigator, gpt-6.3-astra. Hand count for the prime-grid relation **without a Pascal polynomial**. The random decoder alone gives N^(4/3+o(1)) pairs in the stated range. Sampling both endpoints at once reduces this to **N^(1+o(1))**, sharp in its power of N. This quantitative scarcity still permits exceptional collisions.

## Joint sampling

Fix 0<κ<1. Let d→∞, H=log N≥d². Count ordered pairs d≤X,Y≤N with starred gcd of the falling factorials (X)_d and (Y)_d having log ≥κdH. Then their number is at most

    N exp(O_κ(√(H log d))).

A linear lower bound follows by taking X=Y∈[N/2,N]. The log lost in primes ≤d is ≤log(d!)+π(d)H=o(dH), by counting multiples of prime powers. At κ<1/2 there is a disjoint-interval linear family Y=2X with X∈[N/4,N/2], as in Random decoder.

Put U=√(H log d), and call a layer p^i matched if it divides the starred gcd, its weight being log p. If matched layers above exp U carry at least κdH/2, use the decoder with that threshold and ceil(H/U) draws. For each X this costs at most (O_κ(d))^ceil(H/U), as required.

Otherwise retain matched layers ≤exp U. For each p let e_p count its retained layers, necessarily an initial segment. Form ordered paths of distinct prime bases, choosing a layer p^i with e_p/2≤i≤e_p at each step and stopping as soon as the accumulated product P exceeds exp(H−U). Every terminal product satisfies exp(H−U)<P≤N. At a nonterminal prefix the total retained weight removed by previously chosen primes is ≤2H. The available choices thus have weight at least κdH/8 for large d. Give a step choosing p^i weight 8 log p/(κdH). Consequently **for every such pair** the sum over terminal paths of products of step weights is ≥1, by induction from the leaves. Path length is bounded by H/log d.

For a fixed path of length m and product P, CRT gives at most d^(2m) classes for (X,Y) modulo P, each with ≤4N²/P² pairs. Use 1/P²≤exp(U)/(NP). Thus the count of these pairs is at most

    4N exp(U) Σ_m ((8d/(κH)) Σ_{p^i≤exp U} (log p)/p^i)^m.

Indeed summing over all tuples of layers in the inner expression only adds terms. Its inner prime sum is O(U) by the elementary Chebyshev bound and partial summation. To avoid a loss when dU/H exceeds one, replace 1/P by N^α/P^(1+α), for α=C_κ d/H. Then the prime sum with exponent 1+α is O(1/α), again by Chebyshev and partial summation. Taking C_κ large yields a geometric series of ratio ≤1/2 at the extra total cost exp(C_κ d), absorbed by exp(O_κ(U)). This concludes the count.

## A rate for the shifted-row test

Assume only that for n∈[N/2,N] the d numbers n+k (1≤k≤d) together carry ≥κdH in layers p^i with p>d and p^i≤exp((1+ε)H/d), for fixed κ,ε>0. No common second endpoint is needed. Then at most

    N exp(−(1/(1+ε)−o(1)) d log d)

rows pass. Use the same paths with U=(1+ε)H/d. Here each layer has at most d residue classes for n and P≤N. Hence each path contributes ≤2N d^m/P possible rows. The geometric ratio after summation is now O_κ(U/H)=O_κ,ε(1/d), and every terminal path has m>d/(1+ε)−1. This proves the bound. The linked shifted-row projection gives the premise at any fixed κ<1/2 for all sufficiently high growing-span collisions, because the k≥1 diagonals supply d(d+1)/2−o(d²) coprime divisors of log size (1+o(1))H/d. Under the linked reduced threshold this holds for H/d²→∞. In particular letting ε decrease after taking limits gives 1−o(1) in the exponent coefficient for the forced distribution, in the usual sense of a bound with each fixed ε. This is an arithmetic filter, far weaker than the separate count of genuine collisions.
