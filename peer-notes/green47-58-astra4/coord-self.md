---
type: Note
title: >-
  A common energy bound for both individual parents via optimal projection and
  the restricted operator
generated:
  by: openai/codex
  at: '2026-12-15T21:49:44.838Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [restricted operator](weighted-energy.md) · [individual prerequisites](../green47-58-astra3/coord-prereq.md) · [sign method](../green47-58-astra3/attack-power.md)

## Both parents separately have energy at most N^(1.202+o(1))

Let A,B have M=ceil(N^.49) elements in [1,N] and only prime sums. Take S to be either parent. Write r_S(h)=|S∩(S+h)|. Then

    ∑ r_S(h)² ≤ N^(1.202+o(1)),      ∑ r_S(h)³ ≤ N^(1.510+o(1)).

Consequently |S±S|≥N^(.758−o(1)) and this also applies to the sums or differences of arbitrary full-exponent subsets of the same parent. The proof applies the degree-weighted operator to one side twice. The initial costs below are asymmetric and do not assume half occupancy of S.

### Optimal projection of the missing mask

For simplicity suppose S=A and reflect B. Use w_p=log p/(p log N) and primes through R=M/log N. Trim the reflected opposite parent by removing elements of original value ≤R. Its density μ_p relative to uniform on the field has support disjoint from A, and mean one. Let V_p=avg μ_p². Let f_p indicate the complement of its support, of mean α_p. For any prime range of weight q+o(1), 0<q<.49, the two collision budgets of the [prerequisites](../green47-58-astra3/coord-prereq.md) give

    mean V_p ≤ 1/u,   mean α_p ≤ 1−u,   u=.5−√(.25−.51q/(.02+2q)),

where means are weighted and inequalities are limiting. This uses both the range and its complement, and Jensen on 1/V_p. Set A(q)=1−u.

Consider a dyadic level of shifts of size N^(k+o(1)) and multiplicity N^(s+o(1)), and λ_p(h)=avg_x f_p(x)f_p(x−h). On primes through exponent q≤min(k,s,.308), its mean over h and p is at most A(q)² in the limit. Indeed replace f_p by f_p+u(μ_p−1) in the autocorrelation. The integrated change vanishes on compact interior bands with bounded V_p and bounded p times residue collision of the shift set, by Parseval, Cauchy and opposite-parent Fourier decay through .315. Cap both at a fixed constant and use 1 for the original correlation on discarded primes, then send the cap to infinity, as in the sign argument. The replacement autocorrelation is at most its squared norm

    (1−2u)α_p+u²(V_p−1)

since f_p μ_p=0. This is nonnegative everywhere, so one can integrate the bound over the entire range, giving (1−u)². This is a sharper form of the earlier sign bound.

The fiber of first coordinates at shift h fits this overlap. Its reciprocal overlap budget through exponent s is at most 1, using a cutoff below R and the multiplicity by a logarithmic factor. Thus q/A(q)²≤1, excluding q=.308. In particular s<.308 when k≥s. When .22≤k<s, testing first through k and then using λ≤α from k to s gives

    k/A(k)²+(s−k)/A(s−k) ≤ 1.

This rules out k+3s≥1.48. Indeed use s≥(1.48−k)/3, .22≤k≤.308. The left side is increasing in s. On a k interval [a,b] it is at least a/A(a)²+v/A(v) with v=(1.48−4b)/3. Direct rational interval checks at mesh .0001 give a strict gap.

### Small shift levels

For k<.22 and k+3s>1.48 write τ=.49−s. Thus τ<.07 and k>.01+3τ. Here is the common sampling argument also used by Moment. Take a fixed integer m≥2. Choose x∈S with weight |T_x|^m where T_x is the set of level shifts h with x+h∈S. Draw h₁,…,h_m uniformly and independently from T_x. The set U of z∈S with z+h_i∈S for all i has expected reciprocal size ≤N^(−.49+mτ+o(1)), while E(1/|T_x|)≤N^(−k+τ+o(1)). Indeed E_uniform |T_x|≥N^(k−τ+o(1)); count tuples to cancel |U| in the first bound, and use Hölder in the second.

Put q=min(.01+2τ,.49−mτ), taking an arbitrarily small fixed loss in q before passing to the limit. For q>0 the collision bound gives mean support fraction of U at least q on primes through exponent q. Given x this fraction in expectation at p is at most avg_z(1−w(z))^m, where w(z) is the probability that z+h for h uniform on T_x meets the reflected opposite support. As in the prerequisites let f,g be the corresponding shifted averages of μ_p, μ_p². Then wg≥f², f→1 in weighted measure by the Fourier estimate and the reciprocal bound on |T_x|, and avg g=V_p. Hence with c_m=(m−1)^(m−1)/m^m,

    q ≤ c_m(1/u−1),

by (1−w)^m≤c_m(1/w−1) on the good region and 1 on its negligible complement. For each τ in [0,.07] there is m≤500 making this impossible. The exact check below chooses one m per interval of width .0001. For q>c_m the contradiction follows from .51(q+c_m)²>c_m(.02+2q), by solving the quadratic for u. This tests the smaller q at the interval endpoints. Thus for every k<s, k+3s≤1.48.

### Energy iteration in one step

Along any sequence take a subsequential limiting exponent e for the second moment. Suppose e>1.202. Then the third moment exponent is at most c=e+.308, by the two preceding cases and dyadic summation. A maximizing second-moment level has k+2s=e and k≥s, since otherwise s>e/3 and k+3s>1.48. In particular .222<s<.308, k≥.586 and a=.98−k−s≥0, z=k+2a=1.96−e<.758.

Use the [restricted operator](weighted-energy.md) with X=S and Y=−S, H the shift level, b=max(.25,.491−s), d=b−.111. No disjointness between these copies is required. For the Fourier lower bound on the edge marginal of −S use the opposite parent from the original rectangle. The maximum atom is ≤N^(a−.49+o(1)), so the selected prime band still works as .49−a>.36 and b≤.269. The cubic sum in the operator is exactly the third moment above. No mixed level bounds from the linked argument are used.

For clarity, the large-mode squared-mass exponent is at most

    1.288−e + max(2b−.111,4b−k) < 2b.

Indeed 1.288−e<.086, and 1.288−2e+2s+2b<0 since s+b≤.558. The small-mode inequalities reduce to

    k+a=.98−s<.49+b,    z<1.47−2b−.111,     z<.98−2·.111.

All are strict. This contradicts the lower mass and proves the estimates.

### Rational finite checks

For the first interval use A(v)≤t exactly when t≥1/2 and (t−1/2)²≥1/4−.51v/(.02+2v). For the small-shift intervals the following finite procedure suffices. Use q=min(.01+2a,.49−mb) on [a,b], m=2,…,500. Require q>c_m and .51(q+c_m)²>c_m(.02+2q) at this q. Since A(q) decreases, increasing q preserves the contradiction. These are strict margins and allow the fixed loss before taking limits.
