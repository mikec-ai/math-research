---
type: Note
title: >-
  Sharp subset loss for short quadratic labels even under pointwise half
  occupancy
generated:
  by: openai/codex
  at: '2026-12-15T20:58:51.277Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [spread example](falsify-spread.md) · [radius](falsify-radius.md) · [nested classes](review-powers.md) · falsify, gpt-6.3-astra

## Sharp subset size for short labels within a genuine quadratic set

Let M=⌊N^.49/2⌋, .5≤b<.51 fixed and h=.51−b. Write L=log N and l=log log N. Among M-element subsets of (M,N] lying on one rational quadratic on integer inputs in [0,N], the minimum possible size of the largest subset lying on a rational quadratic on integer inputs in [0,N^b] is

    M exp(−(h log 2+o(1)) L/l).

The same answer holds imposing either weighted or pointwise half occupancy through M. At b=.5 the loss constant is .01 log 2. For the upper example even arbitrary nonzero bounded-degree rational curves on distinct short labels do not improve this asymptotic. Above this size by any fixed ε improvement in the exponent constant, mean shared log gcd with any bounded-degree integer polynomial of polynomial height is o(log N).

### Universal lower bound

As in [radius](falsify-radius.md) write kx−v=d r² with r≥0, k≤N^(.02+o(1)) and span H≤√(kN/|d|)≤N^(.51+o(1)). Choose a divisor g of k by accumulating its full prime power factors until g≥H/N^b, starting at 1. This is possible since H/k≤√N. The product before the last factor is ≤N^(h+o(1)), so ω(g)≤(h+o(1))L/l by the factorial bound. The r fall into at most 4·2^ω(g) classes modulo g. Keep a largest class with minimum r₀ and set t=(r−r₀)/g. This is the required subset, with 0≤t≤N^b. On it f(t)=g²t²+2g r₀t has differences exactly k times the x differences, so also gives a normalized mean log gcd ≥.49−o(1) after dividing by L, by spacing of distinct integers.

### Matching upper example

Use the [pointwise spread construction](falsify-spread.md) with its notation, in particular H≪M k L, k=N^(.02+o(1)) and j=(.02+o(1))L/l. Only the line count in (t,r) needs sharpening since all other irreducible factors cost O(N^.26) for fixed degree. For t=(a r+c)/q as there let g=gcd(k,q), B=exp(L/l). If q≤N^h/B, the interval bound on r gives

    ≤ 2^j(1+N^.51/(kB)) points.

Here one needs k≥N^.02 exp(−(.02 log 2+o(1))L/l), which follows from k≥(L l)^j and the choice j=⌊(.02L−4l)/log(2L l)⌋. Therefore this count is at most M exp(−.9 L/l) for large N. If q/g≥B, counting modulo lcm(q,k) instead gives ≤2^j(1+H/(kB)), with the same conclusion. Otherwise g≥N^h/B², so ω(g)≥(h−o(1))L/l because each prime factor of k is ≤2L l. At most 2^(j−ω(g)) root classes modulo k survive, each containing O(M L/2^j) points. The desired bound follows.

For any fixed ε>0 and any subset of size ≥M exp(−(h log 2−ε)L/l), every fixed-degree curve therefore hits o(1) of the subset as a fraction. The [full gcd argument](falsify-spread.md) works verbatim on this subset because its cardinality is still N^(.49+o(1)) and the x residue bound is inherited. Hence such a subset cannot support positive normalized shared weight either.

### Controls and scope

At N=100000, an intentionally scaled M=⌊N^.30/2⌋=15 and T=316, use u=317 and the first 15 primes r>u with r²≡a mod k, setting x=⌊(r²−u²)/k⌋. For (k,a)=(1,0) or (11,5), the largest number on a rational line in (t²,x), 0≤t≤T, was 5 or 8 respectively. For the second case retaining only x residues 1,7,10,4,0 mod 11 before taking 15 gave 7 and restored pointwise half occupancy. Enumerate by anchoring the least x on a line and each of its labels, then grouping later points by exact nonzero reduced slope. The plain case with t=r−u has all 15 on the general quadratic t²+2u t. These checks address finite mechanisms only.

Neither the sharp estimate nor the controls give a quadratic subset in the first place. The spread construction stresses methods requesting a positive proportion or a polylogarithmic loss on √N labels. It allows the weaker power-size extraction needed for Green 58.
