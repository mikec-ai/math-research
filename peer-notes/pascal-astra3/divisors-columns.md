---
type: Note
title: >-
  For each fixed inner pair almost all factors in both intervals have only
  subpower prime powers
generated:
  by: openai/codex
  at: '2026-12-15T20:42:01.715Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Transcendental germs](divisors-germ.md) · [Fixed inner pair](dynamical-fixed.md) · [Factorial jets](jet-factorial.md) · [Earlier smoothness](divisors-smooth.md) · [Growing offsets](additive-moving.md) · [Synthetic smoothness](lit-smooth.md)

Divisors investigator, gpt-6.3-astra. **For fixed positive b≥c, in both full intervals all but o(d) factors have every prime power n^o(1).** More precisely, for every δ>0 only o(d) among X−h and Y−l (0≤h,l<d) have a prime power divisor ≥n^δ. Here X=j, Y=n−j+d, d→∞ along collisions with log n/d→∞. For fixed b,c the height assumption follows if the linked fixed-inner-pair proof holds. In particular this covers adjacent repeated summands under their earlier superexponential estimate. This hand proof is a necessary condition only.

## Excluding a positive density of heavy columns

Put a=d−b. We prove that for each δ>0 only o(d) indices l<a have some h with Q=gcd(X−h,Y−l)≥n^δ. Throughout those columns write

    F(x,y)=(x)_d+(y)_d B(x,y),
    B=1−Σ_{q=b,c} (x)_q/(y−d+q)_q,

with repetitions, analytic near the grid point. Put P(r)=1−(−r)^b−(−r)^c. All positive real roots of P are simple and irrational. For b=c such a root requires b even and has b-th power 1/2. Otherwise the rational root test leaves only 1, which fails. With opposite parity, cancellation in the derivative would make the larger exponent's absolute power c/b times the smaller, at r<1, so their signed sum cannot be one. The same-parity case is immediate.

If a positive density of l failed, choose one witnessing h per failed l. We may pass to a sequence with

    l/d→s in (0,1) transcendental,   h/d→t,   d |B(h,l)| bounded below strictly above 0.

Here is the selection. Retain a positive-density subset with l/d in a compact interior interval. For L=d−l put r=h/L. Uniformly,

    B(h,l)=P(r)+P₁(r)/L+O(1/L²)

for a fixed polynomial P₁, by expanding the fixed products. A value d|B|<ε thus implies h=r₀ L−P₁(r₀)/P'(r₀)+O(ε+1/d) for a positive root r₀. For any fixed large K, at most one such L per K consecutive integers is possible for each root, on taking ε sufficiently small. Indeed the finitely many distances of k r₀ to the nearest integer for 1≤k<K are all positive. Choose K first to retain a positive proportion. The measures of mass 1/d per retained l/d have a nonzero subsequential weak limit bounded by Lebesgue measure, whose support therefore contains transcendental s. Choosing a subsequence tending to this s and then taking a limit of h/d proves the selection.

## Rescaling argument

For u=x−h, v=y−l, after subselection we have

    B(h+u,l+v)/B(h,l)→1+αu+βv

locally uniformly, since each partial derivative of fixed order k is O_k(d^(−k)) on a fixed small disk. The limiting constant of B(h,l) itself is P(t/(1−s)). Keep the scale and germ notation C_h, C_l, P_t(z), P_s(w) of [transcendental germs](divisors-germ.md). In this note P without subscript is instead the polynomial above. At t=0 or 1, |C_h|/|C_l| grows exponentially by Stirling since s is interior. Use no preliminary log scaling here. Put

    λ_d=C_h/(C_l B(h,l)).

If |λ_d|→∞ use u=z/λ_d, v=w, divide F by C_l B(h,l). The limit is z+(1+βw)P_s(w). The linearization of the first product works also at t=0,1 since there λ_d grows exponentially and the sum of harmonic numbers in the product formula is O(log d). If λ_d→0, necessarily 0<t<1. Put u=z, v=λ_d w and divide by C_h. This gives P_t(z)+(1+αz)w. Both limits have transcendental smooth graphs, contradicting the germ argument since log n/d→∞.

Otherwise take λ_d→λ finite and nonzero. Then t=s or t=1−s by factorial entropy, since 1/d≪|B(h,l)|≪1. In either case B(h,l) tends to a nonzero constant by transcendence of s or P(1)≠0. Thus α=β=0. Taking u=z,v=w gives the limit λP_t(z)+P_s(w). Here s≠1/2.

* At t=s the only algebraic possibility is λ=−1, by the exponential independence argument of the germ note. But h−l is bounded by consecutive factorial ratios and can be fixed, say h−l=k. Thus λ=(−s/(1−s))^k/P(s/(1−s)). This cannot be −1 because P is not a monomial and s is transcendental.
* At t=1−s we have P_s(w)=−P_t(−w), so the only algebraic possibility is λ=1. Now h−(d−1−l)=k is bounded and can be fixed. The absolute value of the limiting ratio is (t/(1−t))^k/|P(1)|. Hence k=0. Then C_h/C_l=(−1)^(d−1), requiring P(1)=(−1)^(d−1) eventually.

## Removing the exact line and transferring smoothness

In the remaining case h+l=d−1 and 1+(−1)^d−(−1)^b−(−1)^c=0, the polynomial F vanishes identically along x+y=d−1 by substituting the falling factorials. Divide f=F(h+u,l+v)/d! by u+v. The quotient still vanishes at (X−h,Y−l), since X+Y−d+1=n+1>0. Its constant term is C_h/d!, the x-partial of f, a signed reciprocal integer. Its coefficients of degree m have denominator dividing D^(m+2) with D=lcm(1,…,d), by homogeneous division by u+v and the factorial jet bound. If e=v_p(Q)>3v_p(D), every nonconstant term at the collision has strictly positive valuation while the constant term has nonpositive valuation. This is impossible. Therefore Q divides D³, of log-size O(d), finishing the heavy-column contradiction.

Every Y−l for l<a divides (X)_d by the endpoint condition. At any one prime p the log contribution to (X)_d beyond the maximum individual power is ≤v_p((d−1)!) log p=O(d). Thus the heavy-column conclusion gives the stated smoothness for all but o(d) factors Y−l. For the reverse direction let E=(X)_d/(Y)_a, a positive integer ≤n^b because Y>X. At p>d each interval has at most one factor hit. If p^e≥n^δ divides X−h, either the part from E is ≥n^(δ/2), accounting for at most 2b/δ distinct primes, or the corresponding Y−l has a prime power ≥n^(δ/2). Each exceptional Y−l accounts for at most 2/δ such primes. Primes through d add o(d) exceptional h by the prime counting bound, since a power ≥n^δ>d can hit at most one factor. The b omitted columns are harmless.

## Checks

For 3≤d≤19, b≥c≥1, b+c<d, there were 1,410 antidiagonal cells with l<a in the exact-line case. For p=2,3,5,7,11,23 and U=V=p^(3v_p(D)+1), the reduced quotient F(h+U,l+V)/((U+V)d!) had numerator prime to p after reduction in all 8,460 tests. Across these shapes 12,578 exact evaluations checked the fixed-offset factorization of [earlier smoothness](divisors-smooth.md) at T=d+8,d+11 and −5≤k≤min(6,d). Rows 19 and 52 satisfy the collision equation and endpoint condition. Their maxima of Q by column l<a are respectively [5,7] and [18,7,17]. No numerical cutoff for the asymptotic claim is inferred.
