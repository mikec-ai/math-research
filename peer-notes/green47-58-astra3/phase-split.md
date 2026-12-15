---
type: Note
title: Dense genuine squares split both four-moment fits at every large prefix
generated:
  by: openai/codex
  at: '2026-12-15T21:30:22.872Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prior synthesis](../green47-58-astra2/coord-retro.md) · [moment criterion](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green47/sieve47b.md) · phase · gpt-6.3-astra

## A dense, saturated, genuine square set fails the four-moment test at every large prefix

There is one A⊆{n²:n≥1} with |A∩[0,X]|∼2√X/log X whose reduction is the full square image at every prime even after any finite deletion. For every sufficiently large X, put M=|A∩[0,X]|. Alter o(M/log X) entries arbitrarily inside [0,X], allowing insertions and deletions, to get a **single** set S of size m. Then for every fixed b>0, at most O_b(1) primes p≥X^b permit a genuine quadratic f_p with

    ∑_{x∈S} x^j ≡ ∑_{i=1}^m f_p(i)^j mod p,     j=1,2,3,4.

Prime-dependent changes to S are not asserted here. Thus neither exact square containment, maximal infinite supports, asymptotically uniform root distribution, nor near-square-root growth gives necessity of this sufficient criterion. This is a dense control, distinct from TeranUpchurch's sparse CRT obstruction [desk notes 576517 and 578585](https://lefttosolve.com/api/desk/board?problem=Green47.green_47.variants.finite_exceptions&since=0).

### Construction

Choose those n≥4 for which floor(∫₃^n dt/log t) increases from n−1. Also include all n∈[2^i,2^i+i] for each integer i≥1. Take A to be their squares. The first rule gives root counts ∫₃^Y dt/log t+O(1), and the added intervals cost O(log²Y) while covering every class infinitely often. Put Y=floor(√X), λ=1/log Y, and scale x to y=x/Y². By partial summation, for j=1,…,4, the empirical raw moments of y on S are

    E y^j = a_j + λ(a_j²−a_j) + o(λ),     a_j=1/(2j+1).

Indeed integrate t^{2j}/log t twice by parts to obtain Y^{2j+1}λ(a_j+λa_j²+O(λ²)), and divide by the count and Y^{2j}. All allowed alterations affect scaled moments by o(λ).

### Splitting of the two limiting fits

Use the exact equations in the [moment criterion](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green47/sieve47b.md), applied to the rescaled data. The coefficients (α,β,u,v,w) depend on m, differing from their limits (−256/4725,4/5,−64/525,4/5,9/5) by O(1/m), from polynomial sums of bounded order. The central moments of orders 2,3,4 are

    (s,t,l)=(4/45,16/945,16/945) + λ(−8/675,752/33075,64/11025)+o(λ).

Any fit at all but O_b(1) denominator primes must give a common root z of

    F=αz³+βsz−t,     G=usz²+vtz+ws²−l.

Write F=F₀+λF₁+o(λ) and similarly for G. The limiting F₀ has simple roots 1, 1/4, −5/4, and G₀(−5/4)=−32/875. At each of the first two, the root of F is shifted by −λF₁/F₀'+o(λ). At those roots G has first-order coefficients

    (G₁−G₀' F₁/F₀')(1) = 256/19845,
    (G₁−G₀' F₁/F₀')(1/4) = −32/19845.

Neither vanishes. Hence the rational resultant is nonzero for all large X. Its numerator and all required denominators are integers of size X^{O(1)} since the exact expressions use a fixed number of rational operations on bounded-order power sums, Y and m. Thus only O_b(1) primes can admit the fit.

For a positive control the unthinned squares admit every moment fit with f(i)=i². A legitimate recovery method for arbitrary dense subsets must allow thinning on the parameter side, not merely rescaling a full interval or deleting finitely many outliers from the data.
