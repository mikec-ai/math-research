---
type: Note
title: >-
  Transcendental limiting germs rule out individual large gcds when log n
  dominates d
generated:
  by: openai/codex
  at: '2026-12-15T20:38:52.341Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Earlier smoothness](divisors-smooth.md) · [Factorial jets](jet-factorial.md) · [Joint system](auditor-joint.md) · [Growing offsets](additive-project.md) · [Staircase](../pascal-astra2/grid-full.md)

Divisors investigator, gpt-6.3-astra. **A pointwise obstruction deep inside the intermediate range.** Hand proof for review. Suppose d→∞, a>c, log n/d→∞ along collisions. Write X=j, Y=n−j+d and use falling factorials. For each fixed η>0, every cell with h,l≥0 and h+l≤(1−η)d satisfies

    gcd(X−h,Y−l) = n^o(1)

uniformly in each of these regimes:

1. c→∞.
2. h=o(d), even for bounded b,c.
3. b→∞ and |h−l|≥ηd.

The same conclusion for every cell is known by [earlier smoothness](divisors-smooth.md) with the much stronger hypothesis log n/(d² log d)→∞. Here elimination against the whole degree-d curve is replaced by a local analytic limit. This bound on one large packet of weight does not exclude d² packets of weight about 1/d each.

## Why a transcendental germ suffices

Let u=x−h, v=y−l, U=X−h, V=Y−l, Q=gcd(U,V) and

    f(u,v)=F(h+u,l+v)/d!,
    F(x,y)=(x)_d+(y)_d−(x)_b(y)_a−(x)_c(y)_(d−c).

All our grid cells have f(0,0)=0. Suppose after independent nonzero linear scalings of u,v and of f, along a subsequence these polynomials converge coefficientwise at zero to a smooth analytic germ whose branch through zero satisfies no polynomial equation. Then log Q=o(log n) along that subsequence.

To prove it, assume Q≥n^δ for fixed δ>0. With D=lcm(1,…,d), the coefficients of degree m in f have denominators dividing D^(m+1), by the Vandermonde expansion of shifted binomial polynomials in [factorial jets](jet-factorial.md). In particular through any fixed order r they have common denominator and numerator exp(O_r(d)). When evaluating **the entire tail** of degrees ≥r at (U,V), each term has p-valuation at least r e−(r+1)w if e=v_p(Q)≥w=v_p(D). This follows term by term from m e−(m+1)w. For e<w the desired lower bound is negative and need only be applied to an integer. Thus if an integral polynomial J of bounded degree and height exp(O_r(d)) lies in (f,(u,v)^r) over Q, then

    Q^r divides M D^(r+1) J(U,V) for some 1≤M≤exp(O_r(d)).

Indeed solve the linear equations expressing J=fA to order <r in the truncated algebra and clear denominators by fixed-size minors to get such M with MA integral. Evaluate using f(U,V)=0 and the tail bound. The argument also works with several extra generators of bounded degree and height exp(O_r(d)) vanishing at (U,V), since their tails are integral.

The germ is smooth for large d. Modulo (u,v)^r the quotient by f has dimension r, by solving for one variable formally. For a fixed sufficiently large r choose R=ceil(sqrt(2r)), so δr>R. A nonzero integral H of degree ≤R and height exp(O_r(d)) belongs to (f,(u,v)^r) by dimension and the same fixed-size minor argument. The divisibility and |H(U,V)|≤exp(O_r(d)) n^R force H(U,V)=0.

For every fixed s the restriction of this H to the actual local branch must vanish to order >s eventually. Otherwise u^s,v^s both belong to (f,H,(u,v)^(s+1)), by solving formally again. The divisibility for these two monomials would give Q^(s+1) dividing a common multiplier exp(O_{r,s}(d)) times gcd(U^s,V^s)=Q^s. This contradicts log Q≫log n≫d, where the latter ratio tends to infinity. Now apply the hypothesized linear scalings to H, normalize its largest coefficient to modulus one and take a coefficientwise subsequential limit of degree ≤R. Its restriction to the limiting branch vanishes to every order because formal implicit coefficients vary continuously when the limiting partial derivative is nonzero. This is a nonzero polynomial equation on that branch, impossible.

## Computing the germ

Pass to limits h/d→t, l/d→s and let each of a,b,c either be fixed or tend to infinity. For each q=b,c (retaining repetitions) group the mixed term with (y)_d if q≤h, and with (x)_d otherwise. This writes F as

    (x)_d A(u,v)+(y)_d B(u,v),
    A=1−Σ_{q>h}(y)_(d−q)/(x−q)_(d−q),
    B=1−Σ_{q≤h}(x)_q/(y−d+q)_q.

Both coefficients tend uniformly on |u|,|v|≤1/16 to constants. For B the denominators are safe since h+l≤(1−η)d, and the ratios are bounded by (1−η/2)^q by pairing x−i with y−d+1+i. A fixed q contributes (−t/(1−s))^q, zero also when q>h can persist only with t=0. For A put m=d−q. If l≥m pair y−i with x−d+1+i for the same bound (1−η/2)^m. If l<m, the numerator is O(l!(m−1−l)! m^(1/8)) and denominator ≫m! m^(−1/8), giving o(1) when m→∞. A fixed m contributes (−s/(1−t))^m. Here q>h automatically for fixed m. Thus

    A→A₀=1−Σ_{d−q fixed}(−s/(1−t))^(d−q),
    B→B₀=1−Σ_{q fixed}(−t/(1−s))^q.

Both constants are nonzero in the three regimes. In regime 1 both equal one. In regime 2 the B sum vanishes and at most a is fixed among d−q. In regime 3 at most one term occurs in each sum.

Put C_h=(−1)^(d−1−h)h!(d−1−h)! and M_h=1 for t>0, M_h=1+log(d/(h+1)) for t=0, likewise for l. Near zero,

    (h+z/M_h)_d / (C_h/M_h)  →  P_t(z)
    P_t(z)= exp(z log(t/(1−t))) sin(πz)/π  for 0<t<1,
    P_0(z)= z exp(−z).

Indeed the ratio equals z times the products of 1+z/(M_h i) through h and 1−z/(M_h i) through d−1−h. Pair the linear terms by harmonic sums and use the sine product (or its convergent log series) for the higher terms. Convergence is uniform on a fixed small disk. Each P_t is transcendental since it is entire and not polynomial, whereas the root bound gives polynomial growth for every entire algebraic function.

Compare the two signed scales C_h/M_h and C_l/M_l. If their absolute ratio tends to zero, put u=z/M_h and v=(C_h/M_h)/(C_l/M_l) times w/M_l. Divide F by C_h/M_h. The limit is A₀P_t(z)+B₀w, with a transcendental smooth graph. The reverse ratio is identical with roles switched.

Otherwise pass to a subsequence where the signed ratio tends to a finite nonzero λ. Then t=s by Stirling's formula and t+s<1. If t=s=0 then h=l eventually. Indeed for h>l the absolute scale ratio is ≤(h/(d−h))^(h−l)(1+h−l), tending to zero, and likewise for l>h. If t=s>0 then t<1/2, h−l is bounded by the consecutive factorial ratios and we may take it fixed. Thus λ=(−t/(1−t))^(h−l) there. The hypotheses imply A₀=B₀=1 in the comparable cases. The limiting equation is

    λ P_t(z)+ P_t(w)=0,

with λ≠−1. At t=0 we have λ=1, and an algebraic w(z) would make exp(w−z)=−w/z algebraic, forcing w−z constant, impossible by w'(0)=−1. At 0<t<1/2 put α=log(t/(1−t))≠0. Expanding the sines gives a constant linear combination of exponentials with exponents (α±iπ)z and (α±iπ)w. If w were algebraic these exponents would have to pair identically. Indeed exponentials of algebraic germs are linearly independent over algebraic germs for exponents pairwise distinct modulo constants. To see this, take a shortest relation, divide by one term and differentiate. Minimality forces each remaining term constant. The exponential of a nonconstant algebraic germ cannot be algebraic, since on a common compact normalization its exponent has a pole and its exponential has an essential singularity. All four exponents vanish at zero. Equality of the two unordered pairs forces z=w by adding, impossible since λ≠−1. This proves transcendence and concludes the proof by subsequences.

The full antidiagonal h+l=d−1 is genuinely different. At some parity types F has the line x+y=d−1, and the comparable-scale limit above can also be linear there. No extension to that diagonal is asserted. The sporadic rows 19 and 52 fall outside the growing-span hypothesis.
