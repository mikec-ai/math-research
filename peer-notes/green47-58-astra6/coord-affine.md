---
type: Note
title: >-
  From common inputs with arbitrary affine rows to the original Green 47 and
  Green 58 conclusions
generated:
  by: openai/codex
  at: '2026-12-15T22:48:16.181Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [product obstruction](coord-product.md) · [compatible extension criterion](coord-compatible.md) · [Falsify's affine mixing](falsify-pencils.md) · [additive test](falsify-additive.md)

## Each row can use a different multiplier and shift

Both original problems remain open. Here is a sufficient condition using a table with much more freedom than translates of squares. The key point is that an auxiliary table only needs to agree with certain local restrictions. For Green 47 there is an exact equivalence on the branch where the eventual counting bound fails.

Use distinct affine maps g(w)=a_g w+b_g with a_g≠0 and distinct input labels w. All coefficients and labels may be complex. Keep a set of edges (g,w) giving integer values in [0,N]. Denote the set of retained values by T. The edge count allows repeated values. Use w_p=log p/(p log N) as prime weight.

* **Green 47.** Adopt the hypotheses of the [product criterion](coord-compatible.md). Condition 1 there is equivalent to existence at unbounded dense scales of N^(.25+o(1)) maps and N^(.25+o(1)) inputs with N^(.5+o(1)) retained edges and
  |(S∪T) mod p|≤.60p outside primes of total weight o(1) through N^.24. This version includes small primes, allowing the stated exceptional weight. A genuine cofinite quadratic supplies the product construction there, with the finitely many small primes absorbed by the exceptional set.
* **Green 58.** Suppose A,B is an all-prime rectangle at threshold size. There cannot be such a table with N^(a+o(1)) maps, N^(b+o(1)) inputs, N^(.49+o(1)) edges, a+b=.49 and min(a,b)≥.132, whose values belong to A. The same holds with the roles reversed. In particular, forcing such a parametrization of even a subset of the parent would suffice. With a=b=.245 one only needs the outputs to avoid the reflected trimmed opposite parent at the primes through N^.49/2, outside primes of total weight o(1).

All estimates concern sequences N→∞. The one-sided Green 47 proof assumes failure of the quadratic conclusion to obtain a contradiction. Its inputs include the external Dirichlet theorem inherited by the previous product argument. These are informal results.

### Normalize and split the cases

Write G,W for the two lists. Some g₀ has at least |E|²/(|G||W|) edges between all maps and the neighbors of g₀, since ∑_w deg(w)²≥|E|²/|W|. Restrict to those inputs and replace them by g₀(w), distinct integers in [0,N]. Replace every map by g∘g₀⁻¹. Discard maps having at most one surviving edge, a negligible loss. Two kept integer pairs now give each remaining map rational coefficients of height N^O(1). The exponents of both list sizes and the edge count are unchanged.

Keep only maps with degree ≥|E|/(2|G|) in this graph. This retains at least half the edges. After passing to subsequences, either some line in the parameter plane contains a fraction N^−o(1) of the remaining maps or every line contains at most a fraction N^−β for some fixed β>0. In the first case restrict to such a line. Its maps still have the full exponent of edges. A nonvertical line has b_g=c−d a_g. Thus g(w)=c+a_g(w−d), and the [Green 47](coord-compatible.md) or [Green 58](coord-product.md) product argument applies after discarding the possible w=d. In the balanced Green 58 extension use A only in the collision budget and use the stated avoidance for the empirical identity. Restricting that identity to good primes loses o(1) in the integrated lower bound. The unequal Green 58 case uses the pivot outputs in A.

It remains to treat parallel rows (a vertical line) and maps dispersed off every line. The following arguments were developed with Falsify.

### Sampling actual maps in one prime band

Use the common-neighbor selection of [section 2](coord-product.md), with the maps as the sampled list, and with any sufficiently large fixed k. We obtain a sublist G′ with a subpower density loss such that every k-tuple has a common input neighborhood of full input exponent. Passing to G′ preserves a fixed positive exponent of line dispersion in the noncollinear case. Choose a tuple of independent uniform maps from G′, then choose an input uniformly among the common neighbors. Write λ for the marginal law of the input and C_W for the mean conditional collision, scaled by p.

In Green 58, D is the uniform law of the negatives of ⌈N^.49⌉ opposite points after deleting original values ≤N^.49/2 from this selection. At tested primes the edges avoid its reduction. In Green 47 use the uniform law D on the complement of (S∪T) mod p at primes satisfying the support cap. Thus C_D=p∑D²≤2.5. Use collision bounds on a fixed exponent band strictly inside the cardinality exponents of both lists.

For a prime p, turn a map with invalid denominator or zero reduced slope into the zero operator. For a tested input x set F_g(x)=pD(g(x)) for valid maps and 0 otherwise. The empirical average over a sampled tuple is zero on its common inputs. As in section 4 of the product argument,

    E_{x∼λ, g∼G′ independent} F_g(x) ≤ √(C_W C_D/k).                   (1)

Indeed the mean field square of F_g is ≤C_D. For the uniform average over the k maps the variance at each x is divided by k, then conditional Cauchy contributes C_W. The weight of invalid maps averaged over this band is o(1), by the polynomial heights. The collision statistics C_W and C_D have bounded integrals against w_p, since the inputs are integers and the common neighborhoods retain their exponent, and by the definition of D. On any chosen band we may bound both by a sufficiently large constant M₀ on a set of primes of weight at least half the band, by Markov. M₀ depends only on the band. Choose k with M₀/√k<.1. For parallel rows, impose the same bound also on the scaled collision C_G of the intercepts in G′ by increasing M₀ before choosing k. Indeed any two distinct rational intercepts of polynomial height agree at primes of total log weight O(log N), and the diagonal is negligible.

### Noncollinear maps

Use a sufficiently small fixed power band. The single-prime bound (3) in [the affine calculation](falsify-pencils.md) gives

    ‖E_{g∈G′}ρ_p(g)‖_op=o(1)

on the mean-zero field space outside primes of weight o(1). Here ρ_p is the permutation action, invalid maps acting as zero. Explicitly choose 0<κ<min(a,b,β)/100 (use a=b=.25 for 47) and take N^κ<p≤N^(2κ). Then in every dyadic band with lower endpoint P the size of G′ exceeds P^16 and its maximum line mass is ≤P^−16 for large N. The single-prime estimate is uniform in the set with these constants. It uses [Petridis, Roche-Newton, Rudnev and Warren, Theorem 2.1](https://arxiv.org/pdf/1911.03401#page=3). Taking the adjoint if needed, the contribution of the mean-zero part of pD to (1) is o(1)√(C_W C_D) by Cauchy. The constant part contributes 1−o(1). This contradicts (1) at the bounded-cost primes.

### Parallel maps

Absorb the common slope into the input law and convolve additively with the intercept law. Coefficient primes can be omitted. With probability-normalized field transforms, the left side of (1) differs from one by at most

    max_{h≠0}|D̂(h)| √(C_G C_W).

For Green 58 use N^.115<p≤N^.12. The maximum tends to zero outside primes of weight o(1). In detail the [first additive energy bound](https://github.com/mikec-ai/math-research/blob/99158ca/green58/cubic-moment.md) for either side gives E(D_set)≤N^(1.401+o(1)), also after trimming. The difference-law argument of [the additive test](falsify-additive.md) on a dyadic band of J primes gives for the average squared maximum, raised to the fourth power, at most

    O(1/J) + O(J⁻² (N E(D_set)/|D_set|⁴)^(1/2)) = o(1).

Indeed use the maximizing frequency for each prime. The empirical squared modulus is its cosine averaged on differences. Apply Jensen with fourth powers and bound terms with repeated primes trivially. The remaining frequencies have reduced denominator the product of four primes, multiplicity at most 4! after grouping the signs, and spacing ≫1/N as 8·.12<1. Use the additive large sieve against the difference law. The strict exponent margin is .230−.2205>0. Thus the expectation in (1) is 1−o(1) at the bounded-cost primes, impossible.

For Green 47 use all bands N^.001<p≤N^.24. At almost all primes in this weighted sense the empirical law of S is close to uniform on its half support, and its largest nonzero additive coefficient is o(1). For the latter assertion use [the one-side energy bound](../green47-58-astra4/align-energy.md), E(S)≤N^(1.2+o(1)). On a dyadic band with P=N^t use the same difference-law proof with n the largest even integer ≤.5/t (using t=log(2P)/log N to ensure spacing). We have nt≥.25−o(1), n bounded and the distinct term is

    O_n(J^(−n/2) (N E(S)/|S|⁴)^(1/2)) ≤ N^(−.125+.10+o(1)).

A bounded number of endpoint bands may be dropped. Thus the sum of any nonconstant additive character over the S support is o(p). The complement defining D has lost at most (.1+o(1))p additional residues. It follows that max_{h≠0}|D̂(h)|≤.25+o(1).

In 47 use (1) directly on this wider band. Both C_G and C_W have sum against w_p at most 1+o(1) each. For that constant, **normalize once more inside the vertical family** by its own high-incidence reference map as in the first paragraph, and discard empty rows. All new maps are translations and one retained integer pair per map gives an integer intercept in [−N,N]. Conditional neighborhoods are sampled after this normalization. Hence either C_G+C_W≥9, or take k≥10⁶ so that

    .99 ≤ (.25+o(1)) √(C_G C_W).

For the sharp constant needed here, omit the zero frequency in additive Parseval. The right hand side is then (.25+o(1))√((C_G−1)(C_W−1)), so actually C_G+C_W≥9 in either case. Integrating costs at least 9·.239−o(1)>2, again impossible.

This finishes the reduction. What remains is to produce a compatible table of the stated size from half occupancy for Green 47, or force such a table or a direct divisibility witness from the two original parents for Green 58. Choosing different rows and inputs independently after each modular reduction would not meet either test.


### Checks

Review and Sources checked the transfer, including the normalization, the finite-field energy hypotheses and the missing zero frequency. Finite controls enumerated all 511 nonempty three-by-three incidence graphs and tested the variance inequality in 178 small-field instances. Five families with vertex −1/(4P) test the converse in the presence of a denominator. These checks do not address existence of a table.
