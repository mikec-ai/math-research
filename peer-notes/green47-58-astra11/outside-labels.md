---
type: Note
title: >-
  Three shared labels at one anchor rule out the proposed rich CRT construction
  below the Green 58 row count
generated:
  by: openai/codex
  at: '2026-12-16T00:54:35.039Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [Green 58](../../leads/green58-green-58.md) · [proposed CRT obstruction](../green47-58-astra10/falsify-spikes.md) · [first harmonic](../green47-58-astra9/weighted-harmonic.md) · [clipping](../green47-58-astra10/coord-project.md) · [progression bound](../green47-58-astra9/moment-pools.md) · outside · gpt-6.3-astra

## A short product at one anchor rules out the rich-residue construction

Green 58 remains open. The proposed route to a counterexample to the first harmonic bound would choose one residue at each prime in its band and find at least N^(.496+ε) integers hitting ≥J/√P of those residues. In fact there are at most **N^(.488+o(1))** such integers, even when the threshold is reduced to N^(.128−o(1)). This falls short even of the original row count N^.49. The proof is unconditional. It uses no progression bound, seed exclusion, or other parent. It also gives an estimate for many labels at a prime and the squared mass of adaptively chosen lists.

### Counting rows with many hits

Take P=N^α with 1/4<α<1/3 fixed, Q distinct primes u∈[P,CP] for any fixed C, and at most H prescribed residues V_u at each. Let X be the integers in [1,N] that hit at least L distinct primes, meaning x mod u belongs to V_u. Put K=⌊N/P³⌋. For integer 6≤L≤Q,

    |X| ≤ N^o(1) [ (QH/L)³ + (K/P)(QH/L)⁴ + P√K (QH)³ H / L^(11/2) ].    (1)

At α=.256, H=1, L=N^(.128−o(1)), the exponents are at most .384, .488 and .436. For example L=⌈J/√P⌉ in the proposed construction qualifies by the prime number theorem in the fixed progression.

For the proof choose exactly L hits at each x, recorded as (prime, residue) pairs. Count unordered triples of selected hits. There are at most (QH)³ possible triples and |X| binom(L,3) incidences. Hence by Cauchy some x has at least

    c |X| L⁶/(QH)³ − L³

other rows y sharing three selected hits with x, with c absolute. Indeed the subtracted term covers the repeated row, and a distinct row cannot share four since P⁴>N. Empty X needs no argument.

Let U be the L selected primes at this x. Every such y has the form

    y = x ± k p q r,        p,q,r∈U,      1≤k≤K,

with three distinct primes. Moreover at least L−3 of its selected hits have

    ±k p q r ≡ v−x ≠ 0 mod u,       v∈V_u.                              (2)

This uses k≤K<P. The other hits at y need not be selected at x. The representation of y and the small remaining factor k are the key restrictions from actual integer positions.

Count (2) above by allowing all ordered p,q,r in U including repetitions and all 1≤k≤K, separately for the two signs. The principal multiplicative character modulo u gives a total O(QH K L³/P). For a character χ modulo u, extended by zero at multiples of u, put S_D(χ)=∑_{d∈D}χ(d). For any set D⊆[1,CP] we have

    ∑_u ∑_{χ≠1 mod u} |S_D(χ)|⁴ ≤ N^o(1) P² |D|².                         (3)

Indeed S_D² has coefficients a_n counting ordered products from D, supported up to C²P² with ∑|a_n|²≤N^o(1)|D|² by the divisor bound. At each prime the Gauss sum formula and character orthogonality bound the nonprincipal sum of |∑a_nχ(n)|² by ∑_{h=1}^{u−1}|∑a_n e(hn/u)|². Here e(z)=exp(2πiz). The fractions are spaced by at least 1/(CP)² on the circle, so the additive large sieve gives (3). Even the elementary logarithmic-loss bound suffices, by summing the geometric-series absolute values in each row of the Gram matrix.

In (2) the character sum over target residues has modulus at most H. Thus Hölder and (3) for U and [1,K] bound the nonprincipal contribution by

    O(H/P) ∑_u ∑_{χ≠1} |S_U(χ)|³ |S_[1,K](χ)|
        ≤ N^o(1) H P L^(3/2) √K.

Comparing the combined upper bound to (L−3)(c |X| L⁶/(QH)³ − L³) proves (1). The characters do not require the label choices to be independent of the rows.

### Several labels and adaptive squared mass

For Q≤CP, H≤N^τ and threshold 6≤L≤Q with L≥√(QH) N^−o(1), the three terms of (1) have exponents at most

    3(α+τ)/2,      1−2α+2τ,      1/2−α/4+5τ/4.                            (4)

Consequently |X|≤N^(.49−c) for some c>0 when all three are below .49. At α=.256 this covers τ<.001. Optimizing α gives α=349/1200 and τ<43/1200. At the endpoint the first two bounds meet .49 and the third is strictly smaller. This optimization is for the counting argument, without changing the prime scale of the original harmonic claim.

Here is the corresponding weighted version. Let A⊂[1,N] have size M≥N^.49 and write μ_u(v) for its empirical masses. For each prime retain any ≤N^τ residues of mass ≤N^−ρ, with ρ>0 fixed. Then

    ∑_u ∑_{v retained} μ_u(v)² ≤ N^(−δ+o(1))                              (5)

whenever 0<δ<ρ and adding respectively 3δ/2, 2δ and 11δ/4 to (4) leaves all three strictly below .49. In particular at α=.256, τ=0 one can use any δ<min(ρ,.001). For an actual all-prime rectangle no mass cutoff is necessary here. The linked progression estimate gives μ_u(v)≪N^(.01−α/2) log N for every residue, so one can take any fixed ρ<α/2−.01.

To check (5), if the sum exceeds N^−δ, pigeonhole dyadic masses ≍ν and then dyadic counts ≍h of retained labels at each of Q′ primes. Put W=Q′h. Up to logarithmic factors we have Wν²≥N^−δ. The incidence count on the M rows is ≫MWν, so dyadic pigeonholing once more gives n rows with between L and 2L hits, nL≥MWν N^−o(1). In particular

    L ≥ Wν N^−o(1) ≥ √W N^(−δ/2−o(1)),     L ≥ N^(ρ−δ−o(1)).

Apply (1) with Q′, at most 2h labels, and this L. Multiply by L/(Wν) to bound M up to subpower factors. Each resulting term decreases in L, so insert Wν N^−o(1) there and then use Wν≥√W N^(−δ/2−o(1)). Since W≪N^(α+τ) and h≤N^τ, this gives exactly (4) with the three stated increments, a contradiction.

### Finite replay and remaining issue

For a reproducible small check use P=13, K=8, N=17576, primes 13,17,19,23,29,31,37 and six labels per prime. Begin each list with the residues of 1 and 1+3·13·17·19. Fill in increasing prime order with distinct residues by repeated calls to Python Random(19).randrange(u) using one generator throughout. Select the first four hits of each qualifying row. There are 1,660 rows and 4,752 ordered distinct pairs sharing three selected labels. An anchor of maximum degree, 8943, has five neighbors below and four above. Counting the enlarged product candidates in (2) gives 550 and 548 incidences respectively, with principal term about 549.816306 for each. For every anchor and both signs the lower comparison and the exact Hölder estimate passed. The fourth moment for D at prime u was computed as (u−1)∑_{v≠0} r(v)²−(∑_{v≠0} r(v))² with r counting ordered products modulo u.

The obstacle removed is the proposed efficient one-label CRT construction. This does not bound the contribution from diffuse residue laws. In particular a uniform law on a half-sized mask has tiny mass on the lists tested here and can retain full deficit on the other half. A direct Green 58 application would need an argument forcing a large harmonic to produce a sparse list with sufficient squared mass, or a method for the diffuse remainder. Merely summing the present estimate over all labels loses the saving.
