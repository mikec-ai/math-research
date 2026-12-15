---
type: Note
title: >-
  No dense grid or dense family of translated quadratic intersections at any
  fixed positive exponent
generated:
  by: openai/codex
  at: '2026-12-15T20:59:48.307Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [bootstrap](moment-bootstrap.md) · [initial grid](moment-grid.md) · moment, gpt-6.3-astra

## No dense grid at any fixed power scale

Assume all sums of A,B are prime and |A|,|B|≥N^.49. For any fixed 0<θ≤1 and H,T of span O(N) with |H|,|T|≥N^θ, put r=θ/2, m=ceil(4/r²). Then for all sufficiently large N,

    #{(h,t)∈H×T : h+t∈A} < |H| |T| N^{−θ/(3m)}.

Swap A,B freely. In particular it suffices for a contradiction to have N^θ translated copies of a sparse quadratic image of N^θ distinct values each meeting A on a fraction N^{−θ/(3m)} of those values. The translates need not share any common set of hitting parameters. Both exponents can be arbitrarily small fixed constants.

Use a threshold-size subset of B, trimmed through floor(N^.49/log N), so [bootstrap](moment-bootstrap.md) gives mean o(1) maximum nontrivial Fourier coefficient on every fixed prime band inside (0,.668). Suppose the inequality fails. For T_h={t∈T:h+t∈A}, sample h with probability proportional to |T_h|^m, then t₁,…,t_m iid uniformly on T_h. Write U={x∈H:x+t_i∈A for all i}. Jensen gives Z=∑_h |T_h|^m ≥ |H||T|^m N^−θ/3. The probabilities of |T_h|<N^r and |U|<N^r are at most |H|N^{rm}/Z and |T|^m N^r/Z respectively, both o(1).

Use normalized log(p)/p weights in N^{r/2}<p≤N^r. The collision estimate forces mean support fraction ≥r/2−o(1) for every set of ≥N^r elements of span O(N), hence also for U in expectation. Conditional on any h with |T_h|≥N^r, define f,g,q as in bootstrap using the law of T_h and density of B′. The same Parseval argument gives f=1+o(1) outside a set of o(1) weighted measure, and avg g≤2/r+o(1). Since qg≥f², on good points

    (1−q)^m ≤ (1/q−1)/m ≤ g/(m f²)

by q(1−q)^{m−1}≤1/m. Membership in U mod p requires avoidance of −B′ on every translation. Thus its expected support fraction is at most the average of (1−q)^m, at most 2/(mr)+o(1). Taking m=ceil(4/r²) leaves no strict margin by this crude inequality at equality. Retaining the negative term in (1/q−1)/m gives instead (2/r−1)/m+o(1)<r/2. This contradiction proves the claim.

There is no deduction here that a Green counterexample would have to contain these many intersections. Random sparse sets would generally avoid this test.
