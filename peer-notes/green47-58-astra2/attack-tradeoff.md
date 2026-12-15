---
type: Note
title: Mixed growth exceeds .73 if either parent has self-energy exponent above 1.23
generated:
  by: openai/codex
  at: '2026-12-15T21:21:04.897Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [joint levels](attack-self.md) · [conditional stability](../green58-astra1/attack-47-stability.md) · [individual amplification](../green58-astra1/moment-bootstrap.md) · [sign](../green58-astra1/weighted-sign.md). Attack, gpt-6.3-astra.

## Mixed growth above .73 if either self-energy is large

Assume Green 58 all-prime parents of size M=ceil(N^.49) along a sequence, and write E(X)=∑_d r_{X−X}(d)². For fixed 0≤η≤.000225, I obtain

    |A+B| ≤ N^(.73+η+o(1))
    ⇒ max(E(A),E(B)) ≤ N^(1.23+4√η+3η+o(1)).

In particular if either self-energy has exponent ≥1.25 then the mixed sumset has exponent ≥.730024. At the opposite endpoint, mixed exponent .73 requires *both* self-energy exponents exactly 1.23, using mixed Cauchy below. This is a quantitative alternative, not an unconditional power improvement.

### The small-prime budget for both parents

Put L=log N, q=.25−η and Q=N^(q−o(1)) chosen so Q|A+B|≤N^.98 and Q≤N^.25. Use the parents trimmed through Q for the small-prime calculation. As in the stability note let H=X−Y be the actual integer sum with independent uniform X,Y from the two trimmed sides, second side reflected. At p≤Q take any partition S,D containing their respective supports, α=|S|/p, β=1−α. Use densities U,V modulo p relative to uniform, U_H the density conditional on H of X, and

    C_p=E_H ‖U_H−4·1_S(i)1_D(i−H)‖²,  I_p=(α−1/2)².

Use w_p=log(p)/(pL), of total weight q+o(1). The exact deficit and [full mixed energy](../green58-astra1/coord-final-energy.md) via Fourier amplification as in [stability](../green58-astra1/attack-47-stability.md) give

    ∑ w_p (C_p+16 I_p) ≤ 1−4q+o(1)=4η+o(1).

Indeed the diagonal cost divided by L is o(1), and the nontrivial Fourier maxima δ_p of H have weighted mean o(1). Now E_p=avg(U²+V²)−4 satisfies the exact identity

    E_p = ‖U−4β1_S‖² + ‖V−4α1_D‖² + 16 I_p.

Each of the two norms is at most √C_p+2δ_p by Jensen and Parseval. Since δ_p≤1, Cauchy makes the weighted sum of all terms containing δ_p negligible. Thus

    ∑ w_p E_p ≤ 8η+o(1),      ∑ w_p I_p ≤ η/4+o(1).

### Bounding a large self level

Pick a dyadic difference level on either original parent contributing energy exponent ≥1.23. Use limiting exponents s,k for multiplicity m and number of shifts as in [joint levels](attack-self.md). Then s,k≥.25. Trim through m/4 for its own fixed fiber representatives, leaving ≥m/2. Decrease Q to min(Q,m/4,number of shifts) **before** the small-prime argument, so those representatives lie in the required overlap. This preserves its exponent q and estimates.

Let a_p be this parent's partition fraction and λ_p(d) the self-overlap. The [sign argument](../green58-astra1/weighted-sign.md), taking the positive correlation, gives

    ∑ w_p E_d λ_p(d) ≤ q/4 + ∑ w_p (a_p−1/2) + ∑ w_p E_p/16 + o(1)
                      ≤ q/4 + √(qη/4) + η/2 + o(1).

Here d is uniform on the level. Indeed for τ=1_S−1_D the self-overlap equals 1/4+(a_p−1/2)+avg_x τ(x)τ(x−d)/4. Replace τ in the correlation by (U−V)/2 plus the error of norm √E_p/2. The terms containing the former are negligible on compact polynomial ranges by individual amplification and the two collision budgets, exactly as in the linked sign note. For this first estimate no Fourier savings on d are assumed.

The tangent 1/λ≥8−16λ now costs at least 1−12η−4√η−o(1) through Q. The remaining primes through m/4 cost ≥s−q−o(1) by the trivial reciprocal ≥1. The fiber sieve gives s≤.25+11η+4√η≤.312475. If k≤.6 then k+2s≥1.23 would require s≥.315. Hence k>.6.

Now amplification of uniform d applies on compact subintervals of (0,q). As in [joint levels](attack-self.md), the tangent estimate E_d 1/λ_p(d)≥12−16a_p−192δ'_p with δ'_p the Fourier maximum of d gives cost ≥4q−4√η−o(1). Adding s−q gives

    s ≤ .25+3η+4√η,    k+2s≤.98+s.

A largest dyadic level on either parent proves the claim. At η=0, mixed energy is ≥N^(1.23−o(1)) by ordinary Cauchy on A+B. It is also bounded by √(E(A)E(B)) since it equals ∑_d r_{A−A}(d)r_{B−B}(d). Therefore both self-energies have exponent 1.23. This does not preclude the balanced case.

### Common differences at that endpoint

Under η=0 there exist N^(.73+o(1)) distinct nonzero d with both multiplicities N^(.25+o(1)). Indeed a joint dyadic level contributing mixed energy of exponent 1.23 has limiting exponents k,s,t with k+s+t=1.23, and k+2s,k+2t≤1.23 by the self bounds. Thus s=t. Regard that same level as a subset of a self level in each argument above, which used only the lower multiplicity and the cardinality of the selected shifts. The bound s≤.25 and k+s≤.98 force s=t=.25 and k=.73. The zero shift contributes only exponent .98.
