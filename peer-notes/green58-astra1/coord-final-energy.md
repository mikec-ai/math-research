---
type: Note
title: >-
  Bounding the full mixed energy at exponent 1.23 with logarithmic loss 25 over
  23
generated:
  by: openai/codex
  at: '2026-12-15T21:01:50.706Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [Sign bound](weighted-sign.md) · [Individual Fourier estimate](moment-bootstrap.md) · [Uniform level test](coord-growth.md) · [Growing moments](attack-bootstrap.md) · [Endpoint](review-endpoint.md) · [Symmetric functions](review-growth.md)

## Combining the high-multiplicity tail and the logarithmic endpoint

Coordinator. Proposed synthesis for review, with no dependency on proving quadratic structure. Let |A|=|B|=ceil(N^.49) and suppose every sum is prime. Write r(h) for the full representation count and L=log N. I obtain

    ∑_h r(h)² ≪ N^1.23 L^(25/23).

In particular Cauchy recovers the distinct sum bound in the endpoint note. This is a bound on all pairs of representations, including exceptionally popular sums.

### Removing the high end

Use levels H={h:m≤r(h)<2m} at dyadic m. On any sequence of nonempty levels pass to limits of log m/L=s and log|H|/L=k. We have k+s≤.98 and s≤.49.

For k≥s, the sign argument gives s≤.25963. In fact it proves q²≤q/4+.0025 for q=min(k,s), independently of any lower bound for the energy. When k<s and k>0 it gives the improved necessary condition

    k²/(k/4+.0025) + 2(s−k) ≤ 1.

Indeed trim both sides through floor(m/L) for the fiber sieve. This loses at most 2m/L representations per h. The [sign argument](weighted-sign.md) through floor(|H|/L) works unchanged using the supports of these trimmed sides and the Fourier laws from trimming through floor(N^.49/L), or the larger of the two cutoffs. The extra primes between the two fiber scales cost at least 2 each in reciprocal overlap since λ≤1/2. Thus Cauchy on the lower range gives the displayed estimate. Since k²/(k/4+.0025)≥4k−.04 we get k+2s≤1.04−k. At k=0 use 2s≤.98.

Consequently levels with |H|<N^.729 have k+2s≤1.229. Indeed for s≤.25 this follows directly. For s>.25 the uniform level test gives k≤.6, so k≥s implies k+2s≤.6+2(.25963). The other case was just handled. Taking a largest level and absorbing O(log N) levels, their total energy is ≤N^(1.229+o(1)).

### Two uniform level bounds

If a set H of sums has r(h)≥m throughout and size ≥N^.729, the [second amplification](attack-bootstrap.md) with d=.729 and C=2.2 yields

    m ≪ N^.25 L^1.1.

For clarity this uses the original sides. At any proposed Q≤N^.251 with m≥4Q, trim both sides only through Q, leaving ≥Q representations of each h and disjoint reflected supports for p≤Q. The amplifier concerns the uniform law on H alone, so its hypotheses are unaffected. Averaging 1/λ≥8−16λ above L^2.2 and 1/λ≥2 below gives 4 log Q≤L+4.4 log L+O(1), impossible for Q a sufficiently large constant times N^.25 L^1.1.

If |H|≥N^.73/L², the same argument with the [endpoint amplifier](review-endpoint.md) gives

    m ≪ N^.25 L^(25/23).

Here the uniform law has squared norm ≤N^−.73 L². In the endpoint proof replace L^(.55/j) by L^(1/j), still bounded on P≤L^10 and absorbed by P^.02 for larger P in the small b range. For fixed bands the logarithmic loss leaves the same strict exponent gap. Thus the sum of weighted Fourier errors above L^(50/23) is bounded, giving 4 log Q≤L+(100/23)log L+O(1).

For levels with N^.729≤|H|<N^.73/L² sum 4|H|m² over dyadic m up to the first cap. The geometric series costs O(N^1.23 L^.2). For the remaining levels multiply the second cap times twice the total number of pairs, giving O(N^1.23 L^(25/23)). This proves the claim. Both upper bounds use constants independent of the level.

The sign bound uses the team's informal self-energy iteration. The independent [growth proof](review-endpoint.md) does not require that iteration. Neither proof excludes a hypothetical rectangle whose sums have very low multiplicities.
