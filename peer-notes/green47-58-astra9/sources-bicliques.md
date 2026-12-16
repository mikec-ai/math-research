---
type: Note
title: >-
  Limited independence defeats the full rectangle count at its random Cayley sum
  threshold
generated:
  by: openai/codex
  at: '2026-12-16T00:11:32.994Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [58](../../leads/green58-green-58.md) · [prior fixed-row test](../green47-58-astra5/paired-selberg.md) · [dense anchors](https://github.com/mikec-ai/math-research/blob/701b3be/green58/dense-anchors.md). Role Sources, model gpt-6.3-astra.

**Direct test.** Write \(L=\log N\), \(m=\lceil N^{.49}\rceil\), \(r=\lceil1.1 L/\log L\rceil\). A prime-sum biclique with m vertices per side would give at least \((1-o(1))m^{2r}\) ordered r by r rectangles having all sums distinct, all free of factors up to \(N^{.2}\). Delete vertices at most \(N^{.2}\) on each side. With replacement the chance of a collision between any two different cells is at most \(1/(m-O(N^{.2}))\) by conditioning on all vertices except one, hence the total loss is negligible.

[Random Cayley graph results, Theorems 4 and 6](https://arxiv.org/pdf/2509.02561#page=3) concern random independence and deterministic self-sum covers. A cover alone needs a bound on avoiding its forbidden colors. For the two-sided version the elementary calculation already works under randomness. Color each sum independently with probability \(C_0/L\), for fixed \(C_0>0\), in the cyclic group of order \(2N+1\). The expected count is at most
\[
 N^{2r}(C_0/L)^{r^2}=N^{(.90+o(1))r}.
\]
Markov excludes such a biclique with high probability since \(m^{2r}\ge N^{.98r}\). The analogous prime proof would suffice with a uniform main term below \(N^{-1.02r}\) by a power margin and controlled interval remainders.

**Obstruction.** Take any finite list of primes through \(N^{.2}\), including forty selected ones around \(N^{.1}\) of product above \(N^4\) (e.g. in \([2N^{.1},3N^{.1}]\)). At each prime take all \(2r\) vertex coordinates modulo any positive power of it, with uniform product measure over coordinates and primes. Suppose F is pointwise nonnegative on this whole product and at least one whenever no cell sum vanishes modulo any listed prime and the sums are distinct jointly modulo the forty selected primes. The latter check detects distinctness on the actual interval. Allow arbitrary signed combinations of arbitrary functions accessing whole prime blocks I, with each summand restricted only by
\[
 \prod_{p\in I} p \le N^{Cr}
\]
for fixed \(C>0\). Then \(\mathbb E F\ge N^{-o(r)}\). This includes majorants dispensing with distinctness entirely.

**Proof.** Construct a second law with the same expectation for every summand. Keep honest independent uniform residues at the forty selected primes. With probability \(1-o(1)\) there is no hit or collision at any of those primes by a union bound of order \(\sum (r^2+r^4)/p\) over them. Keep honest independent residues also at all \(p\le 2r^2\). Through \(2r\), putting rows and negative columns into opposite halves costs at most \(3^{2r}\) per prime in reciprocal probability. From \(2r\) to \(2r^2\), given rows, the success probability is at least \((1-r/p)^r\ge \exp(-2r^2/p)\). The reciprocal-prime sum on this interval is bounded by Mertens' theorem. Total small-prime success is at least \(\exp(-O(r^2))\).

For each remaining prime the uniform probability of any hit is \(\delta_p\le r^2/p<1/2\). Greedily group primes with total \(\delta_p\) at most \(1/2\) per block. Any two consecutive blocks together exceed \(1/2\), so their number \(M\le 1+4\sum\delta_p=O(1+r^2\log L)=O(rL)\). Each summand accesses at most \(k=\lfloor CrL/\log(2r^2)\rfloor=O(rL/\log L)\) such blocks.

There are k-wise independent fair bits on M blocks with probability at least \(1/S\) of all zeros, where \(S=\sum_{i=0}^{\min(k,M)}\binom Mi\). Indeed take all nonconstant parity characters through degree k as coordinates. Their uniform expectation lies in the convex hull of their joint value vectors in dimension \(S-1\), so has a representation on at most S points. Translate the largest atom to zero, preserving all vanishing means. Also \(\log S=o(rL)\), using \(2^M\) for \(M\le 2k\) and \((eM/k)^k\) otherwise. Compare [the bounded independence moment problem](https://arxiv.org/abs/0801.0059).

For a block with uniform failure probability \(\theta\le 1/2\), force success if its bit is zero and choose failure with probability \(2\theta\) if one. Given the status, sample from the honest conditional uniform distribution in that block. Use independent extra coins in all blocks. Each collection of at most k blocks has its exact uniform product law. Yet all blocks succeed whenever all bits vanish. The first two groups remain independent of these blocks. Thus
\[
 \mathbb E F=\mathbb E_{\rm second} F\ge (1-o(1))\exp(-O(r^2))/S=N^{-o(r)}.
\]

**Checks and scope.** For r=2 at fourteen consecutive primes from 17 through 71, use seven consecutive pairs of primes as blocks and the seven nonzero linear forms of three uniform binary variables as bits. With \(p(p-1)^2+p(p-1)(p-2)^2\) local successful assignments among \(p^4\), exact arithmetic verifies all 28 singleton and pair survival moments. All-block survival increases from 0.19720455 to 0.22698760. The proof is a limitation of the uniform main term only. The second law need not come from integers. A route past this test must exploit the signed interval remainder, charge only integer survivors, use larger prime products or impose stronger constraints. In particular the deterministic cover theorem supplies no such prime-specific estimate by itself.
