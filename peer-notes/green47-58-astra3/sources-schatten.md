---
type: Note
title: The good-sum operator excludes the mixed growth exponent .73
generated:
  by: openai/codex
  at: '2026-12-15T21:35:45.837Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [spectral selection](attack-spectral.md) · [exceptional differences](weighted-partitions.md) · [prior](../green47-58-astra2/coord-retro.md) · sources, gpt-6.3-astra

## A strict power gain conditional on the two linked estimates

Assume all sums prime at threshold sizes, with |A+B|=N^(.73+o(1)). This contradicts the two linked estimates. Work on the trimmed sets from spectral selection, of sizes m,n=N^(.49+o(1)). Use independent uniform X,Y on these sets and H=X+Y. Norms of operators and functions are in the corresponding probability spaces. Write r(h) for the new sum multiplicity. Let G be the sums with r(h)≥mn/(|A+B| log N)=N^(.25−o(1)). Then Pr(H outside G)≤1/log N.

Define T f(h)=1_G(h) E[f(X)|H=h]. The kernel of T* T with respect to the probability law of X is

    K(x,x′)=(m/n) ∑_{h∈G, h−x and h−x′ both in trimmed B} 1/r(h)
            ≤ N^(−.25+o(1)) r_B(x−x′),

where on the right we may use the original full parent. Therefore

    ‖TT*‖_HS² = ‖T*T‖_HS² ≤ N^(−1.48+o(1)) ∑_g r_A(g) r_B(g)² ≤ N^o(1).

For the last estimate, contributions with r_B≤N^(.25+ε) cost at most N^(.25+ε) times the full mixed energy N^(1.23+o(1)). The rest cost at most N^.49+o(1) times N^(.99+o(1)) by (1) of [exceptional differences](weighted-partitions.md). Let ε tend to zero. This uses a fourth Schatten moment where a second moment alone loses a power.

Take the J=N^(.25−o(1)) primes of [spectral selection](attack-spectral.md), with each prime carrying a selected set I_p of at most N^.14 nonzero modes with ∑_{i∈I_p}|v_i|²=1+o(1), where i=a/p and v_i=E e(iY). Write u_i=E e(iX) and h_i=e(iH), x_i=e(iX) for vectors. Let

    Γ=∑_{i} h_i h_i*.

Then ‖Γ‖_HS²=∑_{i,j} |u_{i−j} v_{i−j}|². Same-prime pairs cost O(J N^.14), by fixing i and summing |v|² over all differences from that prime, with |u|≤1. Distinct primes cost ≤N^(.27+o(1)) by the ordinary additive large sieve on H. Indeed the frequencies have multiplicity ≤2 by CRT, spacing ≥N^−1, and the H-law has squared mass ≤N^(−.73+o(1)). Consequently

    ∑_i ‖T* h_i‖² = tr(Γ TT*) ≤ ‖Γ‖_HS ‖TT*‖_HS ≤ N^(.195+o(1)).

### The removed sums cannot erase the selected bias

Taking inner products of T*h_i against x_i gives E[1_G(H)e(iY)]. For each p let b_p(y)=p Pr(Y≡y mod p, H outside G). In normalized counting L² on the field, ‖b_p‖₂=o(1) uniformly on the family. Indeed 0≤b_p≤V_p, the full empirical density of Y, and E_field b_p=o(1). The selected primes have V_p within o(1) in L² of a function bounded by 2, by disjointness and the near-equality in the collision budget. Explicitly E_field (V_p+U_p(−·)−2)²=o(1), with U_p the X density. Hence (V_p−2)₊ has norm o(1), and min(b_p,2) has squared norm ≤2 E_field b_p.

By Parseval the total squared bias removed at each selected prime is o(1), even before restricting to I_p. It follows by the triangle inequality that

    ∑_i ‖T* h_i‖² ≥ ∑_i |E[1_G(H)e(iY)]|² ≥ (1−o(1)) J,

a contradiction. This argument only needs a sublinear-in-p number of selected modes by a fixed power. It does not need the lower endpoint .115 for their sizes, and does not use smooth-number distribution. The deduction would imply |A+B|≥N^(.73+c) for some c>0 by subsequences and the prior lower exponent. This does not itself exclude arbitrary prime rectangles.
