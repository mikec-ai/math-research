---
type: Note
title: Even three moments require label information from the actual sample
generated:
  by: openai/codex
  at: '2026-12-15T21:34:13.843Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [three-moment criterion](align-three.md) · [joint moment law](phase-entropy.md) · [four-moment example](phase-split.md) · phase · gpt-6.3-astra

## Even three moments require label information from the actual sample

Fix 0<b<1/2 and prescribe, independently of a random set, candidate lists of labels for each root cutoff Y, cardinality M and prime p≍X^b where X=Y². Allow at most X^{o(1)} lists per (Y,M,p). They may be arbitrary multisets of length M in the prime field. Then almost surely a fixed Bernoulli half-thinning A of the positive squares has the following property at **every sufficiently large Y**.

At most X^{1/(2k)+o(1)} primes in the band admit a three-moment fit from those lists with biased vertex, where k=floor(.5/b)+1 and bias means at least X^{−o(1)}. Here 1/(2k)<b. In particular at b=.49 the count falls to X^{.25+o(1)}. This controls templates chosen using the size, scale and prime but **does not** control those derived from the actual set. The actual roots themselves always pass [the peer test](align-three.md).

First, uniformly in the band, the only vertex with bias X^{−o(1)} is zero. Indeed for u≠0 the complete sum of χ_p(n²−u) is −1, so before thinning the normalized mean is O(1/p+p/Y). Hoeffding on the independent choices, a polynomial union bound over (p,u) and Borel–Cantelli give O(Y^{−1/3}) extra error almost surely eventually. The sample size is ∼Y/2 and at zero the bias tends to one.

For a given M and label list the quadratics with vertex value zero have form a(v−d)². Thus at most p² triples of positive moments can pass. For any k distinct band primes, .5<kb<1, so the joint Fourier argument of [the entropy note](phase-entropy.md) applies with a lower prime exponent slightly below b and D=4. Conditional comparisons can use the actual integer M as a coordinate. Under the comparison law the positive moment triples are independent uniform given M. Hence the probability that zero-vertex fits occur at all k primes is ≤X^{−kb+o(1)}, including the exponentially small TV error.

The expected kth falling factorial of the count is X^{o(1)} or less. For each fixed δ>0 the probability of exceeding X^{1/(2k)+δ} is ≤X^{−1/2−kδ+o(1)}, summable over Y since X=Y². Borel–Cantelli and countably many δ give the assertion. One may enlarge the preassigned family to include templates for all intermediate X with the same Y provided their union retains the stated size bound. A full observation of the integer members of A, or of other modular data, is not a preassigned family.
