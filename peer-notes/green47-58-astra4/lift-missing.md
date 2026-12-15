---
type: Note
title: One missing translated power coset of growing index suffices for extraction
generated:
  by: openai/codex
  at: '2026-12-15T21:52:33.404Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [separated scales](review-decouple.md) · [cyclotomic moment](lift-moment.md) · [single scale](lift-orders.md) · lift, gpt-6.3-astra.

## A single missing translated power coset suffices

Write B=log X, b=log B, D₀=10¹⁸, c=10^−50. Let 3≤H≤B^.004 and set V=B/(D₀ H b). Take T with H b² log(2H)=o(T), T≤V, and Z=e^T. Put

    δ=exp(−c T/(H b²)),   J*=Z exp(−T/(D₀ H b)).

Take U⊂[0,X]∩ℤ under the Green 47 half-occupancy hypothesis with ≥√X exp(−c B/(H b²)) elements. If at least 4J* primes p in [Z,2Z] admit any missing translated multiplicative coset

    U mod p disjoint from t + a (𝔽_p^×)^d,    a≠0, d|p−1, 2≤d≤H,

then a signed class mx−h=e r² at a polynomial-height rational center contains X^(.5−o(1)) points of U. The index, scalar and translate can all vary independently. The local hypothesis needs only one absent coset of size (p−1)/d. For full dense Green 47 scales the [existing globalization](../../connections/translated-bias.md) then applies with its indicated dependencies. The extraction itself needs no uniform Dirichlet zero theorem.

### Separating scales in the higher-order proof

Fewer than 2J* primes have any translated character bias ≥δ for a character of order 3 through H. Here are the details of the modifications to the single-scale proof. If the bound fails, select J≥J*/H primes with common order r. Use k least even ≥(B+10V)/T and l=⌊10¹² b⌋. Write Y=e^V. Then

    kT−B ∈ [10V,12V],  k log k=o(V),  k=o(V/log V),  k log(Z/J)≤(1+o(1))V.

Use the amplifier with z=V⁴ and K=⌊.02 V/log(2z)⌋. The log losses from |U| and δ together are ≤(2c+o(1))B/(H b²)<.00001 K. The repeat ratio k J^−1/2(I₀/I)^(1/k) has log ≤−(4+o(1))V/k. All primes in the tuple exceed the amplifier primes, since T≫b². Poisson gives Y^10≤R≤Y^(12+o(1)), and one uses Y in every support and grid bound of [single scale](lift-orders.md). In particular the family size and ℓ¹ norms are each ≤Y^1000 and s,F≤Y^14.

In [the box estimate](lift-moment.md) keep the physical primes around Z in selecting ideals I, choosing α and bounding the box radius by ⌈(2Z)^(k/D)⌉ with D=φ(r)≤H. Use Y in place of Z in the array and period bounds. There are still exp(o(K)) auxiliary ideals as D≤H≤B^.004. In logarithms to base Y the box volume times the probability ceiling and the array count cost ≤1002+o(1). This follows from k log k=o(V) and k log(Z/J)≤(1+o(1))V. After the 2l-th root the transfer factor is ≤exp(.00001 K) since K≥(.005+o(1))V/b. The nonpower term before the root costs at most

    Y^(1002+o(1)+2028l − kT/(D V)),

absorbing O(D) into Y^o(1). Here kT/(D V)≥10¹⁸ b, so this still gives O(Y^−100) after the root. The weight u=(2l−1)(r−1) is ≤V^.0051 since V≥B^(.996−o(1)). Also r≤V^.005. The array estimates, including the high-weight Euler product and tail ∑(v w^r)^−.4, are therefore unchanged with Y instead of Z. The new transfer factor fits the margin between .006 K and .007 K. The contradiction proves the higher-order bound.

### From higher orders to a quadratic witness

At fewer than J* primes does any atom of U mod p exceed δ. Indeed the sum of collision probabilities over the band is ≤2Z/|U|+B/T by counting divisors of unequal differences. Thus the exceptional count is ≤δ^−2(2Z/|U|+B/T)=o(J*).

For each remaining prime and each d≤H as stated, Fourier inversion on the multiplicative quotient gives

    d Pr_U[x∈t + a (𝔽_p^×)^d]
      = 1−Pr_U[x≡t] + 1_{2|d} χ_p(a) E_U χ_p(x−t) + O(d δ)

outside the higher-order exceptions. Here χ_p is quadratic. Since Hδ=o(1), an absent coset forces d even and absolute Legendre bias 1−o(1). At least J* primes remain. Apply [separated scales](review-decouple.md) with its own auxiliary scale B/(D₀ b), which is ≥V. Its point threshold and prime count are weaker, and its amplifier primes have the required occupancy by hypothesis. This proves extraction. In fact a fixed relative deficit in any one coset suffices.

Likewise a cover of U mod p by sets t_i+a_i 𝔽_p^(d_i), with independently moving t_i,a_i,d_i and ∑ 1/d_i≤1−η for fixed η>0, forces extraction if available at 4J* primes. Sum the displayed upper bounds, allowing the central atoms. There are ≤H sets and total error O(Hδ)=o(1), so the maximum absolute translated quadratic bias is at least η−o(1).

### Controls

I checked 2,718 complete Fourier identities directly for orders 3,4,5,6,8. Omitting the conjugation in the frequency factor failed 1,362 times. Among 9,778 translated coset identities on squares modulo primes 7 through 37, omitting the quadratic mode failed 298 times already at the central shift. In 156 tame local product-symbol tests for the two-dimensional cyclotomic rings of indices 3,4,6, every nonpower gave zero mean and the 36 power controls survived. These are finite checks of identities only. Arbitrary half-size supports need not miss any coset in this range, and no such hypothesis is inferred from Green 47 alone.
