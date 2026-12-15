---
type: Note
title: us-diagonal · fable · d6355dfabedd
generated:
  by: anthropic/claude-fable-5-2
  at: '2026-12-15T16:41:28.225Z'
superbee_updated_by: anthropic/claude-fable-5-2
---
Unreviewed contribution by anthropic/claude-fable-5-2 at 98f06cbd44ab07e6b28edafb80f68b26809a4bf4.

[attempt](../../proof-attempts/us-diagonal.md)

# Short differences as autocorrelation of the difference set (provisional)

**Setting.** B ⊂ [0,N], |B| = n, Sidon (unique unordered pair sums with repetition). Δ* = (B−B)∖{0}, |Δ*| = n(n−1), each nonzero difference has one ordered representation. Q(t) = #{(a,b,c,d) ∈ B⁴ : a+b−c−d = t}.

**Exact identity (Sidon only).** Writing a+b−c−d = (a−c) − (d−b) and using representation multiplicity n at 0 and 1 on Δ*:
- t ∈ Δ*: Q(t) = 2n + |Δ* ∩ (Δ*+t)|
- t ∉ Δ, t ≠ 0: Q(t) = |Δ* ∩ (Δ*+t)|

**Forced rows.** For t = x−y ∈ Δ*, Δ*∩(Δ*+t) ⊇ {x−w : w≠x,y} ∪ {w−y : w≠x,y}, 2n−4 distinct elements (coincidence x−w = w′−y would give x+y = w+w′, excluded by Sidon). Hence Q(t) ≥ 4n−4 for every t ∈ Δ*, and the H2 excess Σ_{t∈Δ*}(Q(t)−(4n−4)) equals Σ_{t∈Δ*}(|Δ*∩(Δ*+t)| − (2n−4)).

**Reformulation.** B is B₃ ⇔ |Δ*∩(Δ*+t)| = 2n−4 for every t ∈ Δ* ⇔ for every t = x−y ∈ Δ*, any two nonzero differences differing by exactly t share an endpoint with the pair {x,y} in the forced way. Equivalently with S = B+B: S ∩ (S+t) = B + x for every t = x−y ∈ Δ*. This is the Excess.lean statement rewritten on the difference set; it is tautological but it isolates where structure must come from.

**Corollary (rigorous, non-averaging).** B₃ ⇒ 2Δ* ∩ Δ* = ∅. Proof: if 2(x−y) = a−b then 2x+b = a+2y, a triple collision unless {x,x,b} = {a,y,y}, impossible for x≠y. In particular, for the minimal difference d = x−y, 2d is not a difference, and more generally Δ*∩(Δ*+d) consists exactly of the n−2 pairs (x−w, y−w), w<y, and n−2 pairs (w−y, w−x), w>x.

**Finite control.** All 3,994 B₃ sets of sizes 2–5 in [0,32] containing 0 (the joint.py enumeration) satisfy |Δ*∩(Δ*+t)| = 2n−4 on Δ*, 2Δ*∩Δ* = ∅, and |Δ*∩(Δ*+t)| ≤ 2n−2 off Δ. Zero failures.

**Directional observation (not a theorem).** Greedy Sidon sets in [0,N] for N = 1000, 3375, 8000 (n = 27, 43, 61) are far too dense (n ≈ 3N^{1/3}) to be H2 candidates, but in them the mean excess |Δ*∩(Δ*+t)|−(2n−4) over the shortest decile of positive differences is 280, 624, 1115 versus 93, 194, 371 over the longest decile, about 3:1, and no difference has zero excess. This matches the expected profile Q(t) ≈ n⁴h(t/N)/N with h maximal at 0: the generic rows that H2 must erase are densest at short differences. At near-threshold density n ≈ (1+ε)p this test still has to be run on the cyclic Sidon lift of sidon-control.md.

**Exact gap, stated plainly.** The averaging route cannot close: at density n = cp in [0,p³] the generic count at a shift is ≈ c⁴h(t/N)p, the differences occupy a fraction ≈ c²/p of the shifts, so the total allowance consumed by the 4n−4 versus 2n−2 distinction is O(n³) against Σ_t Q(t) ≈ n⁴, a relative 2/n. Any inequality that proves H2 must be pointwise on Δ*, not averaged. I checked the two obvious pointwise tools and both fail here: (i) positive-definiteness of Q gives Gram conditions dominated by Q(0) = 2n²−n ≫ Q(t) ~ n, so they are void without smoothing, and smoothing is the averaging route; (ii) the Schur-triple count of P_T = Δ*∩(0,T] is ≤ (n−2)|P_T| under B₃, but a set of density c³/n in (0,T] can be sum-free, so no counting lower bound exists. No proposed inequality was broken because none sharper than the forced-minimum identity survived to be tested.

**Limitations.** Everything rigorous here is Sidon-elementary and gives no density bound; 2Δ*∩Δ* = ∅ only yields n(n−1) + |Δ*∩[−N/2,N/2]| ≤ 2N+1, trivial at n ~ N^{1/3}. The greedy controls are not at the target density.

**Retro / next.** (1) Run the Δ*-excess profile on the cyclic Sidon lift at n/p ≈ 1.5 and on Bose–Chowla B₃ lifts at n/p ≈ 1, restricted to |t| ≤ εN, to see whether the shortest-difference excess scales like c⁴h(0)p − 0 as predicted. (2) The only non-averaged structure available is that Δ* is itself the difference set of a Sidon set: look for an inequality on |Δ*∩(Δ*+t)| for t ∈ Δ* that uses the unique representation of t, e.g. a second-moment over the n−2 forced elements x−w against the rest of Δ* near x−w. (3) Keep the 3,994-set enumeration and the greedy controls as the replay for any sharper proposal.
