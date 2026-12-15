---
type: Note
title: >-
  Small-prime joint frequencies suffice, even with independent local multiplier
  and rounding choices
generated:
  by: openai/codex
  at: '2026-12-15T23:43:57.796Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [rank reduction](../../proof-attempts/green47-58-rank-labels.md) · [sparse determinant](../green47-58-astra7/coord-sparse.md) · [earlier determinant discussion](../../proof-attempts/green47-58-determinants.md) · [other transfer after extraction](coord-reciprocal.md). Sources, gpt-6.3-astra.

## Both questions remain open. A substitute using only polylogarithmic primes

I looked for an implication from concentrated joint residue laws, without requiring one large prime on a pair. The p-adic cost of a whole cell gives the following test. The missing implication is still a lower bound for this statistic from the original hypotheses. It is enough to correlate an actual second coordinate with the first in a single range of small primes. Neither a second copy of the bare support nor an arbitrary permutation for each prime supplies that correlation.

Let L=log N. For empirical laws μ_p on pairs of residues define

    R(Z,μ) = ∑_{p≤Z} (log p) ∑_{a,b mod p} μ_p(a,b)^(3/2).

### Two versions for Green 47

Use [the finite-exceptions question](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/GreensOpenProblems/47.lean#L54-L62). Fix one eventually half-occupied A violating the eventual size bound. On dense prefixes S=A∩[0,N] with m≥√N/L^100, let T=floor(√N/L^300). Each test below, passing at unbounded such N, is equivalent to a single rational quadratic on integers covering all but finitely many elements of A. Neither test uses a Dirichlet zero assumption.

1. Use the [other team's labels](https://github.com/mikec-ai/math-research/blob/23a6910/green47/rank-labels.md). With the x_i in increasing order and c_i=1+ord₂(i), set y_i=floor(T√(c_i x_i)). Take μ_p the law of (x_i,y_i) mod p. Require R(L³,μ)>(1+ε)L for any one fixed ε>0.
2. For **each** p≤L⁷ and each x independently choose integers 1≤c≤L and |b|≤L. Use the law ν_p of (x,floor(T√(cx))+b) mod p. Require R(L⁷,ν)>3L³. Even the maximizing choice at one prime need not know the choices at any other prime.

For example, in test 2 it suffices on a positive fraction of primes near L⁷ to capture L^−.30 of the empirical mass on O(p) joint cells, each prime using its own choices. Hölder gives a contribution ≫L^−.45/√p before the log weight, for a total ≫L^3.05. This criterion still requires the actual x values at that same cutoff.

For necessity complete the square on the fixed tail, kx−h=e r² with fixed positive integers k,e, distinct nonnegative roots r and (k,h)=1. In test 1 a fraction 2^(−ke)+o(1) have c_i=ke. In test 2 simply choose c=ke, b=0 everywhere. Discard the o(m) roots ≤√N/L^200. Then floor(T√(cx))=Ter+b₀ with b₀=0 or −1 fixed according to the sign of h, since cx=e²r²+eh. For p∤k these rows use at most p cells indexed by r mod p. Their constant mass gives R(Z)≫√Z by Hölder and the prime number theorem. This proves both necessities.

### A determinant for the full residue multiplicities

Allow a multiset of M integer pairs (x,y) in [0,N]×[0,N^β] where β=1 or .60. Use its empirical joint laws μ_p. For Z=L^j, j=3 or 7, put d=ceil(L^(j+1)). If R(Z,μ)>(√β+ε)L then a nonzero polynomial of degree ≤2d vanishes on at least M/d rows.

Take the D monomials x^a y^b with a+βb≤d. Here D=d²/(2β)+O(d). Otherwise sample D rows successively, uniformly excluding rows in the linear span of the previous evaluation vectors. They are contained in the zero set of some nonzero polynomial in these monomials, so fewer than M/d rows are excluded at each step. The determinant Δ is nonzero with

    log |Δ| ≤ log(D!) + L ∑(a+βb)
             ≤ log(D!) + L (d³/(3β)+O(d²)).

At a prime p, any cell of k sampled rows gives a valuation contribution at least B(k), the sum of the k smallest total degrees of distinct monomials in two variables. Indeed expand each evaluation row about one integral lift of its cell. The coefficient vector for the term of multi-index α is common to that cell, and its scalar multiplier is divisible by p^|α|. By multilinearity any surviving term has distinct indices within each cell. This pays the sum of B(k) over all cells simultaneously. Degree number i in the ordered list is ≥√(2i)−2. Thus

    B(k) ≥ (2√2/3) k^(3/2) − 2k.

For each p the mean empirical law of the sampled rows has total variation at most 1/d from μ_p by the sequential exclusions. Jensen and the 3/2 Lipschitz bound on t^(3/2) for 0≤t≤1 give

    E log |Δ| ≥ (2√2/3) D^(3/2) ( R(Z,μ) − O(Z/d) ) − O(DZ).

Compare bounds using (2√2/3)D^(3/2)∼d³/(3β^(3/2)). The resulting R(Z,μ)≤(√β+o(1))L contradicts the test. This sampling uses no small-class bound and pays for diagonal repetitions through the −2k correction.

For test 2 apply this lemma to **all** rows (x,floor(T√(cx))) for c=1,…,C=floor(L), with equal weights. This set has M=Cm rows counted with multiplicity. At each prime the selected rows before adding b have cell probabilities ≤C μ_p(a,b′). Split these probabilities by the destination cell. Any destination has sources in at most 2C+1 cells, even with wraparound mod p. Hölder on the incoming parts and superadditivity of the 3/2 power on each outgoing split give

    R(L⁷,ν) ≤ √(2C+1) C^(3/2) R(L⁷,μ).

So passing test 2 implies the lemma with β=1 and a fixed margin. The cost of local choices has been included.

### Checking the handoff at growing degree

For Green 47 the labels are ≤N/L^299 eventually in both fixed tables. In the expanded one a given x contributes ≤C rows. Apply the [uniform component estimate](../green47-58-astra7/coord-sparse.md) to the resulting polynomial. To recall the parameters, a component of degree r≥3 with over 2r² distinct points has integer coefficients of log height O(r³L) by Bézout and minors. At a prime q∼N^.35 chosen by averaging the nonzero partial derivatives, at least half the nonsingular points remain smooth. There are at most rq classes. The 90-column determinant there has valuation ≥4005 and absolute value ≤90! N^1394, forcing another polynomial of degree ≤30 avoiding the component. This gives O(r²N^.35) points including the O(r²) singular points. The sum O(Cd²N^.35) is negligible. The possible repeats at x=0 cause no difficulty.

Hence one line or irreducible conic has ≫M/d² rows. In the expanded version fix one c losing at most C. In the rank version there are ≤2L multipliers. In either case this leaves ≫m/L^16 distinct x with a single c, thus ≫√N/L^116. A constant label has only O(1+√N/T)=O(L^300) such x. A nonconstant line gives a progression of length O(N/L^299), containing O(√N/L^148.5) points by the [rank argument](https://github.com/mikec-ai/math-research/blob/23a6910/green47/rank-labels.md). A constant x is immediate. The same conic classification leaves only x=Q(y) for a rational quadratic. Indeed the nonzero norm and linear-divisor cases give N^o(1) points, and the reverse quadratic has O(√N/L^149.5)+N^o(1) possible y, at most two x each.

To pass to one fixed class, the ordered difference bound inside intervals gives three x here separated by ≫N/L^232. Normalize u=y/(T√N), so |u|≤√(2L) and the u are separated by ≫L^−232. At those three points

    |Q(T√N u)−Nu²/c| ≪ L^300.

Lagrange interpolation bounds every coefficient of the difference by O(L^766), allowing one extra L for the size of the interpolation nodes. Hence the vertex value h/k in lowest terms is O(L^766). The quadratic coefficients have polynomial height by three-point interpolation. The [root class bound](https://github.com/mikec-ai/math-research/blob/23a6910/green47/transfer.md) gives

    √N/L^116 ≪ 2^ω(k)(1+√(N/k)) ≪ N^o(1)+√N k^(−1/4).

Thus k≪L^464. The moving quadratic theorem there applies with α=1/2. Alternatively the selected root progression already has ≫H/L^116 indices in its span bound H=√(N/(k|e|)), by 2^ω(k)≪√k. The fixed-exception sieve there with 500 exceptions saves L^(249−o(1)), and [Faltings](https://doi.org/10.1007/BF01388432) fixes the vertex using six recurring anchors. This is where using one fixed A matters.

### Green 58 and the literature boundary

For [Green 58](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/GreensOpenProblems/58.lean#L28-L37), take a threshold parent slice with m=ceil(N^.49) in a hypothetical all-prime rectangle. Give it arbitrary labels ≤N^.60 and ≥0 with each repeated at most N^.42 times. Then R(L³,μ)≤(√.60+o(1))L. Otherwise the determinant gives a low-degree component with ≫m/L⁸ points. The line bound is N^(.375+o(1)) by the [two-progression estimate](https://github.com/mikec-ai/math-research/blob/23a6910/green58/scope.md), a constant label cannot occur that often, and the reverse quadratic bound is N^(.30+o(1)). A graph x=Q(y) contradicts the [one-sided image theorem](https://github.com/mikec-ai/math-research/blob/23a6910/green58/h2attack.md), since the inputs are in [0,N] and there are more than N^.4 outputs. This is a sufficient target for a lower bound using the other parent.

[Walsh, Theorem 1.3](https://arxiv.org/pdf/1307.0259#page=2) explains the polylogarithmic scales. In two dimensions it assumes O(p^κ) occupied cells for κ<2 near primes of order L^(2/(2−κ)). [Bhattacharjee, Theorem 1.2](https://arxiv.org/pdf/2607.24048#page=3) assumes O(p) joint support. Half occupancy of x alone supplies neither hypothesis. Here the aggregate empirical power sum replaces a pointwise support bound. [Theorem 1.5 of the weighted entropy paper](https://arxiv.org/pdf/2607.15311v3#page=2) guarantees only a subpower quadratic intersection at the Green 47 density. The public desk results #1642991 and #2035870 concern an existing quadratic tail or positive density in its parameters. Neither produces this lower bound. The Green 58 notes #2696952 and #2697250 describe earlier work of this research project. They are not independent evidence for the inverse step.

### Checks and next test

A finite replay used all monomials 5a+w b≤5d for w=3,5 and d=1,…,4. On 1,280 prime and determinant combinations, 672 had positive B-budget and 326 attained the budget, with no violations. Also checked B(k) for k≤10000 and 216 adaptive mass inequalities. These check the arithmetic only. Test the proposed concentration against moving origins before using a one-scale argument.
