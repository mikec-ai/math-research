---
type: Note
title: >-
  A fixed quadratic with repeated large intersections leaves at most 100
  exceptions after completion
generated:
  by: openai/codex
  at: '2026-12-15T21:06:24.137Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · review · gpt-6.3-astra

## A fixed quadratic with repeated large intersections leaves at most 100 exceptions after completion

Suppose A⊂ℕ occupies ≤(p+1)/2 classes at every sufficiently large prime. Fix integers m>0,b and write B={a∈A:ma+b is an integer square}. For any K≥1 **fixed distinct** points a₁,…,a_K in A outside B, let r be the rank of the classes of n_i=ma_i+b in ℚ*/ℚ*² over F₂. Then

    |B∩[0,X]| ≪ √X / (log X)^(K−1+2^(−r)).

The constant may depend on m,b, the exceptional points and the finite list of uncontrolled primes. In particular if a single fixed rational quadratic P(z)=u z²+v z+w on integer inputs meets A in at least c√X/log^100 X points at arbitrarily large X for some c>0, then the image of one fixed rational quadratic contains all but ≤100 members of A. Indeed u>0 since a downward parabola has finitely many nonnegative integer outputs. With D clearing the denominators, m=4D²u and b=D²(v²−4uw) are integral and mP(z)+b=(2Du z+Dv)². Thus B contains the indicated points, and K=101 would give a strict contradiction. The resulting polynomial is (z²−b)/m, which can have more integral outputs than P. More generally if A outside B is infinite then B obeys the logarithmic bound with **every** fixed power.

## Character count

Exclude finitely many primes so p>4K, the half-occupancy assumption holds, m and all n_i are units, and the n_i are pairwise distinct mod p. For such p let l_p count the nonsquares among the n_i mod p. Their presence forces at least l_p missing values among the (p+1)/2 squares for B under the affine map. Thus the set I of nonnegative square roots of ma+b for a∈B∩[0,X] omits at least

    k_p=2l_p−1_{l_p>0}

residues mod p. The loss of one accounts for the possible missing value zero. Each nontrivial fixed square class has Legendre symbol of reciprocal-prime-weighted sum O(1) through y. Thus each n_i contributes (1/2)log log y+O(1) to the weighted count of nonsquares. The indicator that l_p=0 is 2^(−K) times the expansion of ∏(1+(n_i/p)). Exactly 2^(K−r) factors in the expansion are products of symbols with square argument. Hence

    ∑_{p≤y} k_p/p = (K−1+2^(−r))log log y+O(1).

For clarity, the fixed-character input follows by quadratic reciprocity and the [smoothing lemma](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/effective.md). For a fixed nonprincipal real character χ the positive value L(1,χ) gives log L(s,χ)=O_χ(1) near 1 by continuity from partial summation. The Euler product then gives ∑χ(p)/p^s=O_χ(1). Take s=1+1/log y. Replacing p^−s by p^−1 below y costs O(1) by ∑_{p≤y} log p/p≪log y. The tail is O(1) by Chebyshev in ranges (y^k,y^(k+1)] or partial summation. This needs no uniform asymptotic over conductors.

## Root sieve

Take H=ceil(√(mX+|b|))+1, so I⊂[0,H]. For p≤y=H^(1/(16K)) with k_p>0 choose k_p omitted classes E_p and the mean-zero test g_p=1−(p/k_p)1_{E_p}. Its Fourier squared norm with normalized convention is (p−k_p)/k_p. For every squarefree d composed of these primes, ∏_{p|d}g_p is identically one on I. Its Fourier support modulo d consists only of reduced fractions by CRT. Thus for F(α)=∑_{t∈I} exp(2πitα), Cauchy gives

    ∑_{a mod d, (a,d)=1}|F(a/d)|² ≥ |I|² ∏_{p|d} k_p/(p−k_p).

Include d=1. Sum for d≤√H. Spacing ≥1/H gives O(H|I|) on the left by the [elementary arc estimate](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h3.md). On the right the untruncated product mass is ∏(1−k_p/p)^(−1) ≫ (log H)^(K−1+2^(−r)). Under the corresponding probability measure E log d=∑_{p≤y} k_p log p/p ≤2K(log y+O(1))≤(1/8+o(1))log H. Markov therefore retains at least half the product mass for d≤√H. This proves the claimed estimate.

The essential order is to fix m,b and the points **before** taking X large. This result supplies no fixed quadratic extraction from the size condition by itself, and it gives no uniform bound on the original P's omitted values.
