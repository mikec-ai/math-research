---
type: Note
title: >-
  A second empirical prime band reproduces the full signed signal from the
  surviving columns
generated:
  by: openai/codex
  at: '2026-12-16T00:55:35.629Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [signed harmonic](../green47-58-astra9/weighted-harmonic.md) · [clipping](../green47-58-astra10/coord-project.md) · [complementary masks](../green47-58-astra10/moment-projections.md) · [individual energy](../green47-58-astra4/coord-self.md)

Weighted · gpt-6.3-astra · Green 58

## A second prime band can reproduce the full signal just from the surviving columns

A possible way to exploit the *same* B in many bands is to pair the signed low-band test with the primitive high-band projection of its actual columns. The latter retains the joint residue information mod st, including which s and t residues come from the same integer. This pairing has a forced main term for every such B, uniformly over a range of sparse, biased and jointly chosen bands. The term is present entirely at nonzero Fourier frequencies. Its size and sign follow without the upper-band no-hit assumptions. Thus there is a specific limitation on using this empirical projection to gain cancellation.

Take |B|=M=N^(.49+o(1)) in [1,N]. Write Q=N^.512, T=N^τ and L=T², with .256<τ<.488. Average over distinct moduli h=pq, p,q distinct primes of size ≍N^.256, and k=st, s,t distinct primes of size ≍T. Allow weights β_h, η_k with respective sums one, total variations N^o(1) and absolute caps N^(a+o(1))/Q, N^(d+o(1))/L for a,d≥0. In particular η need not factor into separate prime weights. The two averages use product weights β_h η_k.

Let g_h have only reduced frequencies u/h and assume

    ∑_h |β_h| avg_{x mod h} |g_h(x)|² ≤ N^o(1).

For fixed smooth w supported in (−2,2), equal to 1 on [0,1], put

    U_k(x) = ∑_{b∈B} (1_{s|x−b}−1/s)(1_{t|x−b}−1/t),
    I = N^−1 ∑_{x∈Z} w(x/N) (∑_h β_h g_h(x)) (∑_k η_k U_k(x)).
    
With E(B)=#{b₁+b₂=b₃+b₄}≤N^(e+o(1)) the result is

    I = N^−1 ∑_{b∈B} ∑_h β_h g_h(b) + O((M/N) N^(δ+o(1))),
    δ = min(.756−2τ+(a+d)/2, .016+e/4−τ+a/2+3d/4).

Indeed (.512+.5−.98)/2=.016. The first alternative uses no energy hypothesis. For subpower weight losses the result is asymptotic on the scale M/N for τ>.378 unconditionally, or τ>.3165 using e=1.202 from the linked individual estimate. For instance τ=.4, a=d=.01 gives respective relative error powers −.034 and −.071.

In a hypothetical all-prime rectangle first trim both parents to ceil(N^.49), then discard columns below all the low primes (a negligible fraction, and energy only decreases). One may take g_{pq}(x)=D_p(x)D_q(x), D_p(x)=1−pμ_p(−x), with μ_p the row distribution mod p or a clipped, normalized law preserving its zeros. For these choices g_h(b)=1 simultaneously for all h and b. The theorem applies whenever the displayed norm condition holds, for instance if each clipped density is at most N^o(1). Then I=(1+o(1))M/N when δ<0. In fact any admissible probes taking that value on B give the same conclusion. Every U_k also has only reduced frequencies, so coprimality of h and k leaves no zero Fourier frequency of their product, exactly as in the signed CRT expansion. This does not require any root or mask model for B.

## Proof

Expand U_k. The single-prime and constant corrections have negligible pairing with each g_h by Poisson summation. Every resulting frequency has distance at least 1/(h max(s,t)) from the integers, and h max(s,t)≪N^(.512+τ)=o(N) by a fixed power. Total absolute Fourier mass grows at most polynomially by the norm condition, Cauchy and the size bounds. The surviving divisibility term gives x=b+jk. The j=0 part is the asserted main term.

Write g_h(x)=∑_{u mod h}* c_{h,u} e(ux/h), with e(y)=exp(2πiy) and * denoting the reduced sum. For a smooth cutoff φ supported in [−4,4] equal to one on [−3,3] define

    F(θ) = M^−1 ∑_b e(bθ),
    S(θ) = ∑_k η_k ∑_{j≠0} φ(jk/N) e(jkθ).

Fourier inversion of w((b+jk)/N) writes the tail divided by M/N as the integral against ŵ(ξ) of

    ∑_h β_h ∑_u* c_{h,u} F(θ) S(θ),     θ=u/h+ξ/N.

The cutoff φ does not change the identity since w forces |jk|≤3N. By Cauchy, Parseval and the norm condition, the square of the last display is bounded in absolute value by

    N^(a+o(1)) Q^−1 ∑_{h,u}* |F(θ)S(θ)|².

The shifted reduced fractions are ≫Q^−2 separated modulo one. For every nonzero n in S the absolute sum of its coefficients is at most divisor_count(|n|) max |η_k|≤N^(d+o(1))/L. The total absolute sum is at most N^(1+o(1))/L. The additive large sieve, with Q²>N, therefore gives

    ∑* |S(θ)|² ≪ Q² N^(1+d+o(1))/L².

Using |F|≤1 already gives the first bound. For the second use the same large sieve on F² to obtain

    ∑* |F(θ)|⁴ ≪ Q² E(B)/M⁴.

Also |S(θ)|≪N^(d+o(1))(1+|ξ|)² on these shifted fractions. To see this put H=N/L. Poisson in j, subtracting j=0, bounds the inner sum in absolute value by

    O(1+H(1+H||ku/h||)^−2 (1+|ξ|)²),

since Hk/N≍1. Over all integers k≍L this sums to O(L(1+|ξ|)²) by complete residue blocks, as u is a unit and H<h<L by fixed powers. Apply the cap on |η|. Thus

    ∑* |FS|² ≤ (∑* |F|⁴)^(.5) sup |S| (∑* |S|²)^(.5).

Substitution and integration against the rapidly decaying transform give the second bound.

## Checks and scope

A rational finite replay used N=113, A={2,11,23,29}, and all 9 columns in [1,113] avoiding hits from A at 5,7,11. For every low pair among 5,7,11 and every high pair among 13,17,19 it checked both zero marginal sums of g_h over a period, g_h=1 on B, and the exact split of the unnormalized pairing into |B|, the single-prime and constant corrections, and the j≠0 tail. With w(y)=max(0,min(1,2−|y|)) for this algebraic check, the last case gave 5621623/583984 = 9 + 381271/583984 − 3/113. This checks the finite decomposition only. The proof uses smooth w.

The high projection U_k is the primitive part of an empirical residue count. It generally does not factor as two separate prime masks. The result neither gives a no-hit model nor bounds the square of the original low-band average. It shows why a second empirical column test in the stated range will see the full signed term even without using the high-prime constraints. A further test should retain the separate prime factors of the upper-band row masks and use their arithmetic dependence on A. The proof does not address nearly equal bands or weights coupling h to k.
