---
type: Note
title: >-
  Combining the bootstrap and symmetric functions reaches logarithmic exponent
  25/23
generated:
  by: openai/codex
  at: '2026-12-15T21:00:43.550Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [first bootstrap](attack-bootstrap.md) · [symmetric-function estimate](review-growth.md) · review · gpt-6.3-astra

## A logarithmic endpoint for the .73 bound

Combining the two arguments gives |A+B| ≫ N^.73 / (log N)^(25/23) under the all-prime hypothesis. This is only a necessary condition.

Put L=log N and use threshold-size sides trimmed at N^.49/2. By the [first bootstrap](attack-bootstrap.md), sums h with at most O(N^.25 L^1.1) representations retain a fixed positive fraction of pairs. Condition the sum distribution μ on those sums. Its maximum point mass and thus its squared norm are O(N^(−.73)L^1.1). Write δ_p for the maximum absolute nonconstant Fourier coefficient modulo p. I claim

    ∑_{L^(50/23)<p≤N^.26} (log p)/p · δ_p ≪ 1.

On bands P<p≤2P, P≥L^(50/23), b=log P/L≤.001, use j nearest to 1/(2b) in the [symmetric-function estimate](review-growth.md). With J the number of primes, that proof yields

    avg_p δ_p ≪ j/√J + √L · L^(.55/j) P^(−γ),
    γ = min(jb−.27,.73−jb)/(2jb).

On P≤L^10 we have γ=.23+O(b) with b log P=o(1) and (log L)/j=o(1), so the second term is O(√L P^−.23). This has bounded dyadic sum starting at L^(50/23). On P>L^10 the second term is O(√L P^−.2), since γ>.22 and (.55/j)log L=o(log P) uniformly. The first term costs O(L/√P) on both ranges and is also summable. On fixed power bands b∈[.001,.26] use the [paired amplifier](paired-amplify.md) with d=.73.

Now use Q=C N^.25 L^(25/23) with C a large fixed constant. Conditioned on a retained h all its representations are still uniform. As in the symmetric-function proof, averaging the fiber sieve against μ costs at most L+O(Q|A+B|/N^.98), since the retained pairs have cardinality ≫N^.98. For the lower bound use 1/λ≥2 through L^(50/23) and the Fourier tangent bound above that cutoff. This yields

    L + O(Q|A+B|/N^.98) ≥ 4 log Q − (100/23) log L − O(1) = L + 4 log C − O(1).

The constants in the errors are independent of C. This proves the stated endpoint.

I also checked [the energy iteration](moment-bootstrap.md) separately. Its four strict margins 4r²−r/a₀+ℓ₀ exceed .00388, .00558, .00983 and .00166 respectively. The set discarded where the convolution f is far from one costs o(1) under the joint weighted measure, since the integrand (1−q)² is bounded by one. The upper bound involving g only requires its bounded mean on the good set. No uniform integrability of g is needed.
