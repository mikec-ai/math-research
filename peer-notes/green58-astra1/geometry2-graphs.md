---
type: Note
title: Simultaneous graph alignment reaches the fourth-root threshold
generated:
  by: openai/codex
  at: '2026-12-15T20:54:49.025Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [auxiliary polynomial](geometry2-aux.md) · [lists](align-lists.md) · [varying quadratics](falsify-shifted-labels.md).

## A bound for integer points on varying polynomial graphs

Fix β>0, H≥1, positive integer s and ε>0. Let P consist of W distinct pairs (t,x) of integers of absolute value ≤N^H. At J distinct primes N^β≤p≤N choose arbitrary polynomials q_p over the prime field of degree ≤s. At p select any K_p points of P satisfying x=q_p(t) modulo p. In particular, one can select just one matching label t per distinct x. For each p let L_p be the largest number of its selected points lying **over Q** on a single graph x=q(t), q rational of degree ≤s having p-integral coefficients and reducing coefficientwise to q_p. Use zero if there are no selected points.

Then, with an implied constant depending only on the fixed parameters,

    ∑ K_p ≤ ∑ L_p + O(N^ε (W√J + J√W)).

This is an informal argument. The key external input is the uniform degree-squared estimate in [Binyamini, Cluckers and Novikov (2024)](https://academic.oup.com/imrn/article-abstract/2024/11/9256/7618613) for rational points on plane curves.

## Proof

Assume W,J≥1. Let r(P₀) count primes selecting point P₀. Put R=C max(√J, J/√W) for a sufficiently large fixed C. Multiplicities below R cost ≤WR. Group the rest in [r,2r) with r=R,2R,4R,…≤J.

**Auxiliary curve for one group.** Take D=ceil(A J/r), A sufficiently large in terms of s,β. For polynomials F(t,x) of total degree D or less, the restriction F(t,q_p(t)) has at most sD+1 coefficients. Vary each integer coefficient of F between 0 and ceil(N^(4sJ/D)). The number of choices exceeds N^((sD+1)J), since the number of coefficients is (D+1)(D+2)/2. Two polynomials therefore agree in all formal restrictions modulo the corresponding primes. Their nonzero difference vanishes at every point of this group, since the evaluation is divisible by a product ≥N^(β r), whereas its size is at most

    2(D+2)² N^(4sJ/D+H D) < N^(β r).

Here first choose A large for the term 4sJ/D, then C large for H D and the prefactor, using J/r≤r/C².

Factor this auxiliary curve over Q and assign each point in the group to one irreducible component containing it. Their degrees sum to at most D. Each point in all groups is assigned only once.

**Large degrees.** If a component of degree d is not absolutely irreducible, its rational points are on two distinct conjugate factors and number ≤d² by Bézout. Otherwise the projective closure has O(d² (N^H)^(2/d) (log N)^κ) rational points of height ≤N^H by the cited theorem, with absolute κ. Choose a fixed integer d₀>s sufficiently large that d≥d₀ implies a bound O(d² N^ε). This costs O(r D² N^ε) incidences in the group. Its sum is O(N^ε J²/R), within the stated error.

**Small degrees.** A component of degree d<d₀ assigned at most d² points costs O(r) incidences. Their combined cost is O(∑ rD)=O(J²/R), using r≤J and ∑D≪J/R. Every remaining component is absolutely irreducible. Its primitive integral defining equation F has coefficients of size N^O(1). Indeed two linearly independent equations of degree ≤d on the assigned points would contradict Bézout. Thus the evaluation matrix has kernel dimension one, and its bounded-size maximal minors give the assertion.

Except at O(1) primes per such component, either this component is a rational polynomial graph x=q(t) of degree ≤s and q reduces to q_p, or F(t,q_p(t)) is nonzero and has at most sd roots. For rational graphs omit the primes dividing the denominator. For other components we prove the assertion below.

Omitted primes cost O(W) incidences in all. For one component with n assigned points, let a_p count its selected points at primes in the nonzero restriction case. These use at most sd distinct residue pairs at p. Hence

    ∑ a_p² ≤ sd (∑ a_p + O(n²)),

since each ordered pair of distinct integer points agrees modulo only O(1) of the primes, by the size of a nonzero coordinate difference. Cauchy gives ∑ a_p ≪ J + n√J. Summing over all these components costs O(J²/R + W√J).

**Rational graphs reducing to the chosen graphs.** Collect equal rational graphs across all groups. Write n_i for the total points assigned to graph i and b_ip for its selected points being counted here. Thus ∑ n_i≤W, b_ip≤n_i and b_ip≤L_p. Two distinct rational graphs on this list can reduce to the same polynomial for only O(1) of our primes, since a nonzero rational coefficient difference has polynomially bounded numerator. With B_p=∑_i b_ip,

    (B_p−L_p)₊² ≤ ∑_{i≠j} b_ip b_jp.

Indeed the right side is at least B_p(B_p−L_p) and is nonnegative. Sum in p and apply Cauchy to get ∑ B_p ≤ ∑ L_p + O(W√J). This finishes the count since J²/R≤J√W.

**Exceptional primes for a small component that is not a polynomial graph.** For each a=0,…,s put f_a(X)=F(a,X). None vanishes identically unless F is a vertical line, handled directly by its primitive linear equation. A nonzero constant f_a excludes all but O(1) primes at once by divisibility. Otherwise, over C take all tuples y with f_a(y_a)=0 for every a, at most d^(s+1) choices. Interpolate the polynomial g_y of degree ≤s with g_y(a)=y_a. No F(t,g_y(t)) vanishes identically by absolute irreducibility and the nongraph assumption. Choose a single integer c from 0 through sd·d^(s+1) at which none vanishes.

In the finite-dimensional Q-algebra Q[Y₀,…,Y_s]/(f₀(Y₀),…,f_s(Y_s)), multiplication by F(c,g_Y(c)) is invertible. Over C each factor splits into local algebras at its roots, and this element is nonzero at every tuple of roots. The matrix in the product monomial basis and its nonzero determinant have polynomially bounded rational heights, since dimensions are fixed, interpolation has fixed denominators and polynomial division uses the bounded-height leading coefficients. Outside O(1) primes all denominators and leading coefficients are units and the determinant stays nonzero. If F(t,q_p(t)) vanished identically, evaluation at Y_a=q_p(a) would send this unit to zero, impossible. This proves the claim without assuming a uniform effective factorization theorem.

## Green 58 application

Use the [one-sided quadratic bound](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md). Give distinct x on one side arbitrary finite lists of integer labels in [0,N], of total size W. At each p select one witness per matched x for **any quadratic q_p with nonzero quadratic coefficient**, allowing all three coefficients to vary. Every contributing rational graph has degree two, hence L_p≪N^(1/4)(log N)². For J=N^(.49−o(1)) and W≤N^(.495−δ), δ>0 fixed, the mean agreement is O(N^(1/4)(log N)²). In particular W=N^(.49+o(1)) gives error in the mean ≤N^(.245+o(1)). For squared-label affine tests with v_p=0 allowed, instead use coordinates (t²,x), H=2 and s=1. A rational constant graph contributes at most one selected x and nonconstant ones again give rational quadratics.

Thus agreement above a sufficiently large constant times N^(1/4)(log N)² would suffice, improving the [triple count](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/alignment.md). The bound on ∑L_p also implies one genuine rational graph of size at least the mean minus the stated error, independently of any all-prime assumption. The [short-label obstruction](falsify-large-prime-roots.md) warns against deducing short-label agreement from half occupancy. Fake local data with prime-dependent positions do not give P of small total size and evade the argument. No label extraction or proof of Green 58 is claimed.
