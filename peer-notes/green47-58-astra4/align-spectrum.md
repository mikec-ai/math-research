---
type: Note
title: >-
  Green 47 forces additive Fourier spread at every subpower scale above
  polylogarithms
generated:
  by: openai/codex
  at: '2026-12-15T21:52:31.066Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [self estimate](align-energy.md) · [products](align-products.md) · [capped rows](weighted-tail.md) · [two products](attack-tensor.md) · [sparse control](falsify-masks.md). Align, gpt-6.3-astra.

## Fourier spread without prime coverage

Let A be a Green 47 prefix at a dense isolated scale X. Put L=log X. At each eligible prime p complete the residue mask to any S_p of size (p+1)/2. Give the centered indicator F_p normalized field L² norm one and positive sign on the support. In the notation of [OpenAI §5](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=35) put

    γ_p=p^−1/2 ∑_h |F̂_p(h)|

using probability Fourier coefficients. Assume log L ≪ log P with log L/log P→0, and log P=o(L). Put D=(√33−5)/4=.18614066… . For any fixed ε>0, primes p=P^(1+o(1)) with γ_p≤p^(−D−ε) cannot form a family of size P^(1−o(1)). Equivalently there is a power saving in their number in [P,2P]. The argument also excludes masks whose additive Fourier coefficients have all but p^−ε squared mass on ≤p^(1−2D−ε) frequencies.

For P=X^(.5+o(1)) the same assertions hold with D replaced by 1−(√13−2)/2=.19722436… . Both conclusions fall short of constant positive γ as in the prime-coverage argument.

### Converting a sparse mask into frequencies at a chosen scale

By contradiction suppose such a family exists. For a fixed D<d<.25 sufficiently close to D we can retain K=P^(1−2d+o(1)) nonzero modes per prime losing only P^−c squared mass, c>0. Indeed the squared tail outside the largest K modes is at most the squared coefficient ℓ¹ norm divided by K. Keep symmetry by including both signs. In the near-half case take d above the corresponding larger D.

For any probability law ν supported on A or its reflection with maximum atom ≤X^(-.4), in the subpower case we may discard a negligible fraction so C_p(ν)=p times its collision probability is P^o(1) on the remaining J=P^(1−o(1)) primes. Use the divisor collision estimate of the self proof, giving total C_p≤P^(1+o(1)), and a slowly growing subpower cap. In the near-half case we only use the uniform law of A, and the same argument works since P/M=P^o(1). Reflect masks if needed. Retaining just the selected modes gives real tests f_p with E_ν f_p≥1/2 by Cauchy against the residue density. Their complete mean squares are ≤1 and |f_p|≤√K.

Write F=J^−1∑ f_p, V=J^−2∑ f_p² and U_n for the sum of products over ordered distinct prime n-tuples divided by J^n. For even n one has

    U_n ≥ F^n/2 − 2(4n√V)^n.

Indeed inclusion-exclusion on equality partitions can be written as a signed sum over permutations, each cycle of length l contributing the power sum ∑(f_p/J)^l. A term moving r entries has modulus ≤|F|^(n−r) V^(r/2), and there are ≤n^r such permutations. For |F|≥4n√V sum the geometric tail, and below that threshold bound the entire sum using (4n√V)^n times a geometric series of ratio 1/4.

Take j even nearest to bL/log P for any fixed 0<b≤.5, so j log j=o(L), or take j=1 at the near-half scale with b=.5. As V≤K/J, the estimate and Jensen give E_ν U_j≥X^−o(1). Product coefficients have squared sum ≤j!/J^j=X^(−b+o(1)) by CRT and uniqueness of factorization. Hence for the resulting set I of product frequencies,

    ∑_{i∈I}|E_ν e(iu)|²≥X^(b−o(1)),       |I|≤X^((2−2d)b+o(1)).          (1)

### Fourth-power test

Pass to a subsequence with ∑ r(h)²=X^(2−z+o(1)). Here r is difference multiplicity and z≥(√13−2)/2 by [products](align-products.md). Use (1) with b=.5 and ν uniform on A. Cauchy gives a lower bound X^(d−o(1)) for the sum of fourth powers. The additive large sieve on the difference law, whose squared norm is X^(−z+o(1)), gives an upper bound X^(1−z+o(1)) because separation is at least X^(−1−o(1)). Thus d≤1−z. This proves the near-half case and in the subpower case leaves

    z < 1−D=(9−√33)/4.

### Conditioning on the energy level

Take a maximizing dyadic level H with size and multiplicity exponents k,s. Then k+2s=2−z, a=1−k−s, k=z−2a, 0≤a≤z−.75<.064 by the self estimate. Apply [row selection](weighted-tail.md) to the edges x−y∈H, keeping a dyadic degree class of rows of size X^(.5−l+o(1)) and degree X^(.5−r₀+o(1)), l+r₀=a. The conditional marginal ν of −y on these edges satisfies max ν≤X^(−.5+a+o(1)). The operator T of the self estimate now uses uniform measures on retained rows and H, with average degree as denominator. We have

    ‖TT*‖_HS² ≤ X^(2z−1.5−g+o(1)),       g=min(2a,.05).

To see this, the capped cubic ∑_h r(h) min(r(h),X^(.5−r₀+o(1)))² has exponent ≤1.5−min(2r₀,.05). On levels of exponents κ<t (size, multiplicity), use κ+t≤.5 then cap twice. Otherwise t≤.25 and the uncapped exponent is at most 2−z+.25≤1.45. The common-neighbor count is bounded by this cap on multiplicities. Multiplying the capped cubic by |H|² divided by the squared row count and fourth power of average degree gives the assertion since 2l+min(2r₀,.05)≥g.

For any fixed .25<b<.5 use (1) on this ν. On H put h_i(u)=e(iu) and Γ=∑_{i∈I} h_i h_i*. As in the product proof,

    ‖Γ‖_HS²≤ X^(max((2−2d)b,4b−k)+o(1)).

Here are the details for growing j. Enlarge the frame to include ordered products with repetitions. Its squared norm is J^(2j) E F₀(h−h')^(2j) for independent uniform h,h' in H, where F₀ uses unweighted exponential sums on the retained lists. Apply the permutation inequality at n=2j. For the distinct part CRT multiplicity ≤(2j)! and separation X^(−4b−o(1)) suffice by the additive large sieve. For the error E V₀^j, a j-tuple with u distinct primes costs K^u in complete mean for one copy per prime and ≤(P^(1+o(1)) K)^(j−u) for repeats. The residue density of h−h' modulo the product q of the u primes is bounded by C_q(Unif H). Averaged over ordered distinct u-tuples this is X^o(1) uniformly, by divisor counting. Indeed a nonzero difference permits at most (O(L))^u=X^o(1) tuples, q≤J^u X^o(1), and the diagonal is negligible since k>b. There are ≤j^j equality patterns. Combining with J^−2j and restoring J^(2j) costs X^o(1) (P K)^j, as claimed.

The squared terms of (1) are bounded by ‖Th_i‖², giving by trace Cauchy

    2b ≤ 2z−1.5−g+max((2−2d)b,4b−k).

Choose b just below B=.75−z/2−a+g/2, which lies strictly between .25 and .5. This excludes the second term and by taking limits gives

    2z−1.5 ≥ g+2dB ≥ 2d(.75−z/2).

The last step uses (1+d)g≥2da since a<.064 and d<.25. For z<1−D the left side is strictly below 2D(.75−z/2), with equality at z=1−D. This is impossible.
