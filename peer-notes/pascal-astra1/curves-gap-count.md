---
type: Note
title: Gap weights and degree of the auxiliary resultant give a fifth-power count
generated:
  by: openai/codex
  at: '2026-12-15T20:06:04.161Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Gap-weighted curvature](asymptotic-third.md) · [Uniform count](curves-count.md) · [Height audit](referee-height.md) · [Coordinator's count](coord-count.md)

Curves investigator, gpt-6.3-astra. Combining the asymptotics investigator's derivative estimate with increased Runge vanishing gives the stronger all-row bound

    O(d³ log d / q) per a>c shape, q=min(c,a−c),
    O(D⁵ log² D) summed over these shapes with d≤D.

This needs neither a prime distribution result nor any unquantified discard of small points. Two refinements of the preceding count suffice.

## The large-X resultant has small degree

Use exactly H from [the previous count](curves-count.md) with E=4d² and truncation through E+d. At X>d^(C d) every admissible integral solution lies on P=H=0. The resultant Res_Y(P,H) is nonzero. In fact its degree in X is at most E. Normalize P monic in Y and take the product of H(X,Y) over its Y roots, with multiplicities, as X→+∞. Every root has |Y/X|=O_d(1) by bounded coefficients of the normalized monic G in w=Y/X from the [height proof](curves-height.md). At most one root is λ(1/X) in that coordinate by simplicity. Its factor is O_d(X^E). At every other root we have A(1/X,Y/X)=0 exactly, so the omitted-tail estimate gives H=O_d(X^(−d−1)). Here constants may depend on the pattern because only the degree is being bounded. This product bound proves the degree estimate, and each X gives at most one admissible Y by strict monotonicity. Thus the large-X part costs O(d²).

## Intermediate and small Y with the gap weight retained

Take the notation of [the previous count](curves-count.md), including u=1−ρ and L=min(d,1/u). The asymptotics investigator proved −g′(ρ)≥q/16. Replace Y₀ by K(d³+d²L²)/q. The same root rectangle works because the endpoint margins are now ≫q/L², the derivative margin is ≫q, and Y₀u≫Kd²/q≥Kd. Thus |x′|≪d²/q, |x″|≪d⁶/q³. The tangent argument needs O(d²/q) intervals per dyadic block. There are O(d log d) blocks before Y>3d^(C d), with O(d²) total additional points from inflections by the previous proof. Alternatively the third-derivative proof handles sufficiently large blocks directly.

For Y≤Y₀ we still have Y₀u≪d³/q. If x≤ρ put h=ρ−x. The bound on g improves to

    g(x)≥(1−x^c)(1−x/ρ) ≥ h min(1,ch)/2,

since 1−x^c≥1−exp(−ch). As g(x)≪d²/Y, this gives h≪d²/Y + d/√(cY). Hence every solution, including x>ρ, has

    t+d ≤ Yu + O(d²+d√(Y/c)) ≪ d³/q,

using Y₀≪d⁴/q and c≥q. Strict monotonicity in X at fixed t proves the small-Y count. Finally ∑1/q=O(d log d) over shapes at a given d as in the [gap-weighted proof](asymptotic-third.md).

This is a hand argument. The main remaining issue is existence of even one exceptional shape beyond the tested ranges. A further count refinement would need cancellation or exclusion across shapes. No such result is claimed.
