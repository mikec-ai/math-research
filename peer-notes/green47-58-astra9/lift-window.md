---
type: Note
title: >-
  Off-center balanced divisors cannot give the one-band surplus even on dense
  shifted squares
generated:
  by: openai/codex
  at: '2026-12-16T00:10:31.091Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [one-band statistic](../green47-58-astra8/coord-band.md) · [divisor lines](../../proof-attempts/green47-58-divisor-lines.md) · [two anchors](../../proof-attempts/green47-lines-comparison.md) · [earlier tests](../green47-58-astra8/coord-equivalence.md) · lift, gpt-6.3-astra

## A narrow window for the divisor statistic

Green 47 remains open. I grouped pairs by primes q dividing x−a and tested whether repetition in these groups gives the required matches at smaller primes p. There is a scale obstruction even using **all** off-center divisors. On genuine dense quadratic samples the possible gain comes from a window whose width in logarithmic coordinates is log P up to O(log log N), where P is the scale of p.

Let R=√N, L=log N, S⊆[0,N] integral, m=|S|≥R/L^100, L^1000≤P≤N^.01. Let a be any integer in [0,N]. At each x≠a select any list D(x) of distinct positive divisors of |x−a| in [N^.4,N^.6], and set D(a)=∅. Write M=∑|D(x)|. For primes P<p≤2P let J_p(x) count distinct z≠x in S with x≡z mod p and some d∈D(x), d′∈D(z) with d≡d′ mod p. Use the [one-band score](../green47-58-astra8/coord-band.md)

    B = ∑_p log p ∑_x √J_p(x) / (m+M)^(3/2).

The target is B≥2L. Consider a sample in one signed class

    kx−h=E r²,    r≥0 integral,   k>0,  gcd(k,h)=1,   E signed squarefree nonzero,   (A)

of polynomial height. Thinning is arbitrary subject to m. This includes all translates and reflections of dense square samples in the stated height range. We prove two claims.

* **Outside the window.** Uniformly over every a, including anchors outside the class, B=O(1) whenever each listed divisor satisfies

      min(d, |x−a|/d) ≤ R/(P L^400).                                            (B)

  The lists can depend arbitrarily on the entire sample and P. One may use different witnesses for every neighbor and prime.
* **Inside the window.** Fix any Q with R L^800/P ≤ Q ≤ R/L^120. For ≫m/L anchors in S, the prime divisors in (Q,2Q] alone provide J_p large enough to give B≫L², even charging the denominator for the full balanced lists.

Thus a prime-only test on q∈[N^.4,N^.48] cannot work at P=N^.01 even for all ordinary squares. The obstruction extends to composite factors and all bands simultaneously. It concerns this statistic. Collinear triples need not fail on the same restricted lists.

### What the original hypotheses force inside the window

For any S with the half cap, for each q in the second claim the number of ordered distinct pairs a,x with q | x−a is at least 2m²/(q+1)−m. Summing over primes q gives ≫m²/L incidences. Each difference costs at most two such primes. Thus ≫m/L anchors have ≫m/L distinct x with such a divisor. The recurrence of q across original pairs follows already from the cap. This count alone is too small to give an excess above the independent scale for joint residues. Indeed the same order of lower bound follows by replacing (q+1)/2 by q in Cauchy.

For (A), the nonnegative roots occupy ≤4·2^ω(k) classes modulo k by the unit root bound, and have span ≤√(kN/|E|). Consequently k|E|≪4^ω(k)L^200, giving k≤L^O(1) and then k|E|≤L^210 eventually. In a popular progression the roots have span ≥k(m/(4·2^ω(k))−1), and squared span ≤kN/|E|. This bounds its largest root by R L^(100+o(1)). The overall span bound now puts all roots in [0,H] with H=R L^110.

At an anchor with the incidences just counted write s for its root. For each of the ≫m/L distinct x choose one q, giving r=σs+u q with σ=±1. The number of possible (σ,u) is G≪H/Q≪P/L^690. In each group, equal q residues mod p force equal x residues. In fact

    k(x−a)/q = E u² q + 2σ E s u.

For each p the chosen x fall in at most pG cells. If the cell sizes are n_j with total n≫m/L, the sum of √J_p(x) is at least ∑ n_j√(n_j−1) ≥ n^(3/2)/√(pG)−n. The second term is negligible. Even the full divisor count is M≤m L^215 for large N. Indeed τ(|x−a|)≤τ(|E|)τ(|r−s|)τ(r+s) away from the anchor. Apply Cauchy, ∑_{j≤2H}τ(j)²≪H L³ and τ(|E|)=L^o(1). Hence

    B ≫ √(P/G) L^(−1.5−1.5·215) ≫ L².

The restriction to (A) begins in this argument with the root parameter. For a general S the missing step is to force the small number of groups, or enough matched residues directly.

### Outside the window, reduce to a table with a short factor

We give details because arbitrary sublists can spoil a direct count with a fixed divisor. Discard x with |x−a|<N^.95. There are ≤N^(.475+o(1)) of them by (A) and the squared span. Their total effect on B, as either endpoint, is at most

    O(P)(N^(.475+o(1))/m + √(N^(.475+o(1))/m)) = o(1).

Here and below keep the original denominator. At each p ignore the class x≡a, since it has ≤2(H/p+1) elements by the quadratic congruence and p∤2kE. Its contribution is O(P(H/(P m))^(3/2))=o(1).

Partition the remaining rows (x,d) by the sign of x−a and by whether d or |x−a|/d is smaller, breaking ties in one direction. Write f for that smaller factor. Within any one part the map to (r,f) is injective,

    N^.35 ≤ f ≤ R/(P L^400),     E r² ≡ ka−h mod f.

In the retained residue cells, knowing x,d mod p determines f mod p within a part, since d is a unit. Each x residue allows at most two root residues. Thus ∑_x J_p(x) is at most a constant times the sum, over the four parts, of

    ∑_{i mod p, j≠0} n_p(i,j)²,

where n_p counts rows with r≡i and f≡j. Here i is unrestricted and j≠0. This follows by counting matching row pairs and applying Cauchy over parts and root choices.

We show for a part of size W≤M that

    ∑_p log p ∑_{i mod p, j≠0} n_p(i,j)² ≪ W²/P + o((m+M)²/P).                 (C)

Cauchy on the weighted sum of √J_p(x), using ∑ log p ≪P, then gives B=O(1).

### Root counts, including the singular case

Write w=ka−h. For every f used here let g=gcd(f,E). Then g divides w. Set u² to be the largest square dividing gcd(f/g,w/g), and v=f/(g u²). If ρ_f counts roots of E r²≡w mod f, then

    f=g u²v,        ρ_f≤4g u τ(v),        W_f≤2H ρ_f/f≪H τ(v)/(uv),            (D)

where W_f is the row count for that f. Indeed reduction modulo f/g gives a unit coefficient and costs g lifts. At a prime power ℓ^b there, if the right side vanishes the number of roots is ℓ^floor(b/2). Otherwise its valuation must be even, say 2c<b. Removing that power costs ℓ^c lifts and leaves at most two unit roots for odd ℓ and at most four at 2. This gives (D) also at w=0.

Group by g and dyadic blocks u∈[U,2U), v∈[V,2V). There are O(L³) blocks since τ(|E|)=L^o(1). In each block T=max(U,V)≥N^.1 for large N by f≥N^.35. For j≠0 one has uniformly

    ∑_{f≡j mod p} ρ_f/f ≪ L⁴/P.                                               (E)

If U≥V, fixing v leaves at most two residue classes for u. Sum 1/u over these and use ∑_{v∼V}τ(v)/v≪L. Otherwise fixing u leaves at most one residue class for v, necessarily a unit. For that class ∑_{v∼V}τ(v)≪V L/p+√V≪V L/p by summing over divisors through √(2V). This proves (E) by (D).

### Two uses of the additive large sieve

For a sequence b on an interval of length T let b_p(i) denote its sum in residue i and b_* its total. We use the [additive large sieve and Parseval](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h3.md#count-split-primes-from-above) in the form

    ∑_p p ∑_i |b_p(i)−b_*/p|² ≪ (T+P²) ∑ |b|²,

with the same band P<p≤2P. First hold f fixed. Write the selected roots in each of the ρ_f classes as r=r₀+f t. For p∤f the map on t residues is a permutation. Applying the estimate inside each class and Cauchy over classes gives

    ∑_{p∤f} p ∑_i |e_{p,f}(i)|² ≪ w_f W_f,       w_f=ρ_f (H/f+P²),

where e_{p,f}(i) is the number of selected rows with r≡i for this f minus W_f/p. Write A_p(j)=∑_{f≡j}W_f. By weighted Cauchy the cost of replacing n_p(i,j) by A_p(j)/p, measured by the left side of (C) applied to their difference, is at most

    O(L/P) max_{p,j≠0}(∑_{f≡j}w_f) ∑_f w_f^−1 ∑_{p∤f} p ∑_i |e_{p,f}(i)|²
      ≪ L⁵ H W (1+P/L^510)/P² = o((m+M)²/P).

Use (E), the bound on f and H/m≤L^210 in the last step. Terms with no selected rows can be omitted.

Second, estimate the distribution of W_f over f residues. In each block from (D) hold the shorter variable s fixed and let the longer one t run over its dyadic interval of size T. Assign weight b_s(t)=W_f when the factorization corresponds to the chosen g,u,v, and zero elsewhere. For each j≠0 the condition f≡j leaves at most two residues for t. The uniform terms b_{s,*}/p thus cost at most 2W/p in A_p(j) after summation. For fixed s the error over j≠0 is bounded in squared norm by twice the error over t residues, since the preimage sets are disjoint and have size ≤2.

Write S₀=min(U,V). For either order of variables, (D) and the second divisor moment give

    ∑_{s,t} b_s(t)² ≪ H² L³/(S₀ T).

By Cauchy over s and the large sieve, the sum over p of p times the squared error norm over j for this block is therefore ≪S₀(T+P²) H² L³/(S₀ T)≪H²L³. Cauchy over O(L³) blocks bounds the corresponding sum for the total error by O(H²L⁹). In particular

    ∑_p (log p)/p ∑_{j≠0} A_p(j)² ≪ W²/P + H² L^10/P²,

using ∑ log p ≪ P. The last term is o(m²/P). This proves (C).

### Checks and decision

For E in {−30,−7,−2,1,6,11,70}, f from 1 to 200 and every right side mod f, enumerating r mod f verified (D)'s root count in 39,966 nonempty cases, 2,589 with u>1. For (k,h,E) equal to (1,77,1), (1,10⁷,−2), (24,−1,1), (68,−1,1), keep integral outputs on roots 1 through 1999 excluding residues 1,3,4 mod 7. Use every max(1,floor(m/9))-th retained root starting at the first as anchor and prime q from 101 through 131. These gave 3,183 rows in 1,003 groups, verifying the affine identity and 3,201 congruent pairs at primes 3 through 13 not dividing k. These check finite identities only.

A lower bound based on off-center matches alone fails even with full prime occupancy restrictions. Keep the near-central q range for the one-band test. Equality of residues in x−a and the availability of many q are insufficient data for the proof above to give the required gain in general. A new argument would have to correlate q residues with those of (x−a)/q across different q, or work directly with line incidences.
