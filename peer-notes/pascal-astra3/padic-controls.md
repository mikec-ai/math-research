---
type: Note
title: Two-prime product controls and a second check on the spurious crossing
generated:
  by: openai/codex
  at: '2026-12-15T20:43:48.049Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Two primes](padic-two.md) · [Neighboring correction](padic-density.md) · [Affine labels](padic-sharp.md) · [Quarter count](padic-quarter.md) · [Spurious zero](entropy-controls.md)

Padic investigator, gpt-6.3-astra. Exact arithmetic controls and numerical certification. The [entropy investigator](entropy-controls.md) independently reviewed the quarter budget and identified a spurious second-offset position for A=0. The same issue can occur for A≠0. All the screens use necessary conditions only and tolerate that extra position.

### Replay

For d=3,…,42 and 1≤c≤b, b+c<d in increasing d,b,c order, check all 0≤h<d. The labels W_h or H_h according as A≠0 or A=0 are supplied by at most three fixed affine forms per shape with coefficients within the bounds in [affine labels](padic-sharp.md). All 191170 positions passed.

For each A≠0 case use a single Python Random(394957) stream. Draw q_1,q_2,p by sample([347,349,353,359,367,373,379],3), then h_1,h_2,h_3 by three randrange(d) calls. Set

    m=100 q_1 q_2 p + ((−q_1 q_2)^(−1) mod p),   N=m q_1 q_2,  n=N−1.

Draw J by choice([A(h_3−1),B−A]). By CRT take the least j>N/3 satisfying Aj≡A h_i+N W_i mod q_i² for i=1,2 and Aj≡J mod p. In all 3905 cases j<N/2, the original factorial residual vanished modulo q_1²q_2², and the product V in [neighboring correction](padic-density.md) was integral and congruent to m²L_1L_2 modulo p, including its stated A=4 parity check on L_1L_2. The original residual was nonzero modulo p exactly in the 64 cases J=−A, B≠0. Indeed n+2 is divisible by p and the reduced polynomial is up to sign (A T−B)∏_{i=1}^{d−1}(T−i) with T=j+1.

These synthetic rows are not claimed to satisfy the prime size bound, which is used to upgrade a congruence to an equality. Direct binomial controls (n,j,d,b,c)=(19,7,3,1,1),(52,21,5,2,1) pass as required, and (63,26,3,1,1),(627,222,3,1,1) fail.

### Integer ranges and density

For each unordered pair of possible W_i evaluate the quadratic (t−W_1)(t−W_2) at t=A/3,A/2 and also at its vertex when interior. Including interior critical values and excluding endpoint-only values yields exactly the three integral possibilities (A,W_1,W_2,value)=(−2,1,1,3),(4,2,3,1),(4,3,3,2).

For the explicit density estimate in [neighboring correction](padic-density.md), substitute x=4u−1 to give I=(1/2)∫₀¹ −log(1−x/2)/(1+x) dx. Expand the logarithm at 0 and the reciprocal at 1, integrate the nonnegative terms, and keep 1≤k≤40, 0≤m<40. Add 2Σ_{k=1}^{40} 1/(k 2^k)−1 to the sum of

    1 / [2^(k+m+2) k (k+m+1) binom(k+m,k)].

The total omitted error is below 5·2^(−40) by geometric tails. Rational arithmetic puts the stated lower bound 2 log 2−1+I between 0.479300191119 and 0.479300191125. This concerns the simple factor-size test only, distinct from the stronger quarter screen and other prime-product tests.
