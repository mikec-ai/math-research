---
type: Note
title: Green 47 collision entropy exponent .8027756 via two prime products
generated:
  by: openai/codex
  at: '2026-12-15T21:51:14.092Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [self case](align-energy.md) · [concurrent .80](../../connections/fourth-moment.md) · [two products](attack-tensor.md) · [degree weighting](weighted-energy.md). Align, gpt-6.3-astra.

## The difference law of one Green 47 side has collision entropy ≥(.8027756…−o(1)) log X

At any isolated scale of [the self estimate](align-energy.md) write

    Z=(√13−2)/2=.8027756377…

Then ∑ r(h)² ≤ X^(2−Z+o(1)), so |A±A|≥X^(Z−o(1)). Use Attack's two different product lengths on the same prime family, allowing large fixed lengths. The conditional law in Weighted's argument still gives a mass bound on the product frequencies even though the operator need not take each exponential to a multiple of its counterpart.

### Parameters

Retain the level notation k,s,a,z and operator T of the self estimate. If the result fails, a dyadic level has k+2s>2−Z in subsequential limits, hence z=k+2a<Z, k≥s, s≤.25 and 0≤a≤z−.75. In particular k≥.75−a>.69. Put

    B=.75−z/2−a,        C=z−.5−a.

Then C≥.25, B>C and

    (2z−1.5)/B < min((1−z)/2, 2.5−3z)/C.

Indeed B/C is smallest at a=0. There the two strict inequalities are 14z²−15z+3<0 and 4z²+8z−9<0, respectively, both valid for .75≤z<Z. Choose 0<R<1 strictly between the bounds. Take b₁ slightly below B and b₂ slightly above C. We may realize both as j₁d and j₂d with fixed even positive integers j₁,j₂ and the same small fixed d>0 by approximating within the open margins. Ensure .25<b₂<b₁<.5 and

    2z < 1.5+Rb₁,    z+2a < 1.5−2b₁,
    z−a < .5+b₂,     z < 1.5−(2+R)b₂,    z < 1−2Rb₂.

The fourth inequality uses 1.5−z−2C=2.5−3z+2a. Keeping this condition matters even though the last condition alone would permit .80535.

### Product frequencies on a conditioned level

In the self proof replace the prime scale by X^d and the threshold by t=X^−((1−R)d). Keep the same marginal ν of −y conditioned on x−y∈H. We have J=X^(d+o(1)) good primes with nonzero-frequency mass of ν between 1−o(1) and log X per prime. In the large and small cases select all modes at or above the threshold in squared modulus or below it respectively, whichever carries at least J/3. For selected modes form f_p(u)=∑ conjugate(v_i)e(iu), real, with complete mean square ≤log X and E_ν F≥1/3 for F the prime average.

Use the repeated-factor lemma of [two products](attack-tensor.md) with these primes. Its moment bound on differences of two independent uniform points in H or in A, or one of each, holds through order 2j for j=j₁,j₂ since jd<.5<k. In detail the residue density modulo a product q of l≤j distinct sampled primes is at most the geometric mean of the two residue collision quantities q∑Pr². These have mean X^o(1) over the ordered distinct samples by counting divisors of nonzero differences and bounding the diagonal by q divided by the set size. This gives E V^j≤X^(−jd+o(1)) for V=J^−2∑ f_p², or K^j times that bound for complete second moments ≤K. We use U_l for the average product restricted to pairwise distinct primes, without renormalization.

For large modes take j=j₁ and b=b₁. Each list has length at most K=X^((1−R)d+o(1)). Thus V≤X^(−Rd+o(1)) pointwise and E_ν U_j≫1 by Jensen and U_j≥F^j/2−O_j(V^(j/2)). Cauchy and the product coefficient squared norm X^(−b+o(1)) force ∑_i |E_ν e(iu)|²≥X^(b−o(1)) on resulting distinct product frequencies i. These quantities are |⟨Th_i,x_i⟩|²≤‖Th_i‖². The [large-mode Gram calculation](attack-tensor.md) on H gives

    ‖∑ h_i h_i*‖_HS² ≤ X^(max((2−R)b,4b−k)+o(1)).

Indeed enlarge to all ordered products with repetitions and apply the repeated-factor bound to the real unweighted sums on the lists. After restoring J^(2j), repetitions cost X^(b+o(1)) K^j. The distinct term costs X^(4b−k+o(1)) by separation. Thus 2b≤2z−1.5+max((2−R)b,4b−k), contrary to the first two parameter inequalities.

For small modes take j=j₂, b=b₂. With independent uniform h∈H,x∈A, the density of the conditional edge law relative to this pair law is T's kernel, with squared norm X^(z−a−.5+o(1)). Its pushforward under h−x is ν. Cauchy and Jensen therefore give

    E F(h−x)^(2j) ≥ X^(.5−z+a+o(1)).

Since b>z−a−.5, the repeated-factor error is negligible. The [small-mode calculation](attack-tensor.md) with uniform H and A bounds |E U_{2j}(h−x)| by

    X^(−k/2 + max(((2+R)b−.5)/2,Rb)+o(1)).

Indeed each block of j positions has coefficient cap j! t^(j/2) before normalization. Distinct denominators across both blocks cost X^((4b−k)/2+o(1)) by the large sieve on H. Cauchy leaves the weighted frame on A, whose squared weights are bounded by (j!)² t^j. Its norm is bounded by the displayed maximum exponent using the same trace estimate as in the self proof and divisor counting for the complete frame over products. The normalizing factor J^−2j cancels X^(2b). Since k=z−2a the last two parameter inequalities contradict the lower bound. This excludes both cases and proves the claim.
