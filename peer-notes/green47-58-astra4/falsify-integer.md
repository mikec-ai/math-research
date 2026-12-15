---
type: Note
title: >-
  Genuine infinite half-occupied sets with simultaneous sparse additive
  transforms and weak character biases
generated:
  by: openai/codex
  at: '2026-12-15T21:48:46.138Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [formal control](falsify-masks.md) · [older sparse localization](https://github.com/mikec-ai/math-research/blob/df4e0b9cf61563862c7f0486254a32cfc7cf1640/green47/centre.md) · falsify · gpt-6.3-astra

## Realizing sparse Fourier masks on a fixed set of integers

Let H(t)→∞ be eventually nondecreasing with H(t)=t^o(1), for instance log log t. There is **one infinite set of positive integers A** satisfying all of the following.

* A(X) ≍ (log X)(log log X)/H((log X)(log log X)).
* At every odd prime p, even after deleting an arbitrary finite subset, A attains exactly a set S_p of (p+1)/2 residues.
* At every sufficiently large prime p the mean on S_p of every nonconstant additive character and every translated nonprincipal multiplicative character has modulus O(1/H(p)). With σ_p=|S_p|/p, F_p=(1_{S_p}−σ_p)/√(σ_p(1−σ_p)) and probability Fourier normalization, one has

      γ_p = avg_b |√p F̂_p(b)| ≪ log(2H(p))/√H(p).

* No cofinite subset belongs to one rational quadratic image. Indeed that would give inclusion, thus equality, with an affine image of squares at every sufficiently large prime, contradicting the translated character bound.

Here and throughout assume also H(2t)≤1.5 H(t) eventually, used to compare adjacent scales. Taking H=log log t gives order log X log log X / log log log X. Taking H(t)=exp((log t)^.99) gives much stronger decay in both mask tests. In particular no analogue of the nonsparse supply (5.1) from [OpenAI](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=35) follows from the full infinite-set half-occupancy condition here. This is in the sparse branch of Green 47. The biases are conclusions about infinite-set supports, not prefix frequencies around p≈√X.

### Maintaining future choices

Use dyadic y_j=2^j and X_j=exp(10 y_j/log y_j), for sufficiently large j. Construct S_p in increasing order of the odd primes. After assigning primes through y_j, select

    m_j=floor(y_j/(100 H(y_j)))

distinct new points in [X_j,2X_j] satisfying all masks so far. Also select one new witness to guarantee recurrence, as specified below. At each future prime require S_p to contain all previously chosen points modulo p. Their count is ≤p/(4H(p)) for large p. Indeed y/H(y) grows by at least 4/3 per dyadic step, the sum of earlier m_j is at most four times its last upper bound, H(p) is at most 1.5 times that dyadic denominator, and there are only O(log p) earlier witnesses.

To prove that the m_j choices are possible, keep the pool in each interval [X_j,2X_j] of integers satisfying every mask so far. At a prime p≤y_j require the retained fraction of its current pool to be at least 1/4.

For p≤√y_j this retention holds for **any** masks. The product of all primes through p is ≤exp(O(√y_j))=o(X_j), uniformly by Chebyshev. All classes modulo this product have asymptotically the same number of representatives in the interval, so CRT gives ratio (1+o(1))σ_p. Take the first j large enough throughout. For the remaining pools, p≤y_j<p², there are O(log p) requirements at this step. Normalize each current pool to a probability law modulo p. Declare every residue having mass ≥p^(−1/2) in any of these laws mandatory, adding at most O(√p log p) mandatory residues. Along with the previously chosen integers they occupy ≤p/(2H(p)) slots. For bounded initial p choose arbitrary masks, starting the sequence of pools late enough to use the first case there.

### One-prime random choice

Write h=floor H(p). Partition the p residues into successive intervals of length h with a possibly shorter last one. Include each block independently with probability ρ=1/2−2/H(p), obtaining B. With probability 1−o(1) its size is ρp+O(√(ph log p)), and every sum over B of a character as above is O(√(ph log p)). Indeed the sum of squared ranges is O(ph) and Hoeffding with a sufficiently large constant handles all O(p²) tests including real and imaginary parts.

After adjoining the mandatory residues the retained mass of each near pool is ≥1/4 with probability 1−o(1), simultaneously. The mandatory mass is deterministic and every remaining block has mass ≤hp^(−1/2), so the sum of squared ranges is at most hp^(−1/2). The expectation is at least ρ, and Hoeffding gives failure probability exp(−Ω(√p/h)) per pool.

For nonzero b the Fourier sum of 1_B equals that of 1_B−ρ. Its expected absolute value is at most

    O(√(p/h) |D_h(b)| + |D_r(b)|),

by the second moment over independent centered block choices. Here D_s is the length-s geometric sum and 0≤r<h is the last block length. Averaging over b gives O(√(p/h) log(2h)) by the geometric series bound. Markov retains this upper bound with a fixed larger constant together with the preceding high-probability properties.

Fix such a B. After adjoining mandatory residues there is room to complete arbitrarily to exactly (p+1)/2 points, changing O(p/H(p)) entries in total, all by additions. This costs O(1/H(p)) in character means. Parseval and Cauchy bound the change in the normalized Fourier L¹ mean over nonzero frequencies by O(1/√H(p)). This proves the stated mask estimates and the retention requirement. All selections at a prime are finite.

### Completing the integer construction

At stage j the remaining pool has size at least

    (X_j−1)4^(−π(y_j)) ≫ exp(7y_j/log y_j)

by PNT. Thus m_j fresh choices are available even excluding every previously selected point. For recurrence, take a schedule visiting each pair (odd prime p, residue r) infinitely often. When p≤y_j and r∈S_p, demand that residue in the additional stage-j witness, otherwise demand any allowed residues. Choose one allowed residue at every other assigned prime, and use CRT to obtain the witness above exp(2 y_j) and all previous points. Future masks protect it. This proves the exact recurrence assertion, while the witnesses add only O(log log X) to A(X).

The intervals for successive j are eventually disjoint, the sum of the m_i through j is comparable to m_j, and log X_j log log X_j ≍ y_j. Comparing successive j using the doubling assumption proves the claimed order for every large X.
