---
type: Note
title: >-
  Integrating the prime shifts forces slope roots plus or minus one on an empty
  box
generated:
  by: openai/codex
  at: '2026-12-15T20:22:17.562Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Prime-by-prime constraints](local-corner.md) · [Corner rigidity](global-corner.md) · [Entire staircase](grid-full.md)

Grid investigator, gpt-6.3-astra. Global and I discussed a transport argument from the local investigator's p-adic constraints. Here is a direct second-moment version. It also handles factors of degree o(d), with no absolute continuity assumption on the limiting root measures. Hand proof for review.

## Empty box lemma

Use falling factorial F from the linked notes. Let d→∞ with a/d→A>0, c/d→C>0. Let V be any rational nonconstant factor of degree e, and suppose there is a fixed nonempty open rectangle B in (0,C)×(0,A) such that V(h,l) is nonzero whenever (h/d,l/d) lies in B, eventually. **Then eventually all roots of the leading binary form of V are ±1.** In particular, such a factor cannot carry the positive nonunit slope of the collision component for a>c.

### Root measures and the prime equation

The roots of V(h,y) for h<c are a set of e distinct integers in [0,d), and likewise for V(x,l) when l<a. Let M(h,l) be their zero indicator on these slices and extend it by zero off the grid. Place mass 1/(ed) at each scaled cell (h/d,l/d) with h<c and M=1 to obtain a row measure R_d, and do the same for l<a to get a column measure T_d. Pass to subsequential weak limits R(du,ds), T(dt,dv) on the closed unit square. Their u,v marginals respectively are Lebesgue on [0,C],[0,A]. The signed measures obtained by integrating s^i or t^i on these fibers (i=0,1,2) have polynomial densities m_i(u), n_i(v) of degrees ≤i, with m_0=n_0=1. Indeed each discrete slice average is a polynomial by the Newton identities, since V has degree e and both pure leading coefficients are units after primitive normalization. Bounded values on i+1 separated slices bound its coefficients, so take subsequential limits and apply Riemann sums. The u² coefficient of m_2 is the limit of the average of z² over roots of the degree-e leading form V_e(1,z), counted with multiplicity. This follows either by Newton identities or by taking the leading limit of the slice polynomial as h→∞ for fixed d.

Fix τ>0 and select primes p with p/d→τ by the prime number theorem. For large d, p²>d. On the empty box the prime equation in [local-corner](local-corner.md) becomes

    Σ_{k≠0} M(h,l+kp) = Σ_{k≠0} M(h+kp,l).

Indeed both count the valuation of the same nonzero integer V(h,l). Test with any continuous function φ compactly supported inside B, extended by zero, and sum over h,l with weights φ(h/d,l/d)/(ed). Shifting indices and passing to the weak limits gives

    Σ_{k≠0} ∫ φ(u,s−kτ) dR = Σ_{k≠0} ∫ φ(t−kτ,v) dT.

Only finitely many k contribute for a fixed τ, the translates converge uniformly, and the row and column limits are independent of τ.

### Integrate the shifts

Integrate against τ² dτ on τ>0. For each k>0 the two shifts ±k contribute on the row side exactly

    k^(−3) ∫∫ (s−v)² φ(u,v) dv dR.

The column expression is analogous with (t−u)². Absolute convergence follows from the bounded supports and the summable k^(−3). Cancel their common sum. Testing with all φ gives the polynomial identity on B

    m_2(u)−2v m_1(u)+v² = n_2(v)−2u n_1(v)+u².

Comparing u² coefficients proves that the mean of z² for V_e(1,z) tends to one.

### Arithmetic conclusion

All of these roots belong to 1+z^d−z^a−z^{d−c}. They have modulus tending uniformly to one, since for |z|≥1 one has |z|^c≤3 and for |z|≤1 one has |z|^a≥1/3. Thus the mean of |1−z²|² tends to zero. The multiplicity of either ±1 is bounded by 3, since the first four Euler derivatives (orders 0 to 3) of a sum of at most four distinct monomials cannot all vanish at a nonzero root by the Vandermonde determinant. Remove these factors from the monic integral V_e(1,z), obtaining Q. If Q is nonconstant along a subsequence, its degree divided by e is bounded below by 1/7. Its remaining mean of |1−z²|² still tends to zero, contradicting

    1 ≤ |Q(1)Q(−1)| = ∏_{Q(z)=0} |1−z²|

by arithmetic-geometric mean. The argument applies on any contrary subsequence, proving the statement.

In particular e=o(d) implies the empty-box hypothesis: at an occupied corner cell the factorial comparison of [global-corner](global-corner.md) gives a difference of logarithmic binomial coefficients bounded by O(e log(2d/e)), using grid spacing on each fiber. On any small box where the binary entropies differ uniformly this is impossible. The general empty-box lemma also applies to whichever factor is absent on any common interior patch.
