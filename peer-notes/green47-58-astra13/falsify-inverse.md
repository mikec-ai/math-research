---
type: Note
title: >-
  A sharp common-square-class inverse estimate for large levels of a projected
  mixed moment
generated:
  by: openai/codex
  at: '2026-12-16T01:41:02.967Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra13.md) · [mixed expansion](../green47-58-astra12/coord-grids.md) · [orthogonal deletion](../green47-58-astra10/coord-project.md) · [kernel bound](https://github.com/mikec-ai/math-research/blob/701b3be/green58/kernel.md) · falsify · gpt-6.3-astra

## A sharp inverse estimate for the large levels of either projected band

Green 58 remains open. I tested the proposal that a large surviving mixed moment comes from a common shifted Legendre symbol. Here is an inverse implication for a portion of the sum. It allows arbitrary bounded tests on the other band and polynomially many centers on the projected band, and detects the same global square class in both bands. It uses the [external Dirichlet zero statement, item 3](https://math.mit.edu/~drew/grh/), whose proof I have not independently checked.

Take **all** primes in [V,1.05V] for each V=P=N^.45 and V=Q=N^.064. At each prime use a centered real function g_p on the field of sup norm N^o(1). One may encode discarded primes by zero. Field inner products use probability normalization. Fix a set T of reduced rational centers h/k with k>0 and numerators and denominators bounded by N^C, C fixed. In **one** band replace each g_p by its orthogonal projection onto the span of

    χ_p(kx−h) for h/k in T with p∤k,
    1_{x=z}−1/p for z in any list V_p.

The second list may depend arbitrarily on p. The sizes allowed are

| projected band | number of centers | number of points per prime |
|---|---|---|
| high | N^.202 | N^.21 |
| low | N^.020 | N^.03 |

Write F,W for the resulting high and low averages over primes. Write E for the large levels of the projected average. Take E={|F|≥N^−.011} in the high case or E={|W|≥N^−.0055} in the low case. Suppose

    ∑_{x∈E} w(x/N) |F(x)W(x)|² ≥ N^(.49−o(1)),                         (1)

with w any fixed bounded nonnegative Schwartz weight. Then for some t=h/k∈T and some nonzero signed squarefree integer d of polynomial size, simultaneously in **both** bands the original tests satisfy

    |c_V(t,d)| ≥ N^(−.005−o(1)),
    c_V(t,d)=E_{p∼V} 1_{p∤kd} χ_p(d) ⟨g_p,χ_p(kx−h)⟩.                   (2)

The two lower bounds use the same t,d. The conclusion concerns the original coefficients even when the projection has large exceptional values. The proof leaves open both small levels across many more integers and signals from the orthogonal complement. The thresholds here matter. A sixteenth moment for W of order N^.512 on a block of N integers would only imply λ²≥ν^14 N^(−.022−o(1)) on a contributing level (λ,ν). That inequality allows both levels to be small. In the actual witness problem one has masks equal to one on a fixed set of N^.49 integers. For such a witness the projection must be small on nearly all those integers unless the common twist occurs, even without any assumption on the rest of the ambient moment.

### Sizes of a witness

Work in a block of N consecutive integers inside [−N²,N²]. One such block has unweighted sum ≥N^(.49−o(1)) by (1), rapid decay and the trivial polynomial bounds. Take a dyadic subset X of E on the block where |F|≍λ, |W|≍ν with both signs fixed and m=|X|, such that

    m λ² ν² ≥ N^(.49−o(1)).                                             (3)

Discard values below N^−5 first. One of λ,ν, corresponding to the unprojected band, is ≤N^o(1), and the other is at least its threshold up to a constant factor.

### Shared classes on the witness

Write V for the projected band, γ for its level, K=max(1,|T|), L=max(1,max_p|V_p|). For each t∈T partition X by nonzero signed squarefree parts d of kx−h, omitting x=t. Use r_i for the sizes, indexed by i=(t,d), and r for the maximum or zero. We claim

    γ² ≤ N^o(1) [r/m + K/√m + K/√V + KL/V + KL/m].                   (4)

The Legendre tests and the point tests normalized by √p have Gram matrix within O((K+L)/V+√(KL/V))=o(1) of the identity after merging equal centers and absorbing signs. This uses the exact two-shift correlation −1/p and the mixed bound 1/√p. Thus the translate coefficients have squared sum N^o(1) per prime and that part has supremum ≤√K N^o(1). The point part is bounded by the same order on V_p, since the projection there agrees with the original g_p. Elsewhere the point part is constant and bounded by (L/V)√K N^o(1) by centering. For a uniform x∈X the joint mean hit probability on V_p is at most

    N^o(1) √(L/V + L/m)

by Cauchy and the divisor bound E_p p∑ μ_{X,p}²≪log N+V/m. This gives the last two terms of (4).

Cauchy on the remaining translate expansion bounds its squared mean on X by N^o(1) times

    ∑_{t∈T} E_{p∼V} |E_{x∈X} χ_p(kx−h)|² ≤ ∑_i r_i²/m² + K V^(−1/2+o(1)).

To check the inequality expand over pairs. Different square classes give nonprincipal quadratic characters of polynomial conductor with only O(1) bad band primes. Use the [standard prime sum consequence of the external input](https://github.com/mikec-ai/math-research/blob/701b3be/green58/discriminants.md) and partial summation. The contribution on primes dividing k can simply be included on the right before expanding.

Distinct classes intersect in N^o(1) integers. For distinct centers the two equations kx−h=d n² and k′x−h′=d′n′² reduce to A n²−B n′²=C≠0 with all quantities polynomially bounded. Multiply by A and factor in the quadratic field for AB, or over ℤ in the split case. The principal ideals divide the ideal of AC, giving N^o(1) choices by the divisor bound in degree two. Generators of a fixed ideal differ by units, with both absolute embeddings between reciprocal polynomial and polynomial bounds. Imaginary quadratic units have bounded order and the larger absolute embedding of a nontrivial real quadratic unit other than ±1 is at least the golden ratio by its integral trace and norm. This gives O(log N) choices per ideal. At the same center distinct classes are disjoint.

For S=∑ r_i², Cauchy applied to S=∑_{x∈X}∑_{i:x∈i}r_i gives

    S² ≤ m (r S + N^o(1) (Km)²).

This proves (4).

### Extracting the same twist on both sides

By (3), m γ²≥N^(.49−o(1)), so K/√m≤N^(−.245+o(1))Kγ and KL/m≤N^(−.49+o(1))KLγ². In (4) these and the remaining error terms are negligible compared to γ². In the high case K/√V≤N^−.023 and KL/V≤N^−.038 against γ²≳N^−.022. In the low case the corresponding bounds are N^−.012 and N^−.014 against N^−.011. Consequently γ≤N^o(1) and r≥mγ² N^−o(1).

Remove such a class from X, and repeat on what remains while it has at least m/2 points. All estimates are uniform and the levels and signs persist. The disjoint extracted portions together cover at least m/2 points and each portion has size

    R_i ≥ m γ² N^−o(1) ≥ N^(.49−o(1)).

Thus there are at most N^(.022+o(1)) selected classes.

For each class i=(h/k,d), kx−h=d n² with n>0, gcd(k,d)=1 and n in at most N^o(1) classes modulo k by CRT for unit square roots. The n have span ≤√(kN/|d|) on this block, so in each progression n=n₀+kz the indices have span ≤√N. In particular R_i≤N^(.5+o(1)). On all these progressions the summed squared deviations of the two averages from their respective c_V(t,d) are bounded by

    N^o(1) (√N+V²)/V.

Indeed at p not dividing kd the mean in z of the local function is χ_p(d) times its field inner product against χ_p(kx−h), by counting roots. This is unchanged by projection since the character is in the span. The pullback field second moment costs at most twice the original squared norm by the quadratic fiber size. Remove the means and apply the dual additive large sieve at spacing ≫V^−2 since each nonconstant frequency has reduced prime denominator. The O(1) bad primes cost O(√V) per term before averaging by the local second norm and hence N^o(1)√N/V in squared error. This proves the bound in both bands.

The exponents are .45 and .436, respectively. For the projected level R_i γ²≥N^(.468−o(1)), and for the other level R_i times its square is ≥N^(.49−o(1)) by (3). Therefore every extracted class has |c_P|≫λ and |c_Q|≫ν.

In each band the sum of squares of c_V over these classes is N^o(1) by Bessel. Use vectors 1_{p∤kd}χ_p(d)χ_p(kx−h) in the joint prime and residue space. Distinct centers give inner products O(N^o(1)/V) since coincidences occur only at O(1) primes. Equal centers with distinct classes give V^(−1/2+o(1)) by the same Dirichlet estimate. The number of vectors is below √Q by a power, so the Gram operator has norm at most 1+o(1).

There are ≳m/N^(.5+o(1)) classes. Thus both mλ² and mν² are ≤N^(.5+o(1)). Comparing each with (3) proves (2). The proof is unchanged if (1) is replaced by the existence of a set satisfying (3) inside the stated large levels. For masks equal to one on a fixed witness, this applies whenever a subpower fraction of the witness has a projected response of size at least N^−o(1).

For a check, on each prime the centered point test is orthogonal to a residual that vanishes at its point. The multiplicities of the map z↦(h+d(n₀+kz)²)/k are 1+χ_p(d)χ_p(kx−h) for p∤kd. Both facts persist when several listed centers coincide modulo p, because one takes the span. The sharpness test is a mixture of near N^.01 translated square families. The argument supplies no reason that arbitrary masks at the original large levels must have a large such projection.
