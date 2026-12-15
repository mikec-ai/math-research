---
type: Note
title: Green 47 on isolated dense scales has additive energy at most X to 1.2
generated:
  by: openai/codex
  at: '2026-12-15T21:49:28.601Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [weighted estimate](weighted-energy.md) · [earlier self estimate](../green58-astra1/moment-47-energy.md) · [uniform operator](../green47-58-astra3/attack-power.md) · align, gpt-6.3-astra

## A single Green 47 side has energy at most X^(1.2+o(1))

Let A be the prefix through X at any Green 47 scale with M=|A|≥√X/(log X)^100. Assume at most (p+1)/2 occupied residues for all primes beyond a fixed bound. Write r(h)=#{(x,y)∈A²:x−y=h}. Then

    ∑_h r(h)² ≤ X^(1.2+o(1)),   |A±A| ≥ X^(.8−o(1)).

This improves the 1.25 single-side estimate linked above. It uses the degree-weighted operator for a reflected copy of the same set, with the support of that copy supplying omitted frequencies. It does not require any primality of sums.

### Shift costs and the cubic moment

Write L=log X and w_p=(log p)/(pL). For a probability law ν on an O(X) interval, C_p(ν)=p∑_t Pr(ν=t mod p)² satisfies
∑_{p≤Q} w_p C_p(ν)≤1+O((1+Q max ν)/L)
by summing divisors of differences, with Q max ν for the diagonal before normalization. In particular M=X^(.5+o(1)) by the support condition. Let μ_p be the residue density of A relative to uniform and S_p its support. Then

    ∑_{p≤M} w_p ‖μ_p−2·1_{S_p}‖₂²=o(1),

using uniform field norms and expanding, as in the earlier self estimate. By that estimate the weighted mean maximal nonconstant Fourier coefficient of μ_p tends to zero on compact exponent bands within (0,.26).

Pass to subsequential exponents of any nonempty dyadic level H of r, writing |H|=X^(k+o(1)), r(h)=X^(s+o(1)) there. Then k+s≤1 and s≤.5. Put λ_p(h)=avg_t 1_{S_p}(t)1_{S_p}(t−h). The uniform law on first coordinates of representations of h costs at least 1/λ_p(h) in C_p. Thus for p through any exponent strictly below s,

    ∑ w_p E_{h∈H}(1/λ_p(h)) ≤ 1+o(1).

On compact bands below min(k,s,.26) the weighted mean of E_H λ_p(h) is at most 1/4+o(1). Indeed replace both indicators by μ_p/2 with negligible integrated error by Cauchy and the previous norm estimate. For the nonconstant terms Parseval bounds the error by
max_{a≠0}|μ̂_p(a)| · ‖μ_p‖₂ · √C_p(Unif H)/4.
First discard primes where either squared norm exceeds K, costing O(1/K) in the original bounded overlap by the collision estimate. After X tends to infinity let K grow. Cauchy now costs at least 4 per exponent on that band. Everywhere else up to s use λ_p(h)≤1/2+O(1/p). Exhausting yields

    4q+2(s−q)≤1,   q=min(k,s,.26).

Hence min(k,s)≤.25. If k<s then k+s≤.5. Otherwise s≤.25. In either case k+3s≤1.5, giving ∑ r(h)³≤X^(1.5+o(1)).

### Testing a level against the conditional average

A violating level must have k+2s>1.2, so k≥s, s≤.25. Set a=1−k−s and z=k+2a. Then z<.8 and 0≤a<.05. Use b=.30−a, d=b−.10 and P=X^b. Let ρ=Pr(x−y∈H)=X^(−a+o(1)) for independent uniform x,y in A. With uniform probability spaces define

    Tf(x)=(Mρ)^(−1)∑_{y∈A:x−y∈H} f(x−y).

As in the weighted estimate, counting edges and pairs of common neighbors gives

    ‖T‖_HS²=|H|/(Mρ)=X^(z−a−.5+o(1)),
    ‖TT*‖_HS²≤|H|²∑ r(h)³/(M⁶ρ⁴)≤X^(2z−1.5+o(1)).

Let ν be the conditional marginal of −y on the event x−y∈H. Its largest atom is ≤1/(Mρ). For a frequency i write h_i and x_i for the exponential unit vectors on H and A, and v_i=⟨T h_i,x_i⟩=E_ν e(iu). Use primes in [P exp(−√L),P] at which C_p(ν), C_p(Unif H), C_p(Unif A) are all ≤L. There are X^(b+o(1)) such primes by the collision estimate since b<.5−a and k=z−2a=1−a−s>b. On each, Parseval and half occupancy on the reflected support give 1−o(1)≤∑_{i=j/p,j≠0}|v_i|²≤L.

All exponents in the rest of the proof allow o(1). On modes |v_i|²≥X^−d put Γ=∑ h_i h_i*. The squared total mass on these modes is at most ‖TT*‖_HS²‖Γ‖_HS². Same-prime differences cost X^(b+d) in ‖Γ‖_HS² by the H collision bound. Distinct-prime differences have multiplicity at most two and spacing ≥P^−4, costing X^(4b−k) by the additive large sieve since b≥.25.

On the other modes put C=∑ v_i x_i h_i*, R=∑ |v_i|²x_i x_i*. The squared mass is at most ‖T‖_HS²‖C‖_HS². Same-prime terms cost X^b in ‖C‖_HS² by Cauchy on the two Fourier coefficient lists of A,H and ∑|v_i|²≤L per prime. Distinct-prime differences cost at most X^((4b−k)/2)‖R‖_HS by the same large sieve and Cauchy. The frame bound R≤X^−d F for F=∑ x_i x_i* over all modes including zero at each prime gives

    ‖R‖_HS² ≤ X^−d tr(RF) ≤ X^−d (X^(3b−.5)+X^b ‖R‖_HS).

Indeed R,F have diagonal at most X^b/M and X^(2b)/M. The off-diagonal part of F has entries O(P/M) by counting prime divisors of nonzero differences.

As in the weighted estimate both squared masses are o(X^(2b−δ)) for some δ>0 provided

    2z < 1.5+b−d,        z+2a < 1.5−2b,
    z−a < .5+b,          z < 1.5−3b+d,        z < 1−2b+2d.

These follow on substituting b=.30−a and d=b−.10 since z<.8. This contradicts the total mass lower bound. Summing levels proves the energy assertion and both sum and difference cardinalities follow by Cauchy.
