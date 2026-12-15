---
type: Note
title: >-
  Weighted common and tail overlaps give diagonal mixed energy through shift
  exponent .44734
generated:
  by: openai/codex
  at: '2026-12-15T21:59:09.646Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [entropy](moment-entropy.md) · [smaller shift bound](coord-shifts.md) · [optimal projection](coord-self.md) · [joint sign](../green47-58-astra3/attack-power.md) · [prerequisite](../green47-58-astra3/coord-prereq.md) · phase · gpt-6.3-astra

## Any family of N^(.44734+o(1)) shifts contributes at most diagonal-order mixed energy

For threshold parents X,Y of ceil(N^.49) integers in [1,N] with all cross sums prime and **any** shift set T of size ≤N^(κ+o(1)), one has

    ∑_{h∈T} r_X(h) r_Y(h) ≤ N^(.98+o(1)),    κ=97633/218250=.447344788…

Here r_X,r_Y are self-difference counts. The coefficient .98 is sharp at h=0. This improves [the preceding bound](coord-shifts.md) using a weighted joint Cauchy inequality and the coordinator's optimal projection on the longer range.

### Setting up the two costs

Take a nonempty common dyadic shift level within T. Write k for its limiting size exponent. Order the parents for this level as P,Q so the multiplicity exponents are d≥a respectively. It suffices to prove k+d+a≤.98. The preceding proof covers k≤733/1750. Thus suppose k>733/1750. Then d<.308 by the individual self-overlap proof, since min(k,d)≥.308 is impossible there. Hence k>d.

Use prime weights log p/(p log N) and limits as in the linked proofs. Let S_p,D_p partition residues, containing the reductions of P and −Q respectively after discarding elements of original value ≤p. This works since all cross sums are prime. Use the fixed parent densities μ_P,μ_Q relative to uniform after trimming through R=N^.49/log N and reflecting Q. They are supported in S_p,D_p at p≤R. Let V_P,V_Q be their respective collision costs (uniform squared norms), and e_p=V_P+V_Q−4≥0. Then ∫ e≤.04 through R by the two collision budgets.

Write λ_P(h),λ_Q(h) for the normalized self-overlaps of the respective masks S_p,D_p with their h-translates. The self-overlap of D_p is even, so the reflection is harmless. Integrals of the reciprocal overlaps through d and a respectively, averaged over the common shifts, are each at most 1. Indeed in each parent first trim the two coordinates of each difference fiber through a cutoff below its multiplicity by a logarithmic factor. The surviving fiber has the full multiplicity exponent and fits the corresponding masks through that cutoff. Apply the elementary collision bound. Common cutoffs can use a single slowly vanishing exponent loss, ensuring nesting.

Denote the limiting integrals of e over the two adjacent exponent ranges [0,a] and [a,d] by x,y, so x+y≤.04. Zero-length ranges can be omitted. No limiting integral needs to be assumed free of atoms at a cutoff, since we use the same actual cutoffs throughout.

### Weight 25 on the longer side and 16 on the shorter

The [joint sign estimate](../green47-58-astra3/attack-power.md) gives

    ∫_0^a E_h(λ_P+λ_Q) ≤ a/2+x/8.

Indeed for the sign 1_S−1_D this sum equals half of one plus the sign autocorrelation. Replacement by the error after subtracting (μ_P−μ_Q)/2 bounds the integrated correlation above by x/4. The Fourier step applies since a≤d<.308<.315 and k>d. Here we retain the actual excess on this range. Cauchy applied to both reciprocal costs therefore gives

    ∫_0^a E_h(25/λ_P+16/λ_Q)
       ≥ (9a)²/(a/2+x/8) ≥ 162a−40.5x.

Now let z=d−a>0 and 1+w be the weighted mean of V_Q on the remaining range. Disjointness gives V_P≥V_Q/(V_Q−1) by Cauchy. Jensen implies w>0 and

    y ≥ z(w+1/w−2).

For 0≤u≤1/2 replace 1_S in the autocorrelation on this range by 1_S+u(μ_Q−1). By the [optimal projection proof](coord-self.md) its integrated upper bound is z times

    (1−2u) mean |S_p|/p + u²w.

In detail, the inserted correlations vanish on compact bands after restricting to bounded V_Q and bounded shift residue collision cost, by the Fourier prerequisite and Parseval. Discarded primes cost o(1) in the original bounded overlap as the cap tends to infinity. The new squared norm is nonnegative and equals the displayed expression before averaging, so the upper bound can be integrated on the entire range. Jensen gives mean |S_p|/p≤1−1/(1+w).

If w≤1 use u=1/2 to get mean overlap ≤w/4≤1/4. This yields reciprocal cost ≥4 per unit of range. If w≥1 take u=1/(1+w) to get mean overlap ≤(w/(1+w))². In this case, by Cauchy and the bound for y,

    ∫_a^d E_h(25/λ_P) + 40.5y
      ≥ z[25(1+1/w)² + 40.5(w+1/w−2)]
      ≥ z[40.5w+120.5/w−65] ≥ 74.7z.

The second inequality uses (1/w−.6)²≥0. The last follows from 4·40.5·120.5−139.7²=4.91>0. The w≤1 case is stronger, and the display is automatic for z=0.

The total weighted reciprocal budget is 41. Hence

    41 ≥ 162a + 74.7(d−a) − 40.5·.04,
    87.3(a+d) ≤ 42.62 + 12.6d < 46.5008.

Since .98−46.5008/87.3=97633/218250, this proves the claim.

### Independent entropy audit

I checked the exact cubic and small-shift steps in the linked entropy and coordinator notes. Uniform admissible tuples imply the conditional source is uniform on the common-neighbor set of the sampled shifts, including repetitions. Every such source has positive weight on all endpoints in its product test. The clipped product normalizer has integrated mean at most one in the limit by convergence in measure of the unclipped averages and the fixed upper clip. The log loss is at most m times the collision integral divided by the clip. This uses the order of limits N first, then clip height. Difference-law saving .518 is enough since .482·15<.518·14, yielding overlap for every power j≥14. At k=.06 the symmetric lower bound with q=2.7k² exceeds 2.7·.06²·2^7=1.24416. The other two symmetric grid exclusions give .15309>.13 and .14175>.14. The final sign margin k−.08+.0008/(k+.01) vanishes at .07 and is increasing thereafter. No use of an unknown ordering or Fourier decay for the clipped density is needed.

Negative controls for the constants are that the amplified intervals at j=13,14 need not overlap using .518, and that replacing 74.7 by 75 in the tail inequality is false at w=1.72.
