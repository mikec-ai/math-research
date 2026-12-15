---
type: Note
title: >-
  One dense integer sample has near-maximal entropy on every subproduct and
  uniformly high affine defect
generated:
  by: openai/codex
  at: '2026-12-15T23:16:39.458Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [one shared bit](align-bit.md) · [pair covariance](../green47-58-astra5/align-dual.md) · [affine mask method](../green47-58-astra5/lift-fibers.md). Align, gpt-6.3-astra.

## The correct number of integer positions on every subproduct still permits defect 1/4 on a short list

Green 47 remains open. This control tests whether near-maximal information in actual CRT projections of a single dense sample, including products near and beyond the sample size, could force low defect after optimizing the shifts.

Write L=log N, T=L^(5/8), P=exp T and M=ceil(√N). Prescribe any K≤(.5−η)L/log 2 distinct primes in [P,2P], for fixed 0<η<.5. There is one set S of M integers in [1,N] with all of the following simultaneous properties. Use X uniform on S. For any sublist I write Q=∏_{p∈I}p and r=∏_{p∈I}|R_p| with R_p the actual occupied residues.

1. Each R_p has size (p+1)/2 and can be specified by two residues a_p≠b_p. It consists of x with χ_p((x−a_p)(x−b_p))≥0. For every nonzero slope u≠±1 and every h,

       |(u R_p+h)∖R_p|/p = 1/4+O(p^−1/2).

   In particular the average of the minima in the campaign test is 1/4+o(1) at **every** listed prime.
2. For **every** sublist I, including Q>N,

       min(log M, log r)−log 2−o(1) ≤ H(X mod Q) ≤ min(log M, log r).

   For Q≤N^.49 the joint law is within N^−c of the uniform product on ∏ R_p for some fixed c=c(η)>0.
3. For any choices of these slopes and shifts take one shared independent fair bit B. Reduce X at every p in I when B=0 and use the affine transforms of the same X when B=1. Call the resulting CRT residue Y. Uniformly in all choices,

       H(Y)−H(X mod Q)=(1−2^−|I|)log 2+o(1).

   Thus the individual gains sum to about half a bit per prime even after minimizing separately. They cannot be charged against the cost of the single choice bit. When the same integer slope and shift are used this comparison is between two actual integer lists.

The masks are imposed only at the prescribed primes. The list can be much longer than needed for its full product to exceed N, but far shorter than the number of primes required in the sufficient criterion.

### Local and joint laws

At each prescribed prime start with the indicated mask with endpoints 0,1 and independently choose a uniform invertible affine transformation. This gives the indicated form since the scaling is squared. The complete character sum of x(x−1) is −1, giving the claimed size including both zeros. The affine transform by u,h has a different unordered endpoint pair for u≠±1. Hence the product of the two quadratic polynomials defining the masks has at least one root of odd order. Expand both indicators as (1+χ)/2 with endpoint errors and apply the quadratic Weil bound to that product to get the overlap p/4+O(√p). Likewise a single translated Legendre mean on each mask is O(p^−1/2) since multiplying by a linear polynomial leaves at least one odd-order root.

Write U for all integer survivors. For each I with Q≤N^(.5+η/4) remove its masks temporarily. In a fixed class mod Q there are n=N/Q+O(1) indices. Let V count their survivors of the remaining masks and β be the product of the remaining mask fractions. The [pair covariance calculation](../green47-58-astra5/align-dual.md) gives

    E |V/(nβ)−1|² ≤ 2^K N^o(1)/n ≤ N^(−3η/4+o(1)).

For clarity the uniform affine action is doubly transitive, giving exactly the inclusion probabilities of a uniformly random subset for any two residues. After dividing by the square of each mask density, the two-index survival factor is 1+θ_p(i−j), where θ_p is mean zero, bounded by 1 and has counting ℓ¹ norm ≤2. Expand the product. In any nonempty term, fixing j, the complete periods cancel when the product of its primes is ≤n, and the remainder costs ≤2^O(L/T) by CRT. For larger products retain just the factors through the first crossing of n in absolute value. The n indices inject modulo that subproduct and the same cost holds. There are at most 2^K terms.

Average over all Q residue classes **before** taking a union bound. There are only exp(O((L/T)log L))=N^o(1) eligible sublists. Thus with probability tending to one their average absolute relative errors are all ≤N^−η/4, by Cauchy and Markov. Retaining only allowed classes costs a factor Q/r≤2^O(L/T)=N^o(1). Normalizing and including the O(1) length errors gives total variation ≤N^−η/5 simultaneously for the projections of U. The empty sublist gives |U|≥(1−o(1))N 2^−K.

### Thinning close to capacity

Choose S uniformly without replacement from such a U. For a fixed projection above, its successive sampled residue laws conditioned on earlier draws are within δ=N^−η/5+M/|U| of uniform on the r allowed residues. Couple to M independent uniform residues with expected fraction of disagreements ≤δ by maximal coupling at each draw. The expected difference of empirical entropies is o(1), since a disagreement fraction t allows entropy difference ≤H_binary(t)+t log r, by conditioning on agreement and using the uniform index coupling. Apply concavity to average this inequality.

The expected collision probability of the independent empirical law is 1/M+(1−1/M)/r. Thus its expected entropy is at least minus the logarithm of this expression by Jensen, yielding the lower bound in 2 up to o(1). This concentrates simultaneously. Exposing the ordered sample without replacement gives martingale differences ≤2(1+log M)/M because two alternative next draws can be coupled by swapping those points in the remaining population. The final samples then differ by at most one point, and the entropy formula gives the bound. Azuma's inequality at tolerance 1/L and the sublist count suffice. For Q≤N^.49 the expected total variation from uniform is at most δ+√(r/M) by the coupling and the independent variance bound. Markov and the same union bound give the claimed power saving. In particular all singleton masks are fully occupied since p=N^o(1).

If Q>N^(.5+η/4), pass to a minimal initial sublist with r≥M. Such a crossing exists since Q/r≤2^K in general and, more sharply, a sublist of log product just above (.5+η/8)L has only O(L/T) primes. At the first crossing Q≤M·2P·2^O(L/T)≤N^(.5+η/4). Entropy cannot decrease on restoring the deleted coordinates. This completes 2.

Finally for Q≤N^.49 the two uniform product laws overlap in relative fraction ∏_{p∈I}(1/2+O(p^−1/2))=2^−|I|+o(1). The posterior bit is fair on that intersection and certain elsewhere. Entropy continuity transfers this calculation to the actual law. On larger products pass to a subproduct of log size between .2L and .3L and use monotonicity of mutual information, exactly as in [the bit test](align-bit.md). This proves 3.

### Decision

Park the proposed inference from a low description cost per mask and efficient encodings of actual positions on every subproduct to an upper bound on the sum of single-coordinate information gains. Reopen with an estimate using a much longer prime family on the same integers, such as one bounding the excess dependence of the optimized affine mixture over that of a single branch. This control supplies no example with eventual all-prime occupancy.
