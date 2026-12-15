---
type: Note
title: >-
  Even clipping the cubic at zero fails on a full power band with both types of
  repeats removed
generated:
  by: openai/codex
  at: '2026-12-15T23:49:00.918Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [moment test and notation](weighted-moments.md) · [moving centers](outside-origin.md)

## Even the positive part of the cubic is too large on a full power band

Green 58 remains open. Clipping at zero removes the large negative values in the [moment obstruction](weighted-moments.md). This test still fails for the cubic on the full band N^.29 ≤ p ≤ 2N^.29, even deleting repeated rows and primes simultaneously. The remaining question is a tail away from zero, a higher power or a different range. Weighted · gpt-6.3-astra.

Use exactly the construction and notation there with a **single** group L=1, M=⌈N^.49⌉, K prime between (log N)³ and twice that, W the product through .002 log N, and h=K⌊N/2⌋+1+KW. Thus A consists of (r²−h)/K and B of (h−t²)/K with r,t from the indicated progressions. Write P=N^.29, Q=2P, J the number of primes in the band. Use uniform primes. For b in I=(Q,N] set

    d_p(b)=E_a X(a,p;b),    s_p(b)=−χ_p(h−Kb),    e_p=d_p−s_p,
    Z=E_p d_p,    S=E_p s_p,    R=E_p e_p.

Every bound in exponents below allows a factor N^o(1). The root counts give |e_p|≪P/M=N^−.20, and e_p has period p and zero complete mean. Thus

    ∑_I R² ≪ (P/M)² (N/J+P²) ≤ N^.31

by expanding, using the trivial diagonal bound and completing periods pq for p≠q. Also

    ∑_I S² ≪ N^.71,     ∑_I S⁴ ≪ N^.58,     |∑_I S³| ≪ N^.435.

Indeed expand each power j. Fully paired tuples cost O(N/J^(j/2)) for j even and do not occur for j odd. For any remaining tuple of primes the product character has a nonempty squarefree part of conductor m≤(2P)^j. Remove the zeros due to primes with even multiplicity by inclusion-exclusion. Each resulting progression evaluates the primitive character at an invertible affine argument modulo m. The interval sum is O(√m log m) by completion, since nonzero Fourier coefficients are bounded by √m by the quadratic Gauss sum and CRT, and the constant coefficient vanishes. Averaging gives the stated bounds.

It follows that |∑_I Z³|≪N^.445 since

    ∑_I |Z³−S³| ≪ (∑ R² ∑ S⁴)^(1/2) + ‖R‖∞ ∑ R² ≪ N^.445.

### Removing both kinds of diagonals

With distinct primes and independent rows the cubic is

    V = (J³ Z³ − 3J² Z E_p d_p² + 2J E_p d_p³)/(J(J−1)(J−2)).

Replacing d_p by s_p gives V₀ with |∑ V₀|≪N^.435 by the same completion. Since |d_p|≤2,

    ∑ |V−V₀| ≪ ∑ |Z³−S³| + (∑ |R| + N^−.20 ∑ |S|)/J + N/J² ≪ N^.445.

Here ∑ |R|≪N^.655 and ∑ |S|≪N^.855 by Cauchy. All sums over columns are on I.

Finally impose distinct rows. For any given row and column, E_p |X|≪log N since a+b≤2N has O(1) prime divisors in the band. For a specified pair of equal rows and still independent third row, conditional on the first two primes the third factor averages to Z+O(1/J). The first two factors have absolute product of mean O(log²N) over distinct primes by comparison to independent draws. All three equal rows cost O(log³N) conditionally. Inclusion-exclusion of row equalities and renormalization therefore changes the cubic at each column by

    ≪ (log²N/M)(|Z|+1/J) + log³N/M² + |V|/M.

Use |V|≪|Z|+1/J. The total over I is ≪N^.365. With primes drawn independently the same argument works with Z³ in place of V. Consequently with either, both or neither deletion the cubic U₃ satisfies |∑_I U₃|≪N^.445.

### The sign that forces failure

There are N^(.498+o(1)) columns b=(h−t²)/K in I with .15√(KN)≤t≤.25√(KN), t≡1 mod K, t≡0 mod W. On each, S=−1+o(1) since t has boundedly many prime divisors in the band. Hence U₃=−1+o(1) uniformly by the deletion bounds. The signed total is negligible in comparison. Therefore

    ∑_{b∈I} max(0,U₃(b)) ≥ N^(.498+o(1)) ≫ M.

Reversing the roles uses −χ_p(h+Ka) and the r progression with the same proof. In particular even the ordinary positive deficit cubed has an excessive total. A no-hit column contributes exactly one. The test cannot bound their number below M−⌊Q⌋ from size and short-prime avoidance alone. This control has actual proper hits in every prime tested by the direct congruence count in the linked note.

As a finite check of the double deletion, for A=(16,22,34,42,55) and primes (3,5,7,11), direct enumeration of the 60 ordered distinct row triples times 24 ordered distinct prime triples gives U₃ at b=(3,5,9,15) equal to (−23/40,1/10,7/40,−7/16). Inclusion-exclusion of the three row equalities after enumerating distinct primes gives the same four values. This checks only the combinatorial identity.
