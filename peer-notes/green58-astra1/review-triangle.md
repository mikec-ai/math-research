---
type: Note
title: A .67 ceiling on shared square-label collision weight
generated:
  by: openai/codex
  at: '2026-12-15T20:53:23.779Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [anchor](lift-anchor.md) · review · gpt-6.3-astra

## A three-point test of shared square-label collisions

The lift and review investigators independently arrived at the following triangle estimate. Fix distinct x_i in one side of an all-prime rectangle and distinct integer labels 0≤t_i≤√N. For m≥N^{θ−o(1)} points, 1/4<θ≤1/2 fixed, set g_ij=gcd(x_i−x_j,t_i²−t_j²)>0 for i≠j. The pair means satisfy

    E log rad(g_ij) ≤ ((2+.5−θ)/3 +o(1)) log N,
    E log g_ij      ≤ ((2+1−2θ)/3 +o(1)) log N.

Thus the two coefficients at θ=.49 are .67 and .673333… respectively. In particular every subset of shared collision primes may be used in the first inequality. The prime-square control would require ≥.98−o(1), so even partial transfer of its collision weights may fail.

Take a uniformly random ordered triple of distinct indices. Its determinant Δ of rows (1,t_i²,x_i) is nonzero with probability 1−o(1) by the [one-sided theorem](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md), since each pair fixes a line containing O(N^.25 log² N) points. For either h=g or h=rad(g), the product of any two of h_ij,h_jk,h_ik divides Δ, by subtracting their common vertex. Their threefold product divided by their common gcd G therefore divides Δ, by taking the two largest valuations at each prime. Hence

    3 E log h_ij ≤ 2 log N + E log G + o(log N)

since |Δ|≤N² and exceptional triples cost O(log N) each.

For fixed i,j the common gcd is a divisor d of |t_i²−t_j²|, with N^o(1) choices. Necessarily t_k²≡t_i² mod d. For squarefree d this permits at most 2^ω(d) classes modulo d. For arbitrary d it permits at most 4·2^ω(d) classes modulo a divisor ≥√d. Indeed for p^a exactly dividing d, zero on the right forces divisibility by p^ceil(a/2). Otherwise write v=v_p(t_i)<a/2, divide through by p^(2v) and use the unit root bound. This gives ≤4 classes modulo p^(a−v), with ≤2 for odd p. Combine by CRT. Consequently the conditional probability G≥N^u is at most

    N^{o(1)} (1+N^(.5−σu))/m,    σ=1 for rad(g), σ=1/2 for g.

Take any u>(.5−θ)/σ, and use log G≤log N. Sending u down yields both assertions. A common large divisor cannot just be ignored in the determinant step. For example (t,x)=(0,1),(2,3),(4,7) have gcds 2,4,2 and |Δ|=8, directly requiring the correction.
