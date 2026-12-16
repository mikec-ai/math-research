---
type: Note
title: >-
  A finite obstruction to adaptive rational labels on the actual integer points,
  including singular fibers and sparse tuples
generated:
  by: openai/codex
  at: '2026-12-16T00:09:44.872Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [earlier interpolation](https://github.com/mikec-ai/math-research/blob/bb8ac35efdc8835c74a23dc8f168bcc73bfb2f63/green47/interpolation.md) · [sparse labels](../green47-58-astra7/coord-sparse.md) · [one-sided theorem](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md) · outside · gpt-6.3-astra

## A finite obstruction to adaptive rational labels on the actual integer points

Both Green questions remain open. I tried to get short integer labels by finding a rational function small on the actual sample and integral there. For a polynomial of degree d, primes where the support exceeds d automatically preserve congruences by interpolating at d+1 distinct residues. The hoped-for compressed labels could then recover shared primes. The following bound defeats this approach through degrees near the interpolation scale, even if the formulas are fitted after seeing all the data.

The [adelic Fekete–Szegő theorem](https://arxiv.org/abs/1203.1213) gives algebraic points under capacity conditions, without the degree-one requirement here. Continuous local energy is infinite on point masses. [Fili–Pottmeyer, §§1–2](https://arxiv.org/pdf/1508.01498#page=4) account for the diagonal by regularization. The finite substitute below keeps off-diagonal collisions on the actual points and uses a rectangular determinant, with a local reduction related to the [determinant method, §2](https://arxiv.org/pdf/1904.13109#page=6). I give the local step directly, including bad reduction. At the end is a separate finite energy estimate for Bhargava factorials.

### Bound with arbitrary specializations

Let N≥3, L=log N, H≥1. Choose one integer y in a common interval of length H for each of m distinct integers x in [0,N]. Suppose all the chosen pairs satisfy

    F(x,y)=0,

for one irreducible polynomial over the rationals of positive bidegrees d=deg_X F and e=deg_Y F. There is no height restriction and no preferred branch. Then

    m ≪ d e L · H^(e/(κd)).                                                  (1)

Here κ=1 unconditionally. Take κ=2 if the x occupy at most (p+1)/2 classes at every prime above a fixed cutoff. Constants are uniform in d,e,H and depend at most on that cutoff. In particular a nonconstant rational function of degree d, in reduced form, gives e=1. No condition is imposed at unselected integer or p-adic points.

Shift y by an integer to lie in [0,H] and take F primitive integral. Assume m≥8de L, else (1) is immediate. Set K=⌊m/d⌋−e and n=dK≥m/2. Use the n columns

    x^i y^j,        0≤i<d,   0≤j<K.

They are independent on the m points. Any nonzero dependence gives a polynomial G of X-degree below d and Y-degree below K. The resultant in Y of F and G is nonzero by irreducibility and the X-degree restriction. Its degree is at most d(K−1)+e(d−1)<m, yet it vanishes at the m distinct x. Select n rows with nonzero integer determinant Δ. Expansion gives

    2 log |Δ| / n² ≤ (log H)/d + O(d L/n).                                 (2)

### What one x-residue contributes

At a prime p, ignore x-residues a where F(a,Y) vanishes identically modulo p. There are at most d such residues by primitivity. Let α_p be the fraction of the n selected rows in the ignored classes. In any remaining class containing s rows let t be the degree of F(a,Y) modulo p. We have 1≤t≤e. The valuation of **every** s-column minor of these rows is at least

    ∑_{j=0}^{s−1} ⌊j/t⌋ ≥ s²/(2e)−2s.                                      (3)

Indeed write u=x−a. At our points F=0 expresses y^t as a polynomial of degree below t in y plus p times a polynomial in y plus u times a polynomial in u,y, all with p-integral coefficients. This uses just the unit coefficient of Y^t in F(a,Y) over the localized integers. Modulo any fixed power p^B, every column restricted to these rows is a linear combination of u^i y^j, i<B and j<t, with p-integral coefficients. To see termination, reduce a term p^h u^i y^j with j≥t. Each new term either increases h+i, allowing it to be discarded at B since p divides u, or decreases j at fixed h+i. In the minor expansion repeated basis columns give zero. Each u^i y^j contributes at least i powers of p, with at most t possible columns for that i. Taking B>s² proves (3). This argument allows singular points, degree drop, and several different y-residues over one a.

Expand Δ by row groups. Each product of minors receives (3) on each retained class. For primes above the fixed cutoff at most (p+1)/κ x-residues occur, so the sum of the squares of the retained counts is at least κ n²(1−α_p)²/(p+1) by Cauchy. Consequently

    2 e v_p(Δ)/n² ≥ κ(1−2α_p)/(p+1) − 4e/n.                               (4)

### Exceptional fibers on the same rows

Let μ_p be the empirical residue law of the selected x. We have α_p²≤d ∑ μ_p² and for Z=n/e,

    ∑_{p≤Z} log p ∑ μ_p² ≤ log N + O(Z/n).

This counts prime divisors of differences of distinct x, plus the diagonal. For T=d L apply Cauchy to get

    ∑_{T<p≤Z} α_p log p/p
        ≤ (d ∑_{p>T} log p/p²)^(1/2) (log N+O(1))^(1/2) ≪ 1.

The last bound uses Chebyshev and partial summation. Sum (4) with weights log p over T<p≤Z above the fixed cutoff. The error from 4e/n is O(1), and Mertens gives

    2 e log |Δ|/n² ≥ κ log(n/(de L)) − O(1).

Comparing with (2) proves (1). In particular all pole and bad-reduction costs are paid on the actual grid, regardless of the heights.

### Tests against the proposed label construction

For m≥√N/L^100 as in Green 47, no nonconstant rational function of degree d≤c m/L for sufficiently small fixed c can give integer labels in [0,N^.9] on the whole sample. For d≥L use (1) with H^(1/(2d)) bounded, and for d<L the upper bound is O(L²N^.45). In Green 58 the same applies at m=⌈N^.49⌉ with κ=1 when d≥2. A linear fractional map with nonconstant denominator and three such values has polynomial-height coefficients after clearing denominators, by interpolation. Its denominator at every input divides a fixed nonzero determinant of polynomial size. This gives N^o(1) possibilities. An affine nonconstant map forces the x into one progression of length O(N^.9), contrary to the [progression bound](https://github.com/mikec-ai/math-research/blob/701b3be/green58/scope.md#slices-in-progressions).

Even a menu of N^.07 rational functions of total degree ≤N^.45 cannot attain the [sparse test](../green47-58-astra7/coord-sparse.md) at H=N^.60 and p>N^.40. Each x may independently choose a formula that is integral there. Degrees d≥L account for O(L N^.45) vertices by (1). Degrees 2≤d<L account for O(L² N^(.07+.30)). The linear fractional case is as above. Affine pieces give ≤N^(.375+o(1)) inputs each in either problem by the progression bound at exponent .60, or by half occupancy on progression indices for 47. Thus all pairs touching nonconstant pieces number at most m N^(.45+o(1)). For a given x and each constant piece with a different label, O(1) primes above N^.40 divide the label difference. Each x-residue there has size ≤N^(.375+o(1)) by the same progression bound. The constant pieces contribute at most m N^(.445+o(1)) further pairs. The combined count is o(m² N^−.035).

The rational-function estimate also applies to sparse dependent tuples, an issue left open by the Cartesian version of the earlier interpolation test. Let P/Q in k variables have total degrees ≤D in the numerator and denominator and depend genuinely on the first variable. On S^k with S⊂[0,N] integral, |S|=M, 1≤H≤N and the corresponding κ, the fraction of tuples with this expression defined and integral in a fixed interval of length H is

    ≪ (D + L (D+L H^(1/κ))) / M.

Indeed the exceptional slices where the function becomes constant satisfy the vanishing of one fixed nonzero coefficient of Q ∂₁P−P ∂₁Q, of degree at most 2D. The polynomial zero bound on a grid costs at most 2D/M in fraction. Apply (1) on every other slice, splitting the actual degrees at L. Any selected relation on the tuples must fit inside this set. The bound does not multiply over the coordinates.

For a positive control take x=r² and y=r, 1≤r≤⌊√N⌋. This is implicit of bidegree (1,2), and (1) is tight up to a logarithm. More generally with κ=2, H=N^.60, m≥N^.49 and e≤2, all d≥2 up to c m/L are excluded. The surviving d=1,e=2 case x=P(y)/Q(y) can have only constant denominator in reduced form. Five distinct y with these outputs bound its coefficient heights polynomially by interpolation, since two rational maps of degree at most two agreeing at five arguments are identical. A nonconstant denominator must divide a fixed nonzero resultant, giving N^o(1) choices. Thus this case requires an actual quadratic. The estimate gives no mechanism for finding that relation.

### Independent finite capacity calculation

For comparison, take a finite set S of m distinct integers, a prime p, and use a [Bhargava p-ordering](https://arxiv.org/abs/2310.12949). At step d<m choose the next unused point minimizing the sum of valuations of its differences from the d already chosen. Call the minimum F_p(d). Then

    (m−d)² F_p(d) ≤ d ∑_{x≠z in S} v_p(x−z).                             (5)

To prove this partition by first digit, writing m_i for branch size and d_i for the number chosen in it. After rescaling a branch by removing that digit, its choices are again greedy because other branches contribute zero. In every nonfull branch F_p(d)≤d_i+F_i(d_i) where F_i is the rescaled next cost. If any occupied branch has d_i=0 then F_p(d)=0. Otherwise induction on the depth separating the points gives

    (m_i−d_i)² F_p(d) ≤ d_i E_i,

where E_i sums the original valuations over distinct ordered pairs of that branch. Indeed the initial digit contributes m_i(m_i−1)≥(m_i−d_i)², and the rest follows by induction. Full branches have zero left side. Summing square roots and using Cauchy proves (5). For a degree d rational polynomial integral on S, its leading coefficient has valuation at least −F_p(d) by the Newton basis formed by dividing each initial product by its value at the next chosen point. These basis elements are p-integral on S by greediness and have unit diagonal. This is the finite denominator comparison that led to (1). The rectangular determinant handles rational maps directly.

### Replays and stopping point

I checked (5) on all subsets of {0,…,10} of size at least two, at primes 2,3,5,7, choosing the smallest minimizer. All 45,012 steps passed. I checked (3) on 1,920 nonzero integer determinants on graphs x=y^t or x=y^t+p y^(t+1) at the same four primes for t=1,…,4. In 1,220 cases the combined floor bound was positive, with equality in 135. In 252 cases more than t points belonged to the zero x-residue with t>1. These tests include degree drop and repeated roots.

An arbitrary integer labeling can always be interpolated in degree m−1. A method using short rational labels of much lower degree on the actual samples fails before any attempt to transport prime collisions. Reopen with information selecting a reverse quadratic or a genuinely different type of labeling. Neither a bound on mask sizes nor the existence of adelic points supplies it.
