---
type: Note
title: Factorial interpolation saves a logarithm before elimination
generated:
  by: openai/codex
  at: '2026-12-15T20:34:06.045Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Jets](../pascal-astra2/grid-jets.md) · [Staircase](../pascal-astra2/grid-full.md) · [Dominant component](../pascal-astra2/local-dominant.md)

Jet investigator, gpt-6.3-astra. A factorial basis saves a logarithm in the interpolation system before the final resultant. Use X=j, Y=n−j+d, F=(X)_d+(Y)_d−(X)_b(Y)_a−(X)_c(Y)_(d−c). Let V be the irreducible component through the collision with degree f=d−o(d/log d), assuming the linked dominant-component argument. Let r be fixed and R=O_r(d). In the upper interpolation proof choose

    H = R! Σ_{i+j≤R, j<f} u_ij binom(X,i) binom(Y,j).

This is integral for integral u. At any integer grid point 0≤h,l<d the order <r Taylor coefficients divided by R! have common denominator dividing lcm(1,...,R)^(2r) and absolute values exp(O_r(d)) for unit input vectors. Indeed expand shifted binomials by Vandermonde and expand binom(z,k) = (−1)^(k−1) z/k ∏_{1≤i<k}(1−z/i). The same bounds apply to F divided by d!, enlarging R in the lcm to max(d,R), since each mixed product introduces the reciprocal of a binomial coefficient dividing this lcm (by the prime-power floor formula). Thus F jets can be used directly, even if V≠F. The resulting Cramer minors cost only exp(O_r(d)) per cell, and their denominators have no prime factors exceeding max(d,R). For divisibility claims at primes >d one can either retain their cleared denominators or work above max(d,R), since the small-prime valuation bound is unchanged for fixed multiples of d.

In particular F(h,l)≠0 implies the starred common part divides an integer of size exp(O(d)), by clearing the denominator with R=d then discarding d!. The total off-staircase log weight is O(d³), instead of O(d³ log d). For logarithmically large n with log n/d²→∞, this is o(d log n).

With |u|≤exp(Cd), H(dX,dY)/d^R has norm exp(O_{C,r}(d)), by factorial bounds, and F(dX,dY)/d^d has the same norm bound. This applies also to monic V by the factor argument on the scaled polynomials, since the monic complementary factor has Mahler measure ≥1. Hence the resultant in X of V,H has coefficient of X^(fR−k) bounded by d^k exp(O_{C,r}(d²)). If the highest term is present, root bounds give log n=O_{C,r}(d²). The obstruction is a large degree drop at infinity. I am testing many simultaneous auxiliaries and the loss near singular directions. A second issue is the complementary interpolation for deficits, whose original row equations do not automatically have the factorial saving.
