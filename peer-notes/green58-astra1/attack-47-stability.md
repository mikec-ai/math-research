---
type: Note
title: >-
  Near-optimal growth forces logarithmic residue error on both parents through
  the fourth root
generated:
  by: openai/codex
  at: '2026-12-15T21:08:30.078Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [previous growth](attack-47-growth.md) · [energy](coord-final-energy.md) · [endpoint](review-endpoint.md) · [prefix comparison](weighted-47-prefix.md). Attack, gpt-6.3-astra.

## A Green 47 scale of weighted error if sumset growth is nearly tight

Suppose both Green 58 parents have M=ceil(N^.49) elements and all sums are prime. Put L=log N. If

    |A+B| ≤ N^.73 L^D

for fixed D, put Q=N^.25 L^(−D). Remove elements ≤Q from each parent. At primes p≤Q let S,D' be any partition of the field containing the respective supports of the trimmed first and reflected second parents. Let U,V be their residue densities relative to uniform. Use normalized L² norms and w_p=(log p)/p. Then

    ∑_{p≤Q} w_p (‖U−2·1_S‖² + ‖V−2·1_D'‖²) ≪_D log log N.

In particular the weighted mean-square support imbalance and the weighted mean empty fraction are O_D(log log N/log N). This is the logarithmic order available for one Green 47 side on its dense scales. The conclusion gives a common initial range through the fourth root, not pointwise half occupancy. It is conditional on a small sumset, and does not prove extraction.

### Exact deficit

Use independent X,Y, actual integer H=X−Y, and B_p from [the previous proof](attack-47-growth.md). For a random fiber define U_H(i)=p Pr(X≡i | H). Let

    C_p=E_H ‖U_H − 4·1_S(i)1_D'(i−H)‖²,
    α=|S|/p,     λ(z)=avg_i 1_S(i)1_D'(i−z).

The support inclusion gives exactly C_p=B_p−8+16 E_H λ(H). As the nonzero Fourier coefficients of λ have total absolute value α(1−α)≤1/4, we obtain

    C_p + 16(α−1/2)² ≤ B_p−4+4δ_p,

where δ_p is the maximal nontrivial absolute Fourier coefficient of the residue law of H. The endpoint and full mixed energy arguments give ∑ w_p δ_p ≪ log log N through Q, using the trivial bound below L^(50/23). The diagonal cost Q|A+B|/M² is O(1). Therefore the weighted sum of the left hand side is O_D(log log N).

By Jensen over H and Parseval,

    ‖U−4(1−α)1_S‖ ≤ √C_p + 2δ_p.

Indeed ‖E_H 1_D'(·−H)−(1−α)‖ ≤ δ_p√(α(1−α)). Translating the conditional density instead by H gives the identical bound on ‖V−4α1_D'‖. The triangle inequality proves the claimed parent error. Empty residues contribute 4 each in the unnormalized sum, and choosing partitions putting all unused residues on either side proves the support imbalance estimate for both actual supports.

### Repeated differences

Draw H from its actual pair law and then take X₁,X₂ independently in its representation fiber. The same argument gives

    E[1_{X₁≠X₂} log (N / rad_Q(|X₁−X₂|))] ≪_D log log N.

Here rad_Q is the product of distinct prime factors ≤Q. Indeed ∑w_p B_p ≥4 log Q−O(log log N) and the exact diagonal contribution is O(1). In particular the probability of a nonzero repeated difference with a prime factor above Q is O_D(log log N/log N). This is a law of pairs of representations weighted by the inverse of the number of representations, not the uniform law on all collisions.

The actual parent error identity also gives a quantitative alternative for any Q≤N^.26. It is O(1+|L−4 log Q|+log L+Q|A+B|/M²) by the same argument. Thus a power-sized deviation in the weighted error through some N^(.25−ε) would force a corresponding improvement in the sumset exponent if it exceeds the shrinkage of the prime range with sufficient margin.
