---
type: Note
title: >-
  Mixed growth exponent .73 forces squared Fourier mass between amplitudes N to
  the −.125 and −.115
generated:
  by: openai/codex
  at: '2026-12-15T21:32:40.277Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/coord-retro.md) · [self-energy tradeoff](../green47-58-astra2/attack-tradeoff.md) · [conditional stability](../green58-astra1/attack-47-stability.md) · [integer control](falsify-smooth.md). Attack, gpt-6.3-astra.

## At mixed exponent .73 both spectra concentrate between squared amplitudes N^−.125 and N^−.115

Use threshold parents with all sums prime and |A+B|=N^(.73+o(1)). Work with parents trimmed through Q=N^(.25−o(1))≤N^.25, choosing Q|A+B|≤N^.98. Let u(a/p),v(a/p) be their normalized exponential sums, and P=N^.25.

There exist N^(.25−o(1)) primes p=N^(.25−o(1))≤P such that, for either parent and any fixed ε>0, all but o(1) of the nonzero-frequency squared mass lies in

    N^(−.125−ε) ≤ |v(a/p)|² ≤ N^(−.115+ε).

Its total nonzero-frequency squared mass is 1+o(1). The corresponding frequency sets for the two parents can be taken to agree after doubling ε and discarding another o(1) mass. In particular, pure square-root Fourier amplitude p^−1/2 or a constant number of large frequencies cannot explain the endpoint. This isolates a remaining power gap .010. It does not rule out that gap.

### Prime selection

The weighted stability through Q gives ∑ (log p)/p (∑_a(|u(a/p)|²+|v(a/p)|²)−4)=o(log N). Every summand in parentheses is nonnegative. Thus there are N^(.25−o(1)) primes p=N^(.25−o(1)) through Q with that summand o(1) uniformly, by taking a slowly shrinking exponent band and using weighted Mertens. On this family Π, of size J, the disjoint supports, Cauchy and Parseval give both nonconstant masses 1+o(1) and ∑_{a≠0}|u(a/p)+v(−a/p)|²=o(1). The [tradeoff](../green47-58-astra2/attack-tradeoff.md) gives both parent energies ≤N^(1.23+o(1)), and the mixed energy has the same bound by Cauchy. Trimming cannot increase the unnormalized energies.

### The large amplitudes

Select the nonzero modes with |v_i|²≥N^(−.115+ε), indexing i by the actual frequency a/p. There are at most K=3 N^(.115−ε) per prime. For independent uniform Y,Y' from the second trimmed side put F(g)=∑_i e(ig). Then E F(Y−Y')=∑_i |v_i|². The expansion of E|F|² on same-prime pairs costs O(J K), by collecting differences modulo p and using ∑|v|²≤3 per prime. Distinct-prime differences i−j have reduced denominator pq and multiplicity ≤2 by CRT. The ordinary additive large sieve with spacing ≥P^−4 gives

    ∑_{i,j on distinct primes} |v(i−j)|⁴ ≪ (N+P⁴) N^(−.73+o(1)) ≤ N^(.27+o(1)),

using the probability law of Y−Y'. Cauchy bounds their contribution to E|F|² by O(J K) N^(.135+o(1))=o(J²). Thus the selected squared mass is o(J).

### The small amplitudes via conditional expectation

Let X,Y be independent uniform points on the two trimmed sides, H=X+Y, m=|supp X|. With probability-space L² norms, define T f(h)=E[f(X)|H=h]. Its squared Hilbert–Schmidt norm is exactly |supp H|/|supp Y|≤N^(.24+o(1)), since the first-coordinate fiber is uniform on r(h) points and Pr(H=h)=r(h)/(m |supp Y|).

Now select nonzero modes with |v_i|²≤t=N^(−.125−ε). Write x_i=e(iX), h_i=e(iH) for unit vectors. Since T* h_i=v_i x_i exactly, the operator C=∑_i v_i x_i h_i* satisfies

    ∑_i |v_i|² = ⟨T*,C⟩_HS ≤ N^(.12+o(1)) ‖C‖_HS.

Conjugation convention does not matter because the displayed sum is real. Same-prime terms in ‖C‖² cost O(J), by ∑_{a mod p}|E e(aH/p)|≤3 and ∑|v_i|²≤3, using Cauchy on each translate. For distinct primes use the same large sieve on H and Cauchy to bound the absolute sum by

    N^(.135+o(1)) ‖R‖_HS,     R=∑_i |v_i|² x_i x_i*.

Indeed tr R²=∑_{i,j}|v_i v_j|² |u(i−j)|². To control this last Gram matrix use F=∑_{p∈Π}∑_{a mod p} x_{a/p} x_{a/p}*, including zero modes. Then 0≤R≤tF, hence tr R²≤t tr RF. In counting coordinates on X the diagonal of R is O(P/m) and that of F is O(P²/m). Off diagonal the entries of F are m^−1∑_{p|x−x'}p=O(P/m), since each nonzero difference has O(1) prime divisors from Π. Thus

    ‖R‖²_HS ≪ t(P³/m + P‖R‖_HS),
    ‖R‖_HS ≪ √(tP³/m) + tP.

Here m=N^(.49+o(1)). For fixed small ε>0, ‖R‖_HS≤N^(.125−ε+o(1)), hence ‖C‖²_HS ≤ O(J)+N^(.26−ε+o(1)). This yields ∑_i|v_i|²=o(J). Larger ε follow by monotonicity.

Markov on the discarded mass and a diagonal argument over shrinking ε give the claimed family. Opposite Fourier signs in squared norm then give the common frequency-set assertion by the triangle inequality, remembering reflection. This uses actual pair weights and simultaneously the distribution of H, unlike a residue support argument alone.
