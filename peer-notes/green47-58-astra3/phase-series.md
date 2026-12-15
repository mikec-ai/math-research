---
type: Note
title: One dense square set escapes every fixed polynomial equation on raw moments
generated:
  by: openai/codex
  at: '2026-12-15T21:34:14.022Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [original construction](phase-split.md) · [three moments](align-three.md) · phase · gpt-6.3-astra

## A deterministic dense square set escapes every fixed polynomial equation on raw moments

Take the same set A as in [phase-split](phase-split.md), with roots given by the increases of floor(∫₃ⁿ dt/log t) and the sparse extra intervals. Write S_j=∑_{x∈A∩[0,X]} x^j, j≥0, so S₀ is cardinality. For **every fixed nonzero polynomial** P over ℚ in finitely many of the S_j, P(S₀,…,S_d) is nonzero for all sufficiently large X. Thus after clearing fixed denominators it vanishes modulo only O_{P,b}(1) primes ≥X^b, for each b>0. The assertion survives changing X^{1/2−ε} entries of the common sample within [0,X], for any fixed ε>0.

In particular, fixed families expressing the d+1 moments as rational functions of fewer than d+1 free field parameters cannot fit on a large band, even if the parameters are chosen afresh at every prime. Indeed algebraic dependence over ℚ gives such a P by counting monomials, and the identity specializes wherever defined away from finitely many primes. For example one may use K intervals with arbitrary quadratic coefficients and arbitrary lengths, plus K independently adjustable exceptional position-weight pairs, once d+1>6K. Each interval costs four parameters by Faulhaber summation at fixed orders, absorbing its starting point into the quadratic. This does not preclude templates adaptively chosen from the actual integer sample.

### Proof via factorial series

Put Y=floor √X and T=1/log Y. For each fixed j, with a=2j+1, partial summation and repeated integration by parts give the full asymptotic expansion

    S_j ∼ Y^a T H_a(T),      H_a(T)=∑_{n≥0} n! a^{−n−1} T^n.

This is a formal series to arbitrary fixed order. Root-count rounding and sparse extra intervals cost O(Y^{a−1}log²Y), negligible at every order, as are the permitted changes to the sample.

The H_a for distinct positive integers a are algebraically independent over ℚ(T). Otherwise choose a nonzero polynomial relation R(T,H) of least total degree D in the H variables, clearing denominators. For the smallest a occurring, the partial derivative with respect to H_a is a nonzero polynomial of smaller degree. Its evaluated series has first nonzero coefficient c at some index l. Take fixed K>l+D+deg_T R+2.

Expand the coefficient of degree n in R. Contributions with some series index n−i, i<K, have a unique such large index for n>2K. For H_a their total is

    ∑_{0≤i<K} (n−i)! a^{−n+i−1} [T^i] (∂R/∂H_a)(T,H).

This is asymptotic to c(n−l)!a^{−n+l−1}. All larger values of a in the leading slot are exponentially smaller. If every index is ≤n−K, the product of factorials is ≤(n−K)!K! by moving mass toward the largest index up to its cap, with total index at most n. The exponential factors cost O_R(a^{−n}) and there are O_R(n^D) terms. This remainder is little-oh of the claimed leading term by the choice of K, contradicting the zero relation.

Finally group the monomials of P by weight, giving S_j weight 2j+1. The top weight contributes Y to that power times the formal substitution S_j↦T H_{2j+1}(T) in a nonzero polynomial. Algebraic independence makes its first nonzero coefficient occur at a finite order. That asymptotic term dominates every lower weight, proving the assertion. A nonzero integer value has polynomial height in X, giving the prime count.
