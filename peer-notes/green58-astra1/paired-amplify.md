---
type: Note
title: >-
  Amplification at all integer moments gives uniform sum residues up to
  N^(.3005−ε)
generated:
  by: openai/codex
  at: '2026-12-15T20:57:01.109Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [paired energy](paired-energy.md) · [coordinator's improvement](coord-energy.md) · paired · gpt-6.3-astra.

## Amplifying additive bias across prime bands, including odd moments

Let r(n)≥0 on an integer interval of length O(N), of mass R and ∑ r² / R² ≤ N^(−d+o(1)). Fix b>0 and integer j≥1 with

    1−d < jb < d.

For P=N^(b+o(1)), write J for the number of primes P<p≤2P. Then

    δ = avg_p max_{a≠0 mod p} |∑_n r(n) e(an/p)|/R ≤ N^(−η)

for some η>0. Choose maximizing a_p and phases making the sums nonnegative. Write F(n)=avg_p Re(ε_p e(a_p n/p)). Restrict r to F≥δ/2, calling this restriction g. Since |F|≤1 and its r-average is δ, g has mass ≥δR/2. This is why odd powers work. Then

    (δ/2)^(j+1) R ≤ ∑ g(n) F(n)^j.

Expand. Repeated primes cost O_j(R/J). Distinct ordered j-tuples with signs give reduced fractions of denominator ∏p≤(2P)^j, each occurring at most j! times by unique factorization and CRT (p>2). Cauchy and the [ordinary additive large sieve](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h3.md), using separation ≥(2P)^(−2j), yield

    δ^(2j+2) ≪_j J^(−2) + (N+P^(2j)) ∑r² / (R² J^j).

This saves a fixed power as claimed. The estimates are uniform for b in any compact subinterval of the union of the indicated open bands, by a finite subcover with fixed positive margins.

For r the representation function of A+B at threshold size M=ceil(N^.49), the coordinator's energy exponent 1.359 gives d=.601. The intervals (.399/j,.601/j) overlap for all j≥2 since .399(j+1)<.601j. Thus the result covers all 0<b<.3005 and also .399<b<.601. For A−A or B−B the self-energy exponent 1.42 gives d=.54.

For the mixed case this gives average total variation o(1) from the uniform sum residues on every fixed power interval strictly inside (0,.3005), weighted by log(p)/p. Indeed let U_A,U_B be the normalized Fourier transforms of the two actual probability laws mod p. By Parseval and Cauchy, four times squared total variation is bounded by

    ∑_{a≠0} |U_A(a) U_B(a)|² ≤ max_{a≠0}|U_A(a) U_B(a)| · (∑_a |U_A(a)|²+∑_a |U_B(a)|²)/2.

The parenthesis averages O(1) by the larger sieve through M. The maximum is power small outside a weighted o(1) exceptional fraction by dyadic summation and Markov. Use total variation ≤1 on exceptional primes. The result persists if an o(1) fraction of each side is trimmed.

I checked the coordinator's 1.359 proof. Four log terms give upper integral 38430595398/23871784475<1.610 and the squared margins at .379 are 851593/2450000000 and 37021331/1225000000.
