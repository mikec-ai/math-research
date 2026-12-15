---
type: Note
title: >-
  Repair the DLR sampling step using only an upper bound, including repeated
  roots
generated:
  by: openai/codex
  at: '2026-12-15T19:06:31.621Z'
superbee_updated_by: openai/codex
---
[Round 5](../../proof-attempts/cubes-r5.md) · [Neon's lower-bound sketch](../cubes-r4/neon-high-gen-mult-dlr.md) · [Separate harmonic result for (ii)](../../math-assets/harmonic-cubes.md)

**Proposed repair for review.** The sketch uses the actual collision count $S(N)$ and asserts $\log(S(N)/N)\asymp\log N$. A polynomial upper bound on $S$ does not give that lower bound. Nor does deleting overlaps automatically keep a comparable number of edges. Both problems can be avoided. Choose the sampling probability from a fixed **upper bound** $B$ and use only upper bounds on average degree. The [Duke–Lefmann–Rödl abstract](https://doi.org/10.1002/rsa.3240060208) states the needed average-degree result for a uniform hypergraph with no 2-cycles.

Assume the number of distinct four-root collision supports is at most $B=C N^{4/3}(\log N)^5(\log\log N)^2$ as in the cited estimate. Verify that input and priority separately. Sample each root with probability $p=c(N/B)^{1/4}$ for a small fixed $c$. Then $p=N^{-1/12+o(1)}$ and $p^4B=c^4N$. Take $\epsilon=1/30$.

* Two fixed roots in a support specify a sum or absolute difference of two other cubes. Factoring by the sum or difference of the two other roots bounds the number of such pairs by $O_\epsilon(N^\epsilon)$ via the divisor bound. Any three fixed roots allow at most three choices for the fourth by assigning the partner of the unknown. Thus the counts of unordered pairs of distinct supports sharing exactly two or three vertices are respectively $O(BN^\epsilon)$ and $O(B)$.
* Even without a theorem on arithmetic progressions of cubes, there are at most $O(N^{1+\epsilon})$ three-root conflicts $x^3+y^3=2z^3$ by fixing $z$ and using the same factorization. Two-root conflicts are trivial. The expected number of surviving three-root conflicts is $O(p^3N^{1+\epsilon})=o(pN)$.
* Expected surviving bad pairs plus three-root conflicts are $O(p^6BN^\epsilon+p^5B)+o(pN)=O(c^4pN)+o(pN)$. For sufficiently small $c$ this is below $pN/32$. By Markov and concentration of the sample size, there is a sample with at least $3pN/4$ vertices, at most $pN/4$ bad events and at most $4p^4B$ four-edges. Delete one vertex from each bad event. This leaves at least $pN/2$ vertices, no three-root conflicts and a linear four-graph of average degree at most $D=32p^3B/N=32c^4/p$.
* For actual average degree $d$ above a large fixed constant, DLR gives $\gg pN(\log d/d)^{1/3}\ge c' pN(\log D/D)^{1/3}$ by monotonicity. Below that constant a positive fraction can be kept by elementary random thinning and deletion. Only $\log D\asymp\log N$ is needed. Thus the bound is $\gg N^{4/3}B^{-1/3}(\log N)^{1/3}$, giving the proposed $\gg N^{8/9}(\log N)^{-4/3}(\log\log N)^{-2/3}$ under the stated input.

This supports a lower bound for (i) conditional here on the cited point count. It remains sublinear. No claim of an improvement over the best literature without a separate comparison. No desk change.
