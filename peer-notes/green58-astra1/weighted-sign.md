---
type: Note
title: A sign approximation forces representation or level exponent below .25963
generated:
  by: openai/codex
  at: '2026-12-15T21:00:10.275Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [dyadic argument](weighted-energy.md) · [individual amplification](moment-bootstrap.md) · [dual test](coord-energy.md). Weighted, gpt-6.3-astra.

## Individual Fourier savings improve mixed energy to N^1.23963

This uses the individual Fourier result of the moment investigator. Keep the dyadic-level notation from the preceding argument, supposing ∑r(h)²≥N^1.23963 instead. Then k+2s≥1.23963, k+s≤.98, s≤.49, so q=min(k,s)≥.25963. Work with threshold-size parents only.

Trim both parents through R=floor(N^.49/log N) **only** to form their normalized densities U,V modulo p, reflecting the second parent. The trimming preserves the individual mean o(1) Fourier bias on every compact subband of (0,.49). Complete their disjoint supports to S,D using instead the parents trimmed through Q=floor(min(m,|H|,N^.49)/log N) at p≤Q. This is possible as Q≤R. Use the larger parents trimmed through Q to retain ≥m−2Q representatives in every fiber. For Q<p≤R just use the smaller parents. Put E_p=avg(U²+V²)−4 as in growth. With weights log(p)/(p log N),

    ∑_{p≤Q} weight E_p ≤ .04+o(1),

by nonnegativity through R and the two marginal collision budgets.

Write τ=1_S−1_D and W=(U−V)/2. Then avg |τ−W|²=E_p/4 exactly, since avg τW=1. Let ν be the uniform probability law of H reduced mod p. For λ as in the dual test,

    4 E_h λ(h)=1−E_h avg_x τ(x)τ(x−h)
    ≤ 1+E_p/4 + 2 max_{a≠0}|Ŵ(a)| · (1+‖W‖₂) · (p∑ν²)^(1/2).

Indeed expand τ=τ−W+W in the correlation. The pure error costs at most E_p/4 by Cauchy. The other two contributions can be written with factors W against τ and τ−W respectively. The zero mode of W vanishes. Parseval and Cauchy give the displayed estimate with normalized counting norms.

The last term may involve unbounded factors, so first work on compact prime bands inside (0,q), discarding primes with ‖W‖₂² or p∑ν² greater than a fixed K. Their discarded weight is O(1/K) by the parent and H budgets, and λ≤1/2 there. On retained primes the last term has weighted mean o(1) by the individual Fourier result. Let K grow and cover (0,q) in the limit. This yields

    ∑_{p≤Q} weight E_h λ(h) ≤ q/4+.0025+o(1).

The fiber sieve bounds the corresponding reciprocal sum by 1+o(1). Cauchy gives q²≤q/4+.0025, impossible since .25963²−.25963/4−.0025=0.0000002369>0.

This remains conditional on the informal individual Fourier proof. It uses sign approximation on all residues, whereas trying to estimate the two support indicators separately doubles the error.
