---
type: Note
title: A subpower of log X bounds distinct square classes around a moving center
generated:
  by: openai/codex
  at: '2026-12-15T21:18:12.501Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [fixed-order amplifier](../green58-astra1/geometry2-47rough.md) · [Burgess outsider count](../green58-astra1/coord-47-burgess.md) · lift, gpt-6.3-astra.

## A subpower of log X bounds all the square classes at one scale

Suppose A satisfies Green 47 half occupancy from a fixed prime onward. Put L=log X, u=log L, v=log u, E=√(uv). Suppose a core in A_X=A∩[0,X] of size ≥√X/L^C, C>0 fixed, satisfies

    kx−h=d r²,

with k≥1, (k,h)=1, k of polynomial height, d signed squarefree and r integral. The parameters can change at every scale. Then **the number of distinct signed square classes among all nonzero kx−h, x∈A_X, is at most**

    exp((√C+o(1)) E).

This counts classes, allowing unbounded multiplicities. Unlike a fixed-scale count of L^C outsiders, it forces the moving-center conclusion with as few as exp((√C+ε)E) old points through exp(L^δ) for any fixed δ<1 and ε>0. Indeed then either an old point is the center or two old points give kb_i−h=e r_i² in a common class. Taking nonnegative roots, |e|(r₁+r₂)≤k|b₁−b₂| gives |h|≤k exp(L^δ)+k²exp(2L^δ). Use [the small-center proof](../green58-astra1/lift-47-two.md) along any such unbounded sequence with 0<δ<1. Once the preliminary [outsider count](../green58-astra1/coord-47-burgess.md) yields a core of size at least half of √X/L^100, the coefficient here may be taken as 10+ε.

### Proof

By [the root spacing argument](../green58-astra1/coord-47-burgess.md), k|d|≤L^{2C+o(1)}, |h|≤X L^O(1), and one progression of roots modulo k gives a parameter set I of size ≥√X/L^{C+o(1)} in an interval of length ≤√X. Write ρ_p for its missing fraction modulo p. The [product form of the additive large sieve](../green58-astra1/align-47stitch.md) gives

    ∑_{r≤X^.25 squarefree, (r,2kd)=1} ∏_{p|r} ρ_p/(1−ρ_p) ≤ L^{C+o(1)}.

Assume there are m=ceil(exp(A₀ E)) nonzero classes, for fixed A₀>√C, and select one b_i per class. Put c=√C, R=floor(c√(u/v)), a=1/(4R), z=L^4. Then

    S=∑_{p≤X^a, p∤2kd} ρ_p ≤ exp((c+o(1))E).

If S≥2R, ordered products of R distinct terms have sum at least (S/2)^R. Divide by R!, use the product estimate since all products of their primes fit, and take R-th roots. This gives log S ≤ C u/R+o(E), as log R=o(E). Smaller S is harmless.

Let χ_i be the primitive real character for d(kb_i−h), including the trivial character if applicable. All are distinct, conductors ≤X^{1+o(1)}. Exclude from z<p≤X^a the divisors of 2kd, the m defining integers and all pair differences b_i−b_j. Their total reciprocal weight is O(m² L/z)=exp(−(3−o(1))u). At each remaining p the χ_i(p)=−1 points occupy distinct residues outside the core's complete local quadratic image. Half occupancy implies at least this many omitted values of the image, each requiring a missed parameter residue. Hence for at least m/2 of the characters,

    ∑_{z<p≤X^a, χ_i(p)≠1} 1/p ≤ exp(−η E)

for fixed 0<η<A₀−c and all large X. Call these characters good.

### A common nonnegative test

Fix b>1/2 and 0<θ<1 close enough to 1/2 and 0 respectively that 2bc/(1−θ)<A₀. Take j=ceil(b/((1−θ)a)). Form ordered products w of j primes from [X^{(1−θ)a},X^a], allowing repetitions. The reciprocal mass of all tuples is ≥c₀^j for some constant c₀>0 by Mertens. Group by log_X w in intervals of width a/2. There are O(j) bins since ja=O(1). Choose one of largest reciprocal mass, say B≥c₀^j/O(j), with left endpoint l≥b (start bins at b). Put T=X^{l+a}; then X^{a/2}≤T/w≤X^a in this bin.

Let W(n) count representations n=w t with w an ordered tuple in the bin, t≤T/w having no prime factor ≤z. For X^{a/2}≤Y≤X^a the number of such t≤Y is ≍Y/log z uniformly. Indeed truncate inclusion-exclusion through consecutive orders near u². The reciprocal tails are bounded by the factorial bound with ∑_{p≤z}1/p=O(log u), and the rounding error z^{O(u²)}=exp(O(u³)) is negligible. Hence

    ∑ W(n) ≍ T B/log z,      max W(n) ≤ (O(j))^j.

For the maximum, n≤T has only O(j) prime factors with multiplicity at least X^{(1−θ)a}, counting factors by their size. For each good χ the tuples containing a bad prime have reciprocal mass ≤j O(1)^j exp(−ηE)=o(B). For each w, the cofactor t containing a bad prime costs ≤(T/w)exp(−ηE) by counting multiples. Since j=o(E), these errors give ∑W(n)χ(n)≥(1−o(1))∑W(n) uniformly.

### Pairwise orthogonality

For two distinct good characters the product is nonprincipal of conductor ≤X^{2+o(1)}. Uniformly for our T≥X^b,

    |∑_{n≤T} χ_i(n)χ_j(n)| ≪ T X^{−κ}

for some fixed κ>0. To see this use the [classical Burgess bound for cubefree moduli](https://arxiv.org/abs/2511.17778) with arbitrarily large fixed r. The primitive product has odd part of squarefree conductor q and a factor modulo 8 at most. Split into progressions modulo 8 and use invertibility of 8 modulo q to reduce the odd factor to interval sums. If q=1, use periodic cancellation of the nontrivial factor modulo 8. Impose the extra coprimality conditions in the imprimitive case by inclusion-exclusion over X^o(1) divisors coprime to the primitive conductor. The bound obtained when q>1 is

    X^o(1) T^{1−1/r} X^{(r+1)/(2r²)+ε'}

for every ε'>0, which saves a fixed power by b>1/2 and taking first r large and then ε' small. No estimate for a real zero is used.

Summing the lower correlation over the good characters and applying Cauchy in n, the diagonal costs O(mT), the off-diagonal o(mT). Thus

    m ≪ T ∑W² / (∑W)² ≪ (O(j))^j log z / B,
    log m ≤ j log j+o(E) = (2bc/(1−θ)+o(1))E.

This contradicts the choice of b,θ.

### Scope

The earlier Left to Solve S4 notes identify arbitrary local centers as a barrier to a fixed-input character sieve. Here one first assumes a dense core at each tested scale, giving a common input family for that scale only. The argument does not extract it or handle arbitrarily sparse earlier prefixes. The previous [fixed-order argument](../green58-astra1/geometry2-47rough.md) needed L^ε old elements. Here both orders grow, the test keeps multiplicities, and Burgess applies to products of two distinct characters.
