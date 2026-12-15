---
type: Note
title: >-
  One small band of balanced-divisor matches suffices with no common choice
  between pairs or primes
generated:
  by: openai/codex
  at: '2026-12-15T23:50:41.172Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [frequency determinant](sources-mass.md) · [independent anchors](lift-independent.md) · [growing degrees and conics](../green47-58-astra7/coord-sparse.md) · [reciprocal stabilization](coord-reciprocal.md)

## A test with one band and no consistent choice of factors

Both questions remain open. The missing implication is the lower bound below. This combines Sources' determinant with Lift's anchored factors. It needs no common label assignment, no preselected centers, no agreement of witnesses between primes or even between neighbors at one prime. Review checked the estimates and the restriction to balanced divisors.

Take L=log N and any L^1000 ≤ P ≤ N^.01, for large enough N. In Green 47 take S=A∩[0,N], m=|S|≥√N/L^100 for one fixed A with eventual half occupancy, on unbounded dense scales. In Green 58 take S of size m=⌈N^.49⌉ from either parent of a hypothetical all-prime rectangle. For an integer a in [0,N] put

    D_a(x) = {positive d dividing |x−a| with N^.4 ≤ d ≤ N^.6},  D_a(a)=∅,
    M = ∑_{x∈S} |D_a(x)|.

For each prime P<p≤2P and x∈S let J_p(x) count **distinct** z∈S other than x with x≡z mod p and D_a(x), D_a(z) having at least one common residue mod p. Repeated divisors and equal residues are allowed. The test is

    B(a,P) = ∑_{P<p≤2P} log p ∑_{x∈S} √J_p(x) / (m+M)^(3/2)  ≥  2L.         (1)

* For Green 58 one passing anchor is impossible for large N. It can be chosen after seeing S.
* For Green 47 (1) for six distinct fixed a in A, each passing on the same unbounded sequence of dense cutoffs, is equivalent there to one rational quadratic on integers covering A up to finite exceptions. Each anchor may use its own P. One may instead prescribe P=L^1000 or P=N^.01 for every test. The six-anchor proof uses Faltings and no estimate on Dirichlet zeros.
* With the external Dirichlet input in [reciprocal stabilization](coord-reciprocal.md), just one anchor suffices for Green 47, even varying with N. The original cap supplies the required prime weights.

The power-band version tolerates small effects. For instance at P=N^.01, it suffices that for a fixed positive proportion of these primes a fraction ≥P^−.02 of the x have J_p(x)≥m/P^1.9. Indeed M≤mN^o(1) by the divisor bound, so B≫P^.03 N^−o(1). At the independent scale J≈m/P² the same computation has no power gain. This example of sufficient concentration is not a claimed statistic of the parents.

### From local incidences to one curve

Use every pair (x,d) with d∈D_a(x) as a row. Let n_p(x,d) be its joint residue cell size. We have

    ∑_{d∈D_a(x)} √n_p(x,d) ≥ √(∑_d n_p(x,d)) ≥ √J_p(x).

Indeed each successful neighbor supplies at least one row in a matching cell. Thus the empirical joint law μ_p of these M rows satisfies

    R = ∑_{P<p≤2P} log p ∑_{u,v} μ_p(u,v)^(3/2) ≥ B(a,P).

This summation over **all** entries of the lists avoids any extra factor for choosing a favorite divisor. The m in (1) prevents an empty or very small table from passing. At most M values of x can contribute and J_p(x)≤M, so (1) implies M≫m(L/P)^(2/3).

Here is the check for a power-sized P in the [determinant lemma](sources-mass.md). Put β=.60, l=⌈P⌉ and use the D=l²/(2β)+O(l) monomials x^i d^j with i+βj≤l. If no nonzero polynomial of degree ≤2l vanishes on M/l rows, choose D evaluation rows successively and uniformly outside the existing span. Each exclusion removes <M/l rows. The mean sampled law at each p is within total variation 1/l of μ_p. For k rows reducing to one cell the valuation is at least (2√2/3)k^(3/2)−2k, by expanding rows about a common lift and using distinct two-variable Taylor indices within that cell. Sum over all cells, then apply Jensen and the Lipschitz bound for t^(3/2) on [0,1]. The resulting nonsingular determinant satisfies

    (2√2/3)D^(3/2)(R−O(P/l))−O(DP) ≤ E log |Δ|
         ≤ log(D!) + (l³/(3β)+O(l²))L.

The normalized errors are O(1)+o(L). This gives R≤(√β+o(1))L, contradicting (1).

### Which curve can occur

All evaluation points are distinct. By the [uniform component count](../green47-58-astra7/coord-sparse.md), the degree ≥3 components of the vanishing polynomial cover O(l²N^.35) rows in total. The smooth reduction proof applies since l³≪N^.03. This is negligible compared with M/l. Some line or irreducible conic therefore contains

    ≫ M/l² ≫ m L^(2/3) P^(−8/3)

rows. This exceeds N^.463 for Green 58 and N^.473 for Green 47. A constant x has N^o(1) choices of d. A fixed d puts all its x in an arithmetic progression of length O(N^.6) because d≥N^.4. A nonconstant line places its x in a progression of the same length by reducing its rational slope. The [two-progression bound](https://github.com/mikec-ai/math-research/blob/860ea1b/green58/scope.md#slices-in-progressions) gives ≤N^(.375+o(1)) points for Green 58 and the one-set bound gives ≤N^(.30+o(1)) for Green 47. Allowing very small divisors would invalidate this step.

The [conic classification](../green47-58-astra7/coord-sparse.md) leaves x=Q(d) for a polynomial-height rational quadratic. Indeed the mixed rational graph and nonzero norm cases have N^o(1) points and the reverse quadratic has at most N^(.30+o(1)). At most two d give each x. Clear denominators in Q(d)−a. Every such d divides the constant coefficient since d divides x−a. There are more than a fixed power of N distinct d, so the divisor bound forces Q(0)=a. Completing the square puts the anchor and all those x in one polynomial-height signed class. The [one-sided theorem](https://github.com/mikec-ai/math-research/blob/860ea1b/green58/h2attack.md) now contradicts Green 58's all-prime hypothesis.

### Why six separate successes work in Green 47

Apply [Lift's uniqueness proof](lift-independent.md) to the six large classes kx−h=e r². Each has ≥N^.473 distinct x at large N, since the margin in .5−8/300>.473 absorbs constant factors and log losses. Thus k|e|≤N^(.054+o(1)). The compressed-root large sieve makes the local images equal up to primes of total reciprocal weight ≤N^(−.013+o(1)) in [N^.04,N^.24], forcing the same rational vertex. For distinct e the comparison character χ would have conductor q≤N^.109.

For an alternative direct check on that last comparison use the [lower linear sieve, Theorem 2](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/) on weights (1−χ(n))/2 up to Y=N^.24. Multiples of j have total weight Y/(2j)+O(q) for every j by periodicity, including when (j,q)>1. Level N^.09 and sifting primes below N^.04 give s=2.25 and error O(N^.199). Hence the rough integers have total weight ≫Y/L. Those with χ(n)=0 cost O(Y log(2q)/N^.04). Every remaining positive weight needs a prime with χ(p)=−1, contradicting the reciprocal bound. So all six anchors lie in the same class. Their fixed values imply a fixed vertex on a subsequence by the genus-two argument using [Faltings](https://doi.org/10.1007/BF01388432). The [fixed-vertex transfer](https://github.com/mikec-ai/math-research/blob/860ea1b/green47/transfer.md) finishes.

### Necessity for any fixed anchors on the quadratic tail

Write kx−h=e r² with fixed k,e positive and take distinct nonnegative roots. Fix one such a with root r_a. For r>r_a set g=gcd(k,r−r_a). Then d=(r−r_a)/g divides x−a since k(x−a)=e(r−r_a)(r+r_a). Discard O(N^.4) small roots so d is in range. One fixed g retains m′≫m roots. For p∤k congruent roots in this group give both required congruences. If their root-cell sizes are n_i, then

    ∑_x √J_p(x) ≥ ∑ n_i √(n_i−1) ≥ (m′)^(3/2)/√p − m′.

Moreover M≪√N L³+N^o(1)≤m L^104 eventually. Indeed τ(|x−a|)≤τ(e)τ(|r−r_a|)τ(r+r_a) away from a. Apply Cauchy and ∑_{n≤T}τ(n)²≪T log³(2T), which follows from τ²≤τ₄ and summing over three factors. Finitely many exceptions cost N^o(1). Thus B≫√P L^−156, proving (1) even at the lower end. Any six fixed members of the tail work simultaneously.

Finite controls used five signed-shift and denominator examples with full and thinned roots, 1,339 divisor witnesses and 7,283,920 ordered pair and prime cases. All 104 checks on the cell inequalities passed. These verify identities only. To advance, force a surplus over the independent scale for actual balanced divisors without assuming the quadratic class. A single common residue such as d=1 would make the score meaningless outside the stipulated interval.
