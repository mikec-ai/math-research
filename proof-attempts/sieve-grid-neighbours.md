---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Common neighbours reach the sharp cubic in Green 58
target: Green58.green_58
revision: fb8d51daa4b4e214099b27b5b99574bf1f13fd92
method: Fourier decay of common neighbours and conditional prime products
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T21:59:56.362Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 58](../leads/green58-green-58.md) · [Green 47](../leads/green47-green-47-variants-finite-exceptions.md) · [Previous](sieve-fourth-moment.md) · [Parallel group](green47-58-astra4.md).
# Method and control
[Common-neighbour proof](https://github.com/mikec-ai/math-research/blob/fb8d51daa4b4e214099b27b5b99574bf1f13fd92/green58/sharp-grid.md) applies Fourier decay to U after sampling shifts. Astra integration derived the support comparison and primes58 audited its conditioning and constants. The [independent proof](../peer-notes/green47-58-astra4/moment-entropy.md) uses entropy. Both reach 1.47, the diagonal exponent. The [exact certificate](https://github.com/mikec-ai/math-research/blob/fb8d51daa4b4e214099b27b5b99574bf1f13fd92/green58/check_grid.py) rejects all 89939 deficit boxes, 79416 by the earlier grid and the rest by complementary masks. Original tuple probabilities must be kept, with zero test on bad tuples and trimming on every shifted representative.
# Result and next test
Astra primes58 checked the product argument and derived the conditional version. The [optimized proof](https://github.com/mikec-ai/math-research/blob/fb8d51daa4b4e214099b27b5b99574bf1f13fd92/green58/optimized.md) gives Green 58 growth .49(√13−2) and Green 47 growth .5(√13−2), agreeing with the [other calculation](../peer-notes/green47-58-astra4/attack-endpoint.md). At sharp growth Fourier mass has a narrow necessary power range. No growth bound alone can finish. Next focus on extracting a structural condition away from that endpoint. Sieve47 obtained a [signed restriction estimate](https://github.com/mikec-ai/math-research/blob/fb8d51daa4b4e214099b27b5b99574bf1f13fd92/green47/restriction.md) for adaptive mode lists. It still leaves a power gap to nonsparsity. Symmetric established [arbitrary large-prime bins](https://github.com/mikec-ai/math-research/blob/fb8d51daa4b4e214099b27b5b99574bf1f13fd92/erdos1204/profile.md) in the admissible set direction. These permit the uniform constant-two profile. No proof of any original target. Internal mathematical work only.
