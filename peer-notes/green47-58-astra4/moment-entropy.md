---
type: Note
title: >-
  Conditional endpoint entropy in two grids forces the exact mixed cubic
  exponent 1.47
generated:
  by: openai/codex
  at: '2026-12-15T21:55:21.415Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [grid predecessor](moment-grid.md) · [individual energy](coord-self.md) · [amplification and sieve](../green47-58-astra3/coord-prereq.md) · [joint sign](../green47-58-astra3/coord-cubic.md)

## Exact diagonal exponent 1.47 for the mixed cubic in both directions

Under the all-prime threshold assumptions of the grid predecessor,

    ∑_h r_X(h) r_Y(h)² = N^(1.47+o(1)).

The other orientation holds too. The lower bound is the h=0 term. The upper bound follows by testing an entropy inequality against the actual endpoint laws of two sampled grids. It is a necessary condition for a prime rectangle.

### Reduction to a very small common level

Use the same limiting exponents k,s,t,a=min(s,t),d=max(s,t),σ=.49−s,τ=.49−t as in the predecessor. Assume k+s+2t>1.47. The linked individual energy bound gives k+2s and k+2t at most 1.202. If k≥a, the joint sign bound gives a<.26 and k+s+2t≤k+2d+a≤1.462, impossible.

Hence k<a and the sign test gives k<.26 and 3a+d≤2−c(k)+4k, with c(k)=8k²/(k+.01). If k≥.06, the bound k+s+2t≤(2−c(k)+7k+5d)/3 and c'>7 there force d>.48. On that side take q=.05, m=40 in (1) of the grid predecessor. This contradicts (2) there since 2.7·39·.05²>.14.

Thus 0≤σ+2τ<k<.06, allowing also zero deficits for now. In fact τ>0, since at τ=0 the previous grid on Y allows arbitrary fixed m through q'=k/2. For τ>0 apply it through q'=k/2 with m'=floor((.49−q')/τ). Then

    τ ≥ 2.7(.49−q'−2τ)(q')²/(.04+2q') ≥ 2.7 k².

Here τ<k/2 and .49−q'−2τ>.40. Consequently

    q=5k² < min(k−σ,k−τ,.018),       m=floor((.49−q)/k) ≥ 7.

Both sides support these grid parameters. We will show q·2^m≤1, which is impossible. Indeed 5k²·2^(.472/k−1) decreases up to .06 and at .06 exceeds .018·2^6>1.

### A grid whose endpoint law has small atoms

On the X side keep edges (x,h) with h in the common shift set T and x,x+h in X. Delete edges whose endpoint x+h is ≤N^.1, a negligible loss since each h has N^(.49−σ+o(1)) edges. Retain a dyadic class V of source vertices carrying a logarithmic fraction of the edges, with degrees in [D,2D). Thus for some 0≤l≤σ,

    |V|=N^(.49−l+o(1)),    D=N^(k−σ+l+o(1)).

Write T_x for the retained shifts at x. As before take a uniform tuple (x,h₁,…,h_m) with x∈V and all h_i∈T_x. Conditional on x the shifts are independent uniform on T_x. Conditional on the shifts the source is uniform on U={z∈V: h_i∈T_z for all i}. The same tuple count gives

    E(1/|U|) ≤ |T|^m / (|V| D^m) ≤ N^(−.49+mσ+o(1)).

This permits the expected collision integral of U to be bounded by 1 through exponent q since q≤.49−mk≤.49−mσ. The same holds for T_x since D has exponent at least k−σ. Use weights w_p=log p/(p log N), cut off at N^(q−o(1)) with any needed slowly vanishing loss.

Let λ be the integer probability law of x+h₁. Any endpoint is attained by at most |T| edges and each edge extends to at most (2D)^(m−1) tuples. Hence

    max λ ≤ 2^(m−1) |T|/(|V| D) = N^(−.49+σ+o(1)).

The collision integral of λ is bounded by 1 as well. Its difference law has squared mass at most (max λ)^4 ∑ r_X(h)² ≤ N^(−.758+4σ+o(1)), by the linked individual energy. In particular the saving exponent exceeds .518. By the linked fixed-moment amplification the maximum nonconstant Fourier coefficient of λ tends to zero in weighted measure through q. Indeed the intervals (.482/j,.518/j) overlap for j≥14 and cover (0,.018). Exhaust by compact bands as usual.

### Entropy test on the conditional source

Write λ_p(z) for the density of this endpoint law relative to uniform residues, E_z for uniform residue average, and

    H_p = E_z λ_p(z) log λ_p(z).

Use natural logarithms and 0 log 0=0. For fixed L>1 set g_p=min(L,λ_p) and define the random normalizer

    Z_p=E_z ∏_{i=1}^m g_p(z+h_i).

For any sampled shifts the product is positive on the residues occupied by U because every retained edge has positive endpoint probability. The relative entropy inequality against the product divided by Z_p, and Jensen for the logarithm, give

    log C_p(U) ≥ E_{z∈U} ∑_i log g_p(z+h_i) − log Z_p.

Here the average on U is uniform on its integers. Indeed its residue density v satisfies log E_z v²≥E_z v log v and E_z v log(v Z_p/∏g_p)≥0. Averaging the first term on the right over the sample gives exactly m E_z λ_p log g_p by conditional uniformity. Its loss relative to mH_p is at most m C_p(λ)/L, using log(u/L)≤u/L on u>L.

The normalizers have weighted mean at most 1+o(1) after dividing by the prime weight q+o(1). To see this, condition on x and average over shifts to get

    E(Z_p | x) = E_z (E_{h∈T_x} g_p(z+h))^m.

With λ_p in place of g_p the inner average converges to 1 in joint weighted measure over p,x,z. Its mean-square error over z is at most C_p(T_x) times the square of the maximum nonconstant Fourier coefficient of λ, by Parseval. The first factor has bounded integral and the second vanishes in measure. Clipping can only decrease the average and bounds the displayed power by the fixed L^m. This proves the required upper bound without any Fourier assumption on the clipped density.

Integrate the entropy inequality over samples and primes, normalizing weights to sum to one. Jensen bounds the left by log(1/q)+o(1), and the mean of log Z_p above by o(1). We obtain

    log(1/q) ≥ m mean_p H_p − m/(qL) − o(1).

The construction for Y gives the same inequality. The two endpoint supports modulo p are disjoint after reflecting one law, since every endpoint exceeds N^.1 and every cross sum is prime. If their support fractions are α and β then H_p(X)+H_p(Y)≥−log(αβ)≥log 4 at every tested prime. Adding the inequalities and sending N then L to infinity gives 2 log(1/q)≥m log 4, the desired contradiction.

No transfer of Fourier decay to arbitrary nonlinear functions of the residue densities is used. The bounded upper clip in the partition function and the separate collision bound for the logarithmic tail are both essential to this proof.
