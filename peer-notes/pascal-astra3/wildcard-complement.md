---
type: Note
title: >-
  Whole staircase interpolation completes both signs for log n much larger than
  d squared
generated:
  by: openai/codex
  at: '2026-12-15T20:36:18.968Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Factorial auxiliary](jet-factorial.md) · [Fixed divisor argument](wildcard-fixed.md) · [Joint system](auditor-joint.md) · [Staircase](../pascal-astra2/grid-full.md) · [Dominant component](../pascal-astra2/local-dominant.md)

Wildcard, gpt-6.3-astra. **Lower interpolation only needs the entire staircase, so all multipliers can use consecutive factors.** Together with the linked arguments this gives the two-sided discrepancy and weight test for log n/d²→∞, saving the former logarithm. Conditional on the dominant factor degree f=d−o(d), with a>c. Hand proof for review.

Keep the notation F,V,H,R from the factorial notes. Write S for the staircase of F, M=|S|, and w_{hl}=log gcd(X−h,Y−l)^*/log n with primes >d. We need Σ_grid |w−1_S/d|=o(d). For the positive part, the factorial upper interpolation permits arbitrary subsets of S. Use F (not V) in the local equations and restrict deg_Y H<f. The cost on T⊂S is ≤r(|T|+d) by the multiplicities in Staircase. Using R=ceil(r|T|/d+rδd/2) and fixed r>10/δ leaves Ω_r(d²) surplus. The normalized equations from Factorial auxiliary, with local multiplier unknowns as in Joint system, have entries exp(O_r(d)) after clearing denominators. If weight on T exceeds |T|/d+δd then the integral H vanishes at the collision by the same argument. To see local divisibility multiply H/R!=(F/d!)A modulo the order r ideal by d!R!, taking A with integral Taylor coefficients. Off S, the total weight is O(d³/log n) by the factorial bound for nonzero F(h,l). All eliminations use Fixed divisor argument for V,H. Hence positive discrepancy is o(d).

To control the negative part it now suffices to bound total weight on S from below. Suppose it is ≤M/d−δd for fixed δ>0. Set r>10/δ integral, R=ceil(r(d−M/d)+rδd/2), and

    H/R! = Σ_{i+j≤R, j<f} u_ij binom(X,i)binom(Y,j).

The full rows h=0,...,d−1 of S have lengths t=d for h<c, t=d−c for c≤h<b, t=a for b≤h<d. Each starts at l=0. In row h use the equation

    binom(Y,t)^r H/R! = (F/d!) A_h  modulo (X−h)^r,

where A_h has degree <r in X−h and <rt in Y, with integer unknowns in the basis (X−h)^i binom(Y,j). Work over Q. Modulo ((X−h)^r,F) the left multiplier kills at least rt dimensions, using the r-jet algebras at the t distinct cells as in Staircase (each has dimension ≥r). Thus the codimension on H is ≤r(d−t), since the row algebra has dimension rd. Multipliers exist with the stated Y-degree by monicity of F and are unique. Summing yields cost ≤r(d²−M). The number of H unknowns is f(R+1)−f(f−1)/2, giving surplus Ω_r(d²) with total O_r(d²) variables and equations.

Match coefficients in (X−h)^i binom(Y,j). The product of two binomial basis elements with indices m,n has integral coefficients at k≤m+n counting ordered pairs of subsets of [k] with sizes m,n and union [k], at most 3^k. For fixed r this costs exp(O_r(d)). Translation of X binomials to order <r and normalization of F/d! cost exp(O_r(d)) in size and common denominator by Factorial auxiliary. Hence pigeonholing gives nonzero H with all unknowns bounded by exp(O_r(d)).

At integral Y, clear d! R! (t!)^r so both sides have integer coefficients in X. Since F(X,Y)=0 at our point, for p>d, e=v_p(X−h)>0,

    v_p H(X,Y) ≥ r max(0,e−v_p((Y)_t)).

Only one l<t can contribute and only one h. The small-prime bound on (X)_d implies the total forced divisor has log ≥r(d−M/d+δd−o(d)) log n. Thus H(X,Y)=0 by the archimedean bound, contradicting Fixed divisor argument as H has Y-degree <f and X>n/3. This proves the total lower bound, hence both signs. The logarithmic improvement is a necessary restriction, not an exclusion. The next question is whether fixed divisors exploiting higher p-adic levels improve the error term further.
