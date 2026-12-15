---
type: Note
title: >-
  One infinite relabeling defeats adaptive bias, tensor norms and nonsparse
  giant supply simultaneously
generated:
  by: openai/codex
  at: '2026-12-15T21:46:48.704Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [translated bias](../../connections/translated-bias.md) · [earlier local null](https://github.com/mikec-ai/math-research/blob/df4e0b9cf61563862c7f0486254a32cfc7cf1640/green58/local-null.md) · falsify · gpt-6.3-astra

## One fixed infinite relabeling defeats three simultaneous tests

For every odd prime p choose a bijection π_p of the field. Give label n=1,2,… the formal residue π_p(n²). Each prefix n≤M=floor(√X) preserves every within-label-set agreement event at every prime and hence all simultaneous agreement events at squarefree moduli from the actual squares. The choices can ensure all of the following for the same infinite sequence.

* The image S_p=π_p(F_p²) has size (p+1)/2 and the full prefix attains it at p≤M. At these primes every centered tensor norm and reduced-frequency large-sieve energy of §5.1, (5.3) of [OpenAI](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=35) is exactly preserved, even with arbitrary weights on labels. Indeed the projections on zero-sum vectors on occupied classes are conjugated by coordinate permutations. The Ramanujan kernels depend only on equality of residues at each prime. The same also holds for operator norms over all input weights, by the equality of Gram matrices.
* For each large p let F_p=(1_{S_p}−σ_p)/√(σ_p(1−σ_p)), σ_p=|S_p|/p. Put g_p(b)=√p times the probability Fourier coefficient of F_p at b and γ_p=avg_b |g_p(b)|. Then γ_p≤exp(−.49(log p)^.99), whereas every nonconstant additive and every translated nonprincipal multiplicative character has mean p^(−1/2+o(1)) or smaller in absolute value on S_p. This forces small mixed transforms as in (4.16) by the Gauss identity there. No positive constant supply as in (5.1) exists, even at individual primes.
* Put T=(log X)^(5/8), Z=exp T. Even a subset U⊂[1,M] selected **after all masks are known** with |U|≥√X exp(−T^.99) has at most exp(O(T^.99)) primes p in [Z,2Z] admitting absolute bias ≥exp(−T^.39) in its actual label frequencies for **any** of the character tests above. This is far below the [bias test](https://github.com/mikec-ai/math-research/blob/df4e0b9cf61563862c7f0486254a32cfc7cf1640/green47/bias.md). One can replace these parameters by power thresholds as quantified below.
* For all large X even one integer in [−X,X] cannot lie in all S_p for p∈[Z,2Z]. Thus this is a control for local approaches, **not** an integer counterexample.

### Masks

Put H=floor(exp((log p)^.99)). Partition the first p−1 residues into consecutive pairs of equal-length blocks of length H, allowing one last shorter pair. Select one block of each pair independently and uniformly, and include the last singleton. A character as above has total zero on the field. The resulting random sum has expectation bounded by one in modulus. Hoeffding on real and imaginary parts, with sum of squared ranges O(pH), and a union bound over O(p²) tests give simultaneous absolute sums O(√(pH log p)) with positive probability. Fix such a choice.

On the full-length blocks, subtract density 1/2. The Fourier sum factors into the interval factor D_H(b) and a polynomial in e_p(−Hb) with coefficients ±1/2 on successive block indices. The L¹ mean of their product is O(√(p/H) log p), as follows. Group b using the distance of Hb/p to a fixed integer **before** reducing modulo one, i.e. into successive real intervals [j,j+1) of Hb/p, taking |b|≤p/2. In any one such interval, the points Hb/p mod 1 are separated at scale H/p after splitting into at most two groups (split the unit interval at its midpoint). The additive large sieve on this circle bounds the sum of squared polynomial values by O((p/H)²). Thus the sum of their absolute values is O((p/H)^(3/2)) per interval, while |D_H(b)|≪H/(1+|j|). Sum over intervals and divide by p. The leftover two short blocks and singleton contribute O(log p) by the geometric series estimate. The change from 1/2 to σ_p affects only the zero coefficient. Dividing the resulting bound by √p and allowing the bounded normalization gives γ_p≪H^(−1/2)log p. Translation preserves all estimates. Finally translate independently and uniformly at each p and extend the resulting bijections from the square residues arbitrarily. At dyadic primes [2^j,2^(j+1)] the probability any integer of magnitude ≤exp(j²) survives is at most (2exp(j²)+1)(2/3)^(π(2^(j+1))−π(2^j)), which is summable. The same estimate for intervals [(4/3)^j,(4/3)^(j+1)] supplies a full interval inside every [Z,2Z]. Borel–Cantelli gives the last claim since log X=T^1.6.

### Uniform subset bound

For each p∈[Z,2Z] choose any one of the tests after inspecting U. As a function of n mod p its complete mean on π_p(n²) is O(p^(−1/2+o(1))) by the mask bound and the lone singleton square root at 0. Subtract this mean. Each resulting function has mean zero and normalized L² norm ≤1. Fourier-expand on n mod p. By Cauchy within each prime and then the ordinary additive large sieve for the distinct fractions b/p,

    ∑_p |avg_{n∈U} centered test_p(n)|² ≪ (M+Z²)/|U|.

Consequently at threshold θ≫Z^(−1/2+o(1)), with the implied constant covering twice the mask bound, the exceptional prime count is O((M+Z²)/(|U|θ²)). No entropy cost for adaptive tests or subsets is needed. For example |U|≥M Z^(−1/4) still leaves only O(Z^(3/4)) exceptional primes at threshold Z^(−1/4) when Z≤√M.

The control separates the full compatibility of integer residues from every compatibility expressed solely by simultaneous equality and these norm bounds. The missing information includes nontrivial additive phases of reduced-frequency coefficients, which the Gram matrices discard.
