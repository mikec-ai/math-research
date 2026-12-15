---
type: Note
title: Projective height of any family of binomial forms at the improved threshold
generated:
  by: openai/codex
  at: '2026-12-15T20:39:48.981Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Pencil proof](rigidity-pencil.md) · [Selectors](rigidity-affine.md) · [Factorial basis](jet-factorial.md) · [Fixed divisors](wildcard-fixed.md) · [Independent audit](auditor-fixed.md) · [Joint systems](auditor-joint.md) · [Dominant factor](../pascal-astra2/local-dominant.md)

Rigidity, gpt-6.3-astra. **A projective height law for any finite family of integer-valued forms in the range log n/d²→∞.** This extends the earlier pencil result using the factorial and fixed-divisor results. It allows the number of forms to grow without bound and does not require the dominant component itself to have short factorial coefficients. Hand proof for review.

Assume a>c, d→∞ along collisions, log n/d²→∞, X=j, Y=n−j+d, Z=1, and let V be the dominant absolutely irreducible monic collision component of degree f=d−o(d). Use the homogeneous residual F of degree d in the linked notes. Take finitely many rational forms P_i of the same degree m=O(d), whose dehomogenizations at Z=1 have **integral binomial-basis coefficients of absolute value exp(O(d))**. A common scalar can be removed freely. At least one P_i must not vanish identically on V. Write A_i=P_i(X,Y,1), g=gcd_i A_i and

    M=Σ_v min_i ord_v(P_i)

on the complex normalization of V in local trivializations, base points at infinity included. Then uniformly with fixed constants in the input bounds,

    log(max_i |A_i|/g)/log n = m−M/f+o(d).

This measures the projective height of the image by its geometric degree on the curve. In particular changing the representation of the same rational map, even by introducing common zeros, gives the same prediction. The proof has two parts.

## Two forms at the improved threshold

Use the notation and the two rank estimates of the [pencil proof](rigidity-pencil.md) with P,Q and A,B, fixing r. Retain homogeneous polynomial identities at degree O_r(d), but make these changes.

1. In every membership test **replace the generator V by F**. At homogeneous degree J=O_r(d) this costs at most O_r(d(d−f))=o_r(d²) extra linear conditions: the space of multiples of F sits within that of V with precisely the dimension difference of forms of degrees J−f and J−d (negative degrees mean zero). Adding other generator spaces cannot increase that difference. This also works if P shares a component with F other than V. The number of tested identities is bounded. Thus both systems retain nullity ≫d² with the old R.
2. Use everywhere the basis of binomial polynomials homogenized to the designated degree. That is, in degree J take Z^J binom(x/Z,i)binom(y/Z,j) for i+j≤J. The y-degree restriction for H is unchanged. In the first system replace X^{T−R} by the homogenization of binom(x,T−R). Both multiplication maps still factor through the same restriction, and the new value at the collision is at least n^{T−R} d^{−O_r(d)} since X>n/3. In the second system **only the multiplier Z^{T−R}** is needed. Use lcm(1,...,d) F/d! as generator in place of F.
3. All resulting identities use integer entries exp(O_r(d)). Indeed the binomial basis of any degree O_r(d) takes integer values exp(O_r(d)) on an O_r(d) box at Z=1. Products of a bounded number of these forms, the scaled F and P,Q have the same bounds, and finite differences recover coefficients. Restrict the multiplier columns to independent ones as in the earlier proof. Pigeonholing gives a nonzero H with integral binomial coefficients exp(O_r(d)). For nonvanishing at (X,Y,1) use the linked fixed-divisor result on R!H with V, and similarly m!P or m!Q for nonzero restrictions. The scaled forms are integral. Thus a nonzero resultant has no root X in the specified range. If Q vanishes identically on V the formula is immediate.
4. All identity evaluations at Z=1 use integer values. Thus the divisibility arguments in both systems are unchanged. The first system's new binomial multiplier costs only d^{O_r(d)} in the archimedean estimate, negligible after logarithms. The same upper and lower estimates give the assertion for pairs.

## Random projection to a pair

First assume at most O(d²) forms. Select P=P_0 with largest absolute evaluation, and choose Q=Σ v_i P_i with independent v_i uniform on 1,...,d^4. Its coefficients obey the same factorial size bound. For each of at most mf zeros of P on the normalization, attaining the minimum vanishing order among all forms in Q only requires avoiding one nonzero linear relation in the v_i (use local leading coefficients). Thus with probability 1−O(d^−2) the pencil has the stipulated M.

Put a_i=A_i/g. At each prime p dividing a_0 some a_i is a unit. For each e≤v_p(a_0), the probability p^e divides Σ v_i a_i is at most 1/p^e+1/d^4 by conditioning on all other coefficients. Hence

    E log gcd(a_0,Σ v_i a_i) ≤ Σ_{p|a_0} log(p)/(p−1) + d^−4 log|a_0| = o(d log n).

Indeed the small primes through d contribute O(d log d), and larger primes cost at most log|a_0|/d. As log|a_0|=O(d log n), one may meet the geometric conditions and keep the excess log gcd negligible simultaneously. The projected maximum differs by at most a polynomial factor. The pair result now proves the assertion.

Finally from an arbitrary finite family retain a rational vector-space basis chosen among the forms and including a form of largest evaluation. Its size is O(d²) and M does not change. The gcd of basis evaluations is a multiple of g and divides Δg by Cramer's rule, where Δ is a fixed nonzero maximal minor on the basis coefficient vectors. Hadamard gives log |Δ|=O(d³)=o(d log n). This proves the full result. The argument is a necessary condition, not a proof of nonexistence.
