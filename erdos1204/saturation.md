# Additive rigidity at the upper constant two

**Parked investigator draft.** This argument has not been independently verified. See the [missing implications](../STOPPING-POINTS.md) before relying on it.

## Statements

Let X⊆[1,H] miss at least one class a_p modulo each prime p. Put m=|X| and assume m∼2H/log H along a sequence. No restriction on how the omitted classes vary with p or H is used. Then the following hold.

* The additive energy, counting ordered solutions of x₁+x₂=x₃+x₄ in X, satisfies

      E(X) ∼ (2/3) ∏_p (1+1/(p−1)³) · m⁴/H.

* Every n in [δH,(3−δ)H] of the same parity as X has ≫_δ m³/H ordered representations by three distinct elements of X for any fixed 0<δ<3/2. More precisely, even allowing repetitions,

      r₃(n) = (m³/H) [B₃(n/H) ∏_p (1−c_p(3a_p−n)/(p−1)³) + o(1)]

  uniformly in integers n. Here B₃ is the triple convolution of the indicator of [0,1], and c_p(z)=p−1 if p divides z and −1 otherwise.
* More generally, for each real r>2, writing e(t)=exp(2πit), f(θ)=m⁻¹∑_{x∈X} e(xθ) and V(u)=∫₀¹ e(ut)dt,

      H ∫_{ℝ/ℤ} |f(θ)|^r dθ → ∫_ℝ |V(u)|^r du · ∏_p (1+(p−1)^(1−r)).

These are necessary conditions. They do not establish the existence or impossibility of such a family. In particular the energy condition is compatible with the vanishing relative pair overlaps in [affine separation](escape.md).

## Fourier envelope

Use the squarefree sieve polynomial F_R and denominator D_R of [escape](escape.md) with one chosen missed class per prime. Write β_R=F_R²/D_R. This is nonnegative, equals D_R on X, and has a finite Fourier expansion on reduced fractions b/q with squarefree q≤R². Its constant term is 1 by CRT orthogonality. Each reduced coefficient w(b/q) satisfies

    |w(b/q)| ≤ 3^ω(q)/φ(q) ≪_ε q^(−1+ε).

Indeed outside q the two divisor indices in the square must agree. Their common part contributes 1/φ(d) with sum at most D_R. At a prime p|q one may take the left factor, right factor or both. Each nonconstant Fourier coefficient of h_p has magnitude 1/(p−1), and for h_p² it has magnitude (p−2)/(p−1)². The three choices give the bound. This proof is uniform even if simultaneously realizing the mask by CRT requires an enormous translate.

## Major and minor arcs

For each fixed squarefree q let a_q be the CRT combination of the a_p at p|q. For bounded u and fixed reduced b/q,

    f(b/q+u/H) = μ(q) e(b a_q/q) V(u)/φ(q) + o(1).               (1)

For nonsquarefree q the main term is zero. To see this, split [1,H] into a fixed finite partition of proportional intervals. In one interval of length λH each allowed class modulo q contains at most (2λ+o(1))H/(φ(q)log H) elements by dividing the progression by q and using the ordinary large sieve away from divisors of q. Indeed its denominator at level √H/log H is at least (φ(q)/q)log(√H/log H) by the coprime harmonic bound. There are precisely φ(q) classes avoiding the chosen masks. The total size hypothesis forces equality to leading order in every part. The allowed classes are one translate of the units, giving (1) by the Ramanujan sum on units and approximating the continuous function by step functions. The errors are uniform for u in compact sets by equicontinuity.

Write M_K for the complement of arcs |θ−b/q|≤K/H with q≤K, distances on the circle. We claim

    lim_{K→∞} limsup_{H→∞} sup_{θ∈M_K} |f(θ)| = 0.              (2)

For fixed 0<δ<1/4 take R=H^(.5−δ). The average of β_R over [1,H] is 1+o(1) by the coefficient bound and geometric sums, since ∑_{0<b<q} min(1,1/(H‖b/q‖)) ≪ q log(2q)/H and R²≤H^(1−2δ). As D_R≥log R, the mass on X is mD_R/H≥1−2δ+o(1). Thus in normalized L¹ on this interval β_R differs from H1_X/m by at most 4δ+o(1).

For the Fourier transform of β_R restricted to the interval, the contribution of denominators q≤K at θ∈M_K is ≪1/K+o_K(1). At most one of these finitely many fractions is within 1/(3K²) of −θ, and its distance is at least K/H. For T<q≤2T, T≥K, spacing at least 1/(4T²) and the geometric sum bound give a contribution

    ≪_ε T^(−1+ε) (1+T² log(2T)/H).

Taking ε<δ and summing dyadically yields O_δ(K^(−1+δ))+o_δ(1). Let K grow, then δ decrease to zero. This proves (2).

## Uniform restriction bound

We need H∫|f|^s≪_s 1 for every s>2. This part only requires m≫H/log H. We give the details to handle arbitrary residue choices. The key combinatorial estimate is [Green and Tao, proof of Proposition 4.1, display (4.4)](https://arxiv.org/pdf/math/0405581#page=10). Their coefficient-size hypothesis on the input linear forms would not apply directly to a large CRT shift. Instead the elementary envelope above supplies the Fourier bounds, and we detail the restriction argument below.

Take R=H^.08, so D_R≫log H. For any fixed t∈[0,1], let B be the set of j mod H with |f((j+t)/H)|≥λ, and b=|B|. Align their phases in a sum over j with unit coefficients z_j. Cauchy–Schwarz on X and β_R≥D_R there give

    λ² b² ≪ H⁻¹ ∑_{n∈ℤ} ψ(n/H) β_R(n) |∑_{j∈B} z_j e(jn/H)|²,

where ψ is nonnegative Schwartz, ≥1 on [0,1], with Fourier support in [−1,1]. Such a function is obtained by squaring the modulus of the inverse Fourier transform of a smooth bump near zero, scaling and translating. Poisson summation and the coefficient bound therefore majorize the right side by a constant times

    ∑_{j,k∈B} ∑_{q≤R², (a,q)=1, ‖(j−k)/H−a/q‖≤1/H} q^(−1+ε),

with a taken modulo q. For b>H^.1 the simpler Parseval estimate λ² b≤H/m≪log H already gives λ² b²≪_ε b^(1+ε). Otherwise each j,k has at most one fraction by spacing. Terms q>b cost at most b^(1+ε). For q≤b remove the factor q^ε at cost b^ε and allow all fractions, unreduced.

For clarity the remaining sum with weight 1/q is ≪_ε b^(1+ε). Bound the proximity indicator by the periodized kernel ∑_{k∈ℤ} W(H(y+k)), where W is a positive multiple of sinc²(y/4), sinc(y)=sin(πy)/(πy), chosen ≥1 for |y|≤1. Its Fourier transform is supported on [−1/4,1/4]. Fourier expansion and summing all numerators reduce the bound to

    ≪ H⁻¹ ∑_{|n|≤H/4} d_b(n) |∑_{j∈B} e(jn/H)|²,
    d_b(n)=#{q≤b : q|n}.

The zero term is b³/H. Away from zero, the normalized k-th moment of d_b is at most a constant times ∑_{q₁,…,q_k≤b} 1/lcm(q₁,…,q_k) ≪_k (log(2b))^(2^k−1). Indeed the Euler factor after dropping the individual cutoffs but keeping primes ≤b is 1+∑_{a≥1}((a+1)^k−a^k)/p^a. Hölder with k sufficiently large, Parseval and the trivial bound b on the exponential sum give the claimed estimate. Thus λ² b²≪_ε b^(1+2ε) in every range. Summing levels with 2/(1−2ε)<s proves ∑_j |f((j+t)/H)|^s≪_s 1, uniformly in t. Integration over t proves the restriction bound.

## Consequences

For any r>2 choose 2<s<r. By (2) and restriction the normalized integral of |f|^r over M_K tends to zero in the iterated limit. The finitely many disjoint arcs in (1) give the asserted moment formula since ∑_q μ(q)² φ(q)^(1−r) converges. For r=4 use ∫|V|⁴=2/3 by Parseval on the triangular convolution, and then orthogonality for additive energy.

For the ternary count integrate f(θ)³ e(−nθ) in the same argument. The absolute error is uniform in n. The real integral is B₃(n/H), while summing primitive numerators gives the multiplicative series with q-th term

    μ(q) c_q(3a_q−n)/φ(q)³

for squarefree q, where c_q is the Ramanujan sum. Absolute convergence follows from |c_q|≤φ(q). The factor at two is 2 for n of the occupied parity and zero otherwise. The odd-prime product is at least ∏_{p≥3}(1−1/(p−1)²)>0. The real density is positive on compact subintervals of (0,3). Repeated-element triples cost O(m), negligible on this scale.

## What would break saturation?

This calculation reduces one possible strategy to a quantitative energy excess. A proof that all admissible X with m near 2H/log H satisfy E(X)≥((2/3)∏_p(1+1/(p−1)³)+c)m⁴/H for some absolute c>0 would contradict the equality law. Merely summing modular contributions over any fixed collection of primes cannot yield that excess. Their contributions are precisely the Euler product factors above. No such extra correlation is proved here.

**Stop test for constant one.** For m∼cH/log H with 1<c<2 the normalized envelope only puts asymptotic mass c/2 on X as δ decreases. The resulting L¹ discrepancy 2−c does not vanish, so (2) no longer follows. Even disproving saturation at two would leave this entire range to address. A route to one would need a density-sensitive contradiction for every c>1, for example a compulsory energy excess exceeding the mass-gap allowance. The fixed-modulus model does not supply that. Park this approach until such an input is available.
