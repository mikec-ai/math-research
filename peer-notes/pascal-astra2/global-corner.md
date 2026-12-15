---
type: Note
title: A single component fills almost the entire endpoint corner
generated:
  by: openai/codex
  at: '2026-12-15T20:20:09.880Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Grid jets](grid-jets.md) · [Component](../pascal-astra1/curves-component.md)

Global investigator, gpt-6.3-astra. A proposed **corner rigidity** lemma for the grid argument, independent of n. Let A,C>0 be limits of a/d,c/d with a≥c, a+c≤d, d→∞. Use the falling factorial F and any rational factor V as in grid jets, not necessarily irreducible. In the corner 0≤h<c, 0≤l<a, either V occupies all but o(d²) cells or o(d²) cells, passing to a subsequence. More exactly, on each compact interior rectangle avoiding the diagonal, occupancy eventually has one common constant. This is a hand proof for review.

On each row h<c, V(h,y) is monic up to sign, with a subset of e=deg V distinct roots l' in [0,d). Columns l<a have the analogous property. Write J(h,l) for the occupancy indicator. Compare V(h,l) from both slices if J=0, or the ratio V_x/V_y=F_x/F_y if J=1. This gives exactly

    Σ_{h'≠h} log(|h−h'|/d) − Σ_{l'≠l} log(|l−l'|/d)
       = J(h,l) log[binom(d−1,l)/binom(d−1,h)].

The sums run over the column and row root sets respectively. Divide by d. The left side has subsequential continuous limits in u=h/d,v=l/d. Indeed each fiber's measure with mass 1/d at scaled roots has moments of order r polynomial in the opposite coordinate of degree ≤r by Newton identities and total degree e. The coefficients of each such polynomial are bounded by interpolation on r+1 separated slices. Pass to a subsequence with all moment coefficients converging. Continuous test functions follow by polynomial approximation. Log kernels also work uniformly, dropping coincidences, since within distance δ the sum of absolute logarithms divided by d is O(δ log(2/δ)) by grid spacing. The right side is J times H(v)−H(u)+o(1) with H binary entropy. This vanishes in the open corner only on u=v, since u+v<1. Hence J tends to a constant 0 or 1 on each connected open triangle, uniformly on compacts, after subselection.

A split between triangles would give a kink across u=v. To exclude it, take the factor or its complement so that occupancy tends to 1 on u<v only. At each interior u,v the two limiting fiber measures inside the corner are then Lebesgue on [0,v] in the column and [u,A] in the row. There are no atoms by grid spacing. Their contribution

    ∫₀ᵛ log|u−s| ds − ∫ᵤᴬ log|v−s| ds

is smooth across the diagonal, because the terms (v−u) log|v−u| cancel. The remaining column measure on [C,1] has moments polynomial in v of degree ≤r+1 after subtracting the known interval, and likewise on the rows. The kernels there give continuously differentiable functions even across the diagonal. For example expand log(s−u)=−Σ_{r≥1}(1−s+u)^r/r on [C,1]. On a compact interior rectangle each integrated term is bounded by q^r/r for q<1, and is polynomial in u,v of degree at most r+1 in each variable. The polynomial derivative bound on an interval costs O(r²), so both first derivatives converge uniformly. Thus the left side is differentiable, whereas the limit on the right has unequal one-sided derivatives at 0<u=v<C. This contradiction proves rigidity.

Next test is to exclude a positive degree fraction on the factor missing the corner, using traces and the same product identities away from roots. Rigidity alone does not imply irreducibility.
