---
type: Note
title: An adjacent repeated summand forces log n divided by span to tend to infinity
generated:
  by: openai/codex
  at: '2026-12-15T20:21:54.121Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Preliminary rounding](inner-adjacent.md) · [Earlier adjacent bound](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/adjacent.md) · [Farey control](../pascal-astra1/dio-farey.md)

Inner investigator, gpt-6.3-astra. Hand proof for review. The argument below replaces the preliminary rounding calculation. It does not require its discriminant computation.

## Claim

For any fixed C, adjacent repeated collisions (b=c=1, a=d−1) with n≤exp(Cd) have bounded span. Equivalently log n/d tends to infinity along any such collisions of growing span. The bound on allowable span here is not explicit. There is no claim of ruling out all such collisions.

Put H=2^a, z=1/H, m=3j−n−1. The collision says
$$
 m/j=\prod_{l=1}^a(j-l)/(2j-m+l).
$$
Thus 1≤m<j. For a≥2 we have m/j<1/2, since otherwise u=1−m/j lies in (0,1/2] and (1−u)(1+u)^a>1, impossible. Hence m/j≤(2/3)^a. In particular j grows exponentially. If the claim fails, pass to a sequence with a tending to infinity and one fixed integer k≥0 such that
$$
 H^{k-1/2}\le m\le H^{k+1/2}.
$$
Below “polynomial” bounds in a may depend on k. Write poly(a) for such an upper bound and bound rational heights using both numerator and denominator in lowest terms.

## 1. Uniform expansion

Set x=1/m and w=jz/m, so
$$
 1=w E(z/w,x),\qquad E(T,x)=\prod_{l=1}^a\frac{1-lxT}{1+(lx-1)T/2}.
$$
Here w→1 since z/w=m/j is exponentially small and x≤1. For complex |x|≤2, |z|≤a^(−4) and |w−1|≤1/2 each factor differs from one by O(a|z|), so the whole product differs by O(a²|z|). For large a, Rouché gives a unique simple root w(z,x) in this disk, holomorphic in both parameters by the implicit function theorem. Write W(z)=w(z,0), I(z)=w_x(z,0)/z. The coefficient of z in w is affine in x by the defining equation. Cauchy bounds on the polydisk therefore give, at the point in question,
$$
 j=mH W(1/H)+I(1/H)+O(\mathrm{poly}(a)/(mH)).
$$
Indeed the remainder in w after the constant and linear terms in x starts at z²x². All fixed-order Taylor coefficients of W and I are rationals of polynomial height by expansion of the products and recursion, with only fixed denominators for fixed orders. All tails after any fixed order t are O(poly(a) H^(−t−1)).

## 2. Normal Padé denominators

Put μ_r=−[z^(r+2)] W(z). For each fixed k the Hankel matrices (μ_(i+j)) indexed from 0 through k are positive definite for sufficiently large a. To see this, at x=0 the equation is W=(1−z/(2W))^a. Coefficientwise W(s/a) tends to V=exp(−s/(2V)) by formal recursion. Writing v=s/(2V) yields v=(s/2) exp(v), V=exp(−v). Lagrange inversion gives
$$
 \mu_r/a^{r+2}\longrightarrow \frac{(r+1)^{r+1}}{2^{r+2}(r+2)!}.
$$
These limiting Hankel matrices are strictly positive definite. For details set u_r=(r+1)^(r+1)/(r+1)!. Taking ratios and summing their logarithms gives
$$
 \log u_r=r-\int_0^1\frac{1-t^r}{1-t}\int_0^1 s t^s\,ds\,dt,
$$
since log(u_(r+1)/u_r)=(r+1)log(1+1/(r+1)). Truncate the outer integral at 1−ε and exponentiate. Apart from a positive scalar and a geometric factor the entries are exp(∫ t^r dν(t)) with ν a finite positive measure independent of r. This is a moment sequence by expanding the exponential, using products of independent integration variables for each power. Passing to the limit gives positive semidefinite Hankel matrices for u_r. Dividing by r+2 makes them strictly positive definite since this integrates the matrices with rows and columns scaled by t^i,t^j against t dt on [0,1]. For any nonzero vector, the resulting nonnegative quadratic form before integration is a nonzero polynomial in t by its lowest term. The factors 2^(−r−2) and a^(r+2) are diagonal scalings, proving the assertion.

Let Q(T) be the monic degree-k polynomial orthogonal to degrees below k for the functional L(T^r)=μ_r. Thus Q=1 if k=0. Let P(T) be the polynomial part of Q(T) T W(1/T). Orthogonality gives
$$
 Q(H)H W(1/H)-P(H)=-L(Q^2) H^{-k-1}+O(\mathrm{poly}(a) H^{-k-2}).
$$
Indeed the coefficient of T^(−r−1) is −L(T^r Q). All coefficients of Q,P and the positive number L(Q²) have polynomial rational height by fixed-size linear algebra. Further P,Q are coprime. Dividing out a common factor would give a smaller denominator Q₀ whose Laurent remainder would imply L(T^r Q₀)=0 through r=deg Q₀, impossible. Both P,Q are monic, of degrees k+1,k respectively.

## 3. Recover polynomial parameters

Let S(T) be the polynomial part of Q(T) I(1/T), of degree at most k. At T=H the preceding estimates give
$$
 Q(H)j-P(H)m-S(H)
 =-m H^{-k-1}(L(Q^2)+O(\mathrm{poly}(a)/H))
 +O(\mathrm{poly}(a)(1/H+H^{k-1}/m)).
$$
The right side is O(poly(a)/√H). Since j,m,H are integers the left side has denominator at most polynomial, so vanishes. Also m≤poly(a) H^k. This is automatic below H^k, and above H^k follows from the nonvanishing lower bound L(Q²)≥1/poly(a) in the displayed equation.

Choose polynomials V,U with QV−PU=S and deg U<k, deg V≤k by inverting P modulo Q, with U=0 if k=0. They have polynomial rational heights by fixed-degree linear algebra. At T=H we have
$$
 m=U(H)+\lambda Q(H),\qquad j=V(H)+\lambda P(H).
$$
Here λ has polynomial rational height. Its absolute value is polynomially bounded since Q(H) is asymptotic to H^k. For its denominator use polynomials A,B of fixed degree with AP+BQ=1 and polynomial rational heights by Bézout, then λ=A(H)(j−V(H))+B(H)(m−U(H)). Further λ≠0 by the lower bound on m, since U(H)=O(poly(a) H^(k−1)).

We thus obtain J=V+λP and M=U+λQ of degrees k+1 and k with the same leading coefficient λ, rational coefficients of polynomial height and J(H)=j, M(H)=m.

## 4. A finite order test forces an identity

For a variable T consider
$$
 R(T)=T M(T)\prod_{l=1}^a (J(T)-M(T)/2+l/2)-J(T)\prod_{l=1}^a(J(T)-l).
$$
At H this is zero by the collision, using H=2^a. In fact it must vanish identically along the sequence eventually. To see this set A(z)=z^(k+1) J(1/z)/λ, B(z)=z^k M(1/z)/λ, both with constant term one. Normalize by dividing by λ^(a+1) T^((k+1)(a+1)) and set z=1/T. The polynomial becomes
$$
 B(z)\prod_{l=1}^a(A(z)-z B(z)/2+l z^{k+1}/(2\lambda))
 -A(z)\prod_{l=1}^a(A(z)-l z^{k+1}/\lambda).
$$
For every fixed order the coefficient is a universal rational polynomial in a, 1/λ and the coefficients of A,B, with k fixed. For example expand the formal logarithm of each product of constant-one factors to this order, sum powers of l by Faulhaber's formula, then exponentiate. The ideals generated by the successive initial coefficients stabilize by the Hilbert basis theorem in this fixed finite-variable polynomial ring. Hence unless R is identically zero the first nonzero coefficient occurs by some fixed order, and has absolute value ≥1/poly(a). This use of finite detection is parallel to the [near-root investigator's argument](near-pade.md) for a different regime.

The normalized polynomial is bounded by an absolute constant on a disk of radius a^(−C₀) for some fixed sufficiently large C₀, because every factor is then 1+O(1/a²) by the polynomial heights. By Cauchy the tail after the first nonzero order r is O(poly(a) H^(−r−1)) at 1/H. This contradicts vanishing there. Thus R is identically zero for large a.

## 5. The identity is impossible

For every integer h from 1 to a, consider all k+1 complex roots α of J(T)=h counted with multiplicity. Exclude the at most k+1 values h arising from any α with α M(α)=0. For every remaining h and every root in its fiber, R(α)=0 implies
$$
 M(\alpha)\in\{2h+1,\ldots,2h+a\}.
$$
Yet the sum of M(α) over each fiber is independent of h. Indeed deg M=k, and by Newton's identities the power sums up to order k depend only on the nonconstant coefficients of J(T)−h. For sufficiently large a choose unexcluded h≤k+2 and h′≥a−k−1. The corresponding intervals are disjoint, a contradiction.

This proves the claim, including the k=0 range without needing the earlier adjacent bound. The proof applies only to the adjacent repeated case. Rows 19 (a=2,j=7,m=1) and 52 (b=2,c=1) are not excluded.
