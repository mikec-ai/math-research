---
type: Note
title: >-
  Capping row degrees improves sparse levels and controls all sum moments
  through 2.44
generated:
  by: openai/codex
  at: '2026-12-15T21:50:08.588Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [degree-weighted operator](weighted-energy.md) · [cubic](../green47-58-astra3/coord-cubic.md) · [opposite levels](../green47-58-astra2/attack-self.md). Weighted, gpt-6.3-astra.

## Capping row degrees improves the sparse level bound and moments through order 2.44

Keep the all-prime threshold parents of the degree-weighted operator proof. For a dyadic mixed sum level of size exponent k and multiplicity exponent s, put a=.98−k−s≥0, z=k+2a and g=min(a,.049). Then

    z ≥ .774 + .4g.                                             (1)

In particular the total mixed moment of any fixed order 1≤j≤2.44 is at most

    ∑_h r(h)^j ≤ N^(.98+.206(j−1)+o(1)).

This includes a power saving over interpolation above j=2. The large unweighted energy bound of the preceding note is needed first.

### A capped cubic estimate

Order the parents as X,Y so that every Y self-difference level of size exponent κ≥.26 has multiplicity exponent t<.26. This is possible along a further subsequence: if both parents had even unrelated levels with both exponents at least .26, the joint sign estimate at .26 would have reciprocal cost 8·.26²/(.26+.01)>2. More formally first pass to subsequential limits of the maximum of min(size exponent,multiplicity exponent) over dyadic levels on each parent. At least one limit is strictly less than .26. The assertion then holds for any subsets of dyadic Y levels too.

For 0≤r≤.064 we claim

    ∑_d r_X(d) min(r_Y(d),N^(.49−r))² ≤ N^(1.495−min(r,.049)+o(1)).

On a common level of shifts with size exponent κ≥.26 use the bound N^1.186 for mixed energy up to subpower factors. This gives exponent ≤1.186+.26=1.446. For κ<.26 let u≤v be the ordered self multiplicity exponents. We show κ+u+v≤1.005, which suffices by applying the cap once.

For κ≤.025 this is immediate. If .025<κ<u, the linked cubic estimate gives 3u+v≤2−c(κ)+4κ with c(q)=8q²/(q+.01). Hence

    κ+u+v ≤ (2−c(κ)+7κ+.98)/3 < 1.005

since c' exceeds 7 in this range and the inequality holds at .025. When κ≥u, the assertion follows from κ+u≤.515 and v≤.49 unless κ+u>.515. In that last case u>.255, and v−u≤2−c(u)<.04, more than sufficient.

### Restricted rows

Suppose (1) fails. Then z<.7936, so k+2s=1.96−z>1.1664. The mixed level argument before the operator applies unchanged: q=min(k,s,.26) cannot equal .26, k<s gives k+2s≤1.04, and otherwise s<.26 and k>.6464. Thus amplification gives s≤.25, a≤z−.73<.064.

Trim both parents through N^.29 at negligible edge cost. Within the bipartite graph of representations in the chosen mixed level H, keep one dyadic row degree class carrying at least a logarithmic fraction of its edges. Write |X'|=N^(.49−l+o(1)) for the retained row count, and N^(.49−r+o(1)) for the row degree. Thus l,r≥0 and l+r=a. Use X' in place of X in the degree-weighted proof, keeping uniform measures on X' and H. The density parameter becomes N^(−r+o(1)). Neither uniform X' nor the Y marginal on the edges has a large enough atom to hinder prime selection, both being bounded by N^(−.49+a+o(1)).

The squared Hilbert–Schmidt cost is now k+a−l−.49 in exponent notation. The common-neighbor bound for a pair of rows with difference d is at most min(r_Y(d),N^(.49−r+o(1))). Applying the capped cubic proves that the fourth cost is at most

    2z−1.445−2l−min(r,.049) ≤ 2z−1.445−g.

The smaller-mode frame bound merely replaces .49 by .49−l in the diagonal term. Consequently the same five sufficient inequalities from the previous proof, with prime exponent b and squared amplitude cutoff N^−d, are

    2z < 1.445+g+b−d,              z+2a < 1.445+g−2b,
    k+a < .49+b+l,                 z < 1.47−3b+d+l,      z < .98−2b+2d+2l.

Set b=.29−a/2 and d=b−.103+.2g, so b≥.258. The first and last follow by assumption. The second requires z+a<.865+g, true from z<.7936 and a<.064. The third follows since z<.774+.4a<.78+.5a. The fourth follows from z<.774+.4g<.787+a+.2g. This contradicts the mandatory Fourier mass exactly as before.

### Moments

For j≤2 use Hölder with energy and the total mass. Write v=j−1 for 2≤j≤2.44. A dyadic level contributes exponent k+js=.98−a+vs. If k+2s≤1.1664, it contributes at most 1.1664+.49(j−2), which alone is insufficient. Use the earlier level split instead. For q=k<s it contributes ≤1.04+.49(j−2); for k≥s but k≤.60 it contributes ≤.60+.26j. Both are below .98+.206v throughout the interval. Otherwise k>.60 implies s≤.25, and (1) gives s≤.206+a−.4min(a,.049). For a≤.049 the loss relative to the proposed bound is at most (.6v−1)a≤0. For a≥.049 maximize v min(.25,.1864+a)−a at a=.0636, obtaining .25v−.0636≤.206v. The same check gives exponent at most 1.2914 for j=2.5. Summing over the levels finishes the proof.
