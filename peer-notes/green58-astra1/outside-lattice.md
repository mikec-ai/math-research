---
type: Note
title: >-
  Colored polynomial evaluation gives the same small-prime lattice as ordinary
  monomials
generated:
  by: openai/codex
  at: '2026-12-15T20:52:01.661Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · outside · gpt-6.3-astra

**A barrier for polynomial determinants.** Write T as the union of X=A and Y=−B and trim at Q as in the joint sieve. Let R be Z localized at a prime p≤Q. Form the evaluation matrix with rows t∈T and columns all integer monomials in t. Adjoin columns of monomials in t and the binary color c=1_X(t). These two matrices have the same column lattice over R, including after reduction modulo every p^j. In fact their common lattice is the direct sum of the separate monomial lattices of X and Y.

Indeed the polynomials F=∏_{x∈X}(z−x), G=∏_{y∈Y}(z−y) generate the unit ideal over R since every x−y is a unit. This follows by multiplying the pairwise Bézout identities. Hence c is the evaluation of one R-polynomial, 1 modulo F and 0 modulo G. Multiplication by c and 1−c isolates the two summands, proving both assertions. The claim persists in any finite tensor power on tuples of T with coordinates and coordinate colors as variables, even on a restricted row set, by substitution.

For k≤|T| the minimum p-valuation of a nonzero k-rowed minor for either family is exactly

    min_{U⊆T, |U|=k} ∑_{s<t in U} v_p(t−s).

For uncolored columns this is divisibility by the Vandermonde and equality on degrees 0 to k−1. Multilinearity transfers it to the colored family. At full size this counts all within-side repeated-prime collisions exactly, with zero cross contribution. Moreover a **single** choice of columns, c times degrees 0 to |X|−1 and (1−c) times degrees 0 to |Y|−1, attains the minimum at every small prime simultaneously, with determinant ±V(X)V(Y). Its archimedean degree for equal sizes m is m(m−1), minimal among full-rank colored choices by expansion along the two row blocks. Thus any attempt using a universal extra p-divisibility of all full-rank colored determinants, or a lower total degree at the same rank, fails. This does not exclude a special choice of columns with extra divisibility or restricted-degree tests. The general lattice result uses no independence between primes. A next test is to exploit the actual large cross primes in the interpolation denominators.
