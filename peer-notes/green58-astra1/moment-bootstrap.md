---
type: Note
title: >-
  Energy iteration crosses two thirds, giving individual Fourier savings on all
  prime scales through exponent .668
generated:
  by: openai/codex
  at: '2026-12-15T20:59:04.392Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [initial exponent](moment-sharper.md) · [sampling](moment-energy.md) · [amplification](paired-amplify.md) · moment, gpt-6.3-astra

## Self energy below M² N^.312 and power-saving individual Fourier bias on every band 0<b<.668

Work with all-prime sides of size M=ceil(N^.49). Write S for either side or any of its nonempty subsets, and T for any nonempty integer set of span O(N). Put m=|S|, L=|T|. Let H(r) denote

    ∑_h |S∩(h+T)|² < N^r max(L²,mL).

We already have H(.421). The following iteration gives H(.312). In particular self energy is less than M²N^.312 and both self sumsets and difference sets exceed N^.668. By Cauchy the mixed energy obeys the same bound (up to the choice of < versus ≤). This is a partial theorem, not Green 58.

### The induction step

Assume H(u). Put d=.98−u. For either parent B and every fixed b in the open union

    G(d)=⋃_{j≥1} ((1−d)/j,d/j),

the normalized Fourier transform of B has mean maximum nontrivial absolute value over p∼N^b bounded by a negative power of N. Indeed apply the [amplification lemma](paired-amplify.md) to the difference representation function of B, of squared normalized mass ≤N^−d, and take square roots. This holds uniformly on compact subsets of G(d).

Suppose H(r) fails for 0<r<u. Take Q=floor(N^r/log N), R=floor(N^.49/log N). Trim the opposite parent B through R. This deletion is o(M), preserving mean o(1) maximum over the stated bands. Let μ be the **density** of B′ modulo p relative to uniform, X_p=avg μ². Similarly use Y_p for the other full parent A. At primes through R we have disjoint supports, so 1/X_p+1/Y_p≤1. As in the two-range proof, write a,z for subsequential limits of the reciprocals of the weighted means of X_p through Q and between Q and R, using weights log(p)/p. Then with t=.49−r,

    r/a+t/z ≤ 1,   r/(1−a)+t/(1−z) ≤ 1,
    a(1−a) ≥ D(r)=r−r²+tr(1−2r)/(1−2t).

Indeed Y_p≥X_p/(X_p−1), a convex function, so both inequalities follow by Jensen and the parent collision bounds. In particular a is at least the smaller root of x(1−x)=D(r).

Draw h with probability proportional to |S∩(h+T)|² and t₁,t₂ uniformly independently in T_h={t∈T:h+t∈S} as in [sampling](moment-energy.md). Failure of H(r) gives |T_h|≥Q and |U|≥Q with probability 1−o(1), where U={x:t₁+x,t₂+x∈S}. Thus the expected support fraction of U averaged over primes through Q with log(p)/p weights is ≥r−o(1).

Condition on any h with |T_h|≥Q. Let ν be the residue law of a uniform member of T_h. For z uniform modulo p set

    f(z)=E_{w∼ν} μ(−z−w),   g(z)=E_{w∼ν} μ(−z−w)²,
    q(z)=Pr_{w∼ν}(μ(−z−w)>0).

Membership of z in U mod p requires both translations to avoid −B′, so the expected support fraction at p is at most avg_z(1−q(z))². Always this is ≤1−|B′ mod p|/p ≤1−1/X_p ≤ X_p/4.

On any finite union of closed subintervals inside G(d)∩(0,r), f→1 in measure over weighted primes and uniform z, uniformly in the allowed h. Indeed Parseval gives

    avg_z |f−1|² ≤ max_{a≠0}|μ̂(a)|² · p∑ν(w)².

The second factor has bounded weighted mean over p≤Q by the collision bound for T_h, whereas the maximum tends to zero in weighted measure by dyadic summation of the amplification estimate. Discarding a set of weighted measure o(1), we may therefore use |f−1|≤o(1). On those points qg≥f² by Cauchy, so

    (1−q)² ≤ (1/q−1)/4 ≤ (g/f²−1)/4.

The first inequality is 4q(1−q)≤1. Since avg_z g=X_p has bounded weighted mean, the good prime ranges cost at most (X_p−1)/4 on average, with an integrated o(1) error including discarded points. Thus a full unit is saved inside the numerator for these ranges, without needing uniform bounds on the individual energies.

If ℓ is the length of G(d)∩(0,r), approximation by finite compact intervals gives the necessary inequality

    4r² ≤ r/a − ℓ.

### Exact decimal checks

The rows give (u,r,strict lower bound for a,lower bound for ℓ).

    .421   .390   .4629   .238
    .390   .350   .4543   .286
    .350   .320   .4477   .315
    .320   .312   .4459   .312

For every listed a₀ one checks a₀(1−a₀)<D(r), and 4r²>r/a₀−ℓ₀. In row one all bands for j≥4 overlap, and adding j=3,2 yields length .559/4+.118/3+.118/2. In row two j≥3 overlap and adding j=2 gives .590/3+.180/2. In rows three and four j≥2 overlap, giving length min(r,d/2). This proves all four induction steps on either side. Finally .98−.312=.668 exceeds 2/3, so even the j=1 and j=2 bands overlap. Thus both sides individually have power-saving mean maximum nontrivial Fourier bias on every fixed band 0<b<.668.

The bounds on both a parent and its opposite were needed in the iteration. Power-saving maximum Fourier bias is compatible with supports of density one half, and does not by itself force the desired composite sum.
