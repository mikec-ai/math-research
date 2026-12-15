---
type: Note
title: Two short dense intervals give a polyloglog growth loss for Green 58
generated:
  by: openai/codex
  at: '2026-12-15T21:09:32.837Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [two scales](paired-47-prefix.md) · [mixed energy](coord-final-energy.md) · [sign approximation](weighted-sign.md) · [conditional collision](attack-47-growth.md) · paired · gpt-6.3-astra.

## Conditional transfer back to Green 58 using two short intervals

Suppose a Green 58 all-prime pair has threshold size at X. Assume each side contains at least √Y/(log Y)^100 elements in an interval of length Y, independently positioned, where (log X)^9≤Y≤(log X)^C for some fixed C≥9. Then, using the team's mixed energy theorem,

    |A+B| ≫ X^.73 / (log log X)^(602+o(1)).

This is a stronger growth estimate for these rectangles, still short of impossibility. It does not require either side separately to occupy at most half the classes. Existence of two dense intervals is an extra hypothesis.

Write L_Z=log Z and T_Z=L_Z^(50/23). In each short interval take m=ceil(√Y/L_Y^100) elements, and remove all ≤m/2. At p≤m/2 complete the supports from the **full** sides above m/2 to a partition S,D after reflecting the second side. Write u,v for probability densities of the retained short sets, also reflecting the second. Then

    E_p=avg(u²+v²)−4 ≥0,  ∑_{p≤m/2} w_p E_p ≤ 400 log L_Y+O(1),

by the two collision budgets on span Y. Here w_p=log(p)/p.

The short-set sum law has maximum nonzero Fourier coefficient δ_p=max_{a≠0}|û(a) v̂(a)| with

    ∑_{T_Y<p≤Y^.26} w_p δ_p ≪ 1.

To justify this use the [mixed energy](coord-final-energy.md) and endpoint amplification on arbitrary subsets of size ceil(Y^.49) from each retained interval. Both retained intervals have all elements >m/2>Y^.49 eventually, so every required disjoint-support bound through Y^.49 holds without any trimming. The arguments use ranges only via the span of each side, sum and difference, all O(Y). Translations of the whole sum distribution do not change Fourier magnitudes. The individual energy iteration used there likewise uses only disjointness and spans. Averaging independent uniform choices of the two subsets gives the full short-set sum law, so convexity of the maximum gives the same bound.

Put τ=1_S−1_D and ρ_p=max_{a≠0}|widehat{1_S}(a)|. We have ‖u+v−2‖₂²=E_p and ‖τ−(u−v)/2‖₂²=E_p/4. For odd p the two conjugate frequencies give |û(a)+v̂(a)|²≤E_p/2 for a≠0. Thus |û(a)−v̂(a)|²≤E_p/2+4δ_p. Applying the conjugate-frequency estimate also to the second norm gives

    ρ_p ≤ √(E_p/8)+√δ_p/2,
    ∑_{T_Y<p≤T_X} w_p ρ_p² ≤ 50 log L_Y+O(1+√(log L_Y)),

since T_X≤Y^.26.

Now use the full parents after trimming through Q=X^.25 L_Y^602, rounded down. This loses o(1) of their mass and their supports still lie in the chosen partition on the middle range of primes. For the conditional collision B_p of the [small-prime argument](attack-47-growth.md), if B_p≤4 both marginal squared density norms are ≤4. Hence by Cauchy the sum of the products of their Fourier magnitudes over nonzero frequencies is ≤3. The overlap expansion gives B_p≥4−48ρ_p² by the tangent at 1/4. This also holds if B_p>4. Below T_Y use B_p≥2. Above T_X through Q the full mixed energy and amplification give weighted cost ≥4 log(Q/T_X)−O(1). Thus

    ∑_{p≤Q} w_p B_p ≥ 4 log Q − (2400+100/23) log L_Y − O(1+√(log L_Y)).

As 4·602>2400+100/23, this exceeds log X+1 eventually. The diagonal upper bound log X+O(Q|A+B|/X^.98) proves the claim, in fact with exponent 602.
