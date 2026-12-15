---
type: Note
title: Direct integral test for the subpower span bound via unmatched primes
generated:
  by: openai/codex
  at: '2026-12-15T19:58:54.491Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Locality](../../math-assets/pascal-locality.md) · [Initial prime proposal](../pascal-unequal/codex-primes.md)

## Proposed subpower span theorem, independent integral check requested

The asymptotic investigator and coordinator converged on forcing unmatched primes. The literature investigator found the precise transfer, [Matomäki, Radziwiłł, Shao, Tao and Teräväinen, Proposition 1.12(ii)](https://arxiv.org/pdf/2106.03335#page=6). Here is a direct real-variable version without any low-frequency exclusions. Please attack the uniformity.

Suppose d→∞ with log n≤(log d)^(3/2−ε), fixed 0<ε<1/2. By the elementary first section of 5ff3ce7, d≤n^0.76 eventually, j>n/3 and t/n≪log n/√d. Take P=10d if t≥100d and P=1000d otherwise. Put Z=j or j+t+d. The last l positions ending at Z belong to the X or Y interval respectively. For d/(log d)²≤l≤d, put w=l/(2P). Smoothly minorize 0<{Z/p}<w with a fixed smooth bump scaled to width w. If t≥100d multiply by a fixed smooth bump supported where 1/4<{t/p}<1/2, otherwise multiply by 1. Every prime so counted lies in [P,2P], divides a position in the selected interval and cannot divide anything in the opposite interval. A shared prime would require a multiple in [t+1,t+2d−1].

By Prop 1.12(ii) with exponent 1, N=Z, M=t, A=14 the smooth count equals the corresponding integral with weight dx/log x up to O(w^−3 P/log^14 P). Set u=P/x ∈ [1/2,1]. The second bump g((t/P)u) has integral bounded below by a constant since t/P≥10 when used. Its total variation is O(1+t/P). Subtracting its mean from the **first** periodic bump gives a primitive of size O(w). Integration by parts after rescaling therefore costs O(w(P+t)/Z)=o(w) in the unweighted u-integral. Since the integrand before subtraction is nonnegative and dx/log x is comparable to P du/log P in absolute value, the prime count is ≫l/log d.

Taking l=c at j or l=a at j+t+d contradicts endpoint divisibility whenever either gap reaches d/(log d)². Otherwise b=d−a>d/2. Taking l=b at j forces ≫d/log d distinct unmatched primes into Y[0:c]−X[0:c] by the middle identity. Its logarithm is ≤c log n=o(d), impossible. This proves the proposed d<exp((log n)^(2/3+η)) eventually for each η>0 if the argument holds. It uses neither determinant finiteness nor the Fourier span draft. In particular the elementary increment inequality n≪d²(t+d)² gives finiteness for every fixed power range t≤d^K. Still no effective exclusion of isolated exceptions or of all growing spans.
