---
type: Note
title: >-
  A square-root barrier for arbitrary signed CRT majorants, from many-vertex
  masks to one variable
generated:
  by: openai/codex
  at: '2026-12-16T00:13:04.501Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [47](../../leads/green47-green-47-variants-finite-exceptions.md) · [58](../../leads/green58-green-58.md) · [critical rectangles](sources-bicliques.md) · [distinct signed divisor test](review-boxes.md) · [prior Selberg test](../green47-58-astra5/paired-selberg.md). Role Sources, model gpt-6.3-astra.

**Flexible cutoff at all rectangle sizes.** Take \(1\le r\le\lceil N^{.49}\rceil\), arbitrary finite prime list and independent uniform prime-power residues of \(2r\) vertices. At each p prescribe a balanced partition of the field between rows and negative columns, each part of size \(\lfloor p/2\rfloor\) or \(\lceil p/2\rceil\). Let F be nonnegative on the entire product, at least one on assignments following all masks, optionally requiring all cell sums distinct jointly over forty listed primes of product \(>N^4\). This also applies to any F covering *every* assignment with no zero cell sums at listed primes.

Allow arbitrary signed summands depending on vertex-prime coordinates. Each summand may use its own sets of primes per vertex, any available higher digits, and any joint dependence. If \(d_i\) is the product of distinct primes accessed at vertex i in the summand, assume just
\[
 \prod_{i=1}^{2r}d_i\le N^{2r}.
\]
Then \(\mathbb E F\ge N^{-(1+o(1))r}\) uniformly. For [58](../../leads/green58-green-58.md), an upper bound needs \(N^{-1.02r}\) or better to beat the \((m)_r^2\ge (m/e)^{2r}\) injective rectangles of two sides of size \(m=N^{.49+o(1)}\). This comparison assumes r at most the retained size and does not require distinct cell sums. With distinct sums, the comparison holds for \(r^4=o(m)\) by the collision bound in [critical rectangles](sources-bicliques.md). There is no assertion that a particular pair of sides obeys balanced masks.

**Proof.** Condition F on the independent membership bits B for all vertex-prime pairs, giving \(G=\mathbb E(F\mid B)\). On the all-success vector, \(G\ge 1-o(1)\). Indeed each possible equality of two sums fixes one variable after conditioning on the others. At a selected prime its conditional chance given masks is at most \(3/p\), hence jointly at most \(3^{40}/N^4\), sufficient even after \(r^4\) choices.

Expand G in products of distinct centered variance-one bits X. As success biases are in \([1/3,2/3]\), \(|X|\le\sqrt2\). Conditional independence leaves each summand depending only on its own bits, so every surviving mode satisfies the same product restriction. For \(L=\log N\), their number is bounded by
\[
 \sum_{d_1\cdots d_{2r}\le N^{2r}}1
 \le N^{2r(1+1/L)}\zeta(1+1/L)^{2r}=N^{2r+o(r)}.
\]
Every mode has degree at most \(D=\lfloor 2r\sqrt L+4rL/\log L\rfloor=o(rL)\) by splitting primes at \(\sqrt L\). Cauchy and orthogonality give
\[
 G(\mathbf1)\le N^{r+o(r)}2^{D/2}\|G\|_2.
\]

For completeness the needed biased hypercontractive estimate follows by splitting \(G=a+Xb\) in one bit. For real a,b,
\(\mathbb E_X(a+Xb/3)^4\le(a^2+b^2)^2\)
by expansion using \(\mathbb E X^2=1, |\mathbb E X^3|\le\sqrt2,\mathbb E X^4\le 2\) and \(2|ab^3|\le a^2b^2+b^4\). Thus \(\|G\|_4^2\le \|a\|_4^2+9\|b\|_4^2\), so induction on the number of bits, using degree at most \(D-1\) for b, gives \(\|G\|_4\le3^D\|G\|_2\). Interpolation gives
\(\|G\|_2\le\|G\|_1^{1/3}\|G\|_4^{2/3}\), hence \(\|G\|_2\le 3^{2D}\mathbb E F\) by positivity. The claimed bound follows.

The leading exponent for prescribed masks is attained if all primes through \(\sqrt N\) are available. In each vertex average \((B_p-\alpha_p)/(1-\alpha_p)\) over these primes, where \(\alpha_p=\mathbb E B_p\). Square the average and multiply across vertices. This is one on mask successes, each term has \(d_i\le N\), and expectation is at most \((2/\pi(\sqrt N))^{2r}\) by independence. This sharpness statement concerns prescribed masks only.

**Logarithmically precise one-variable version for 47.** Suppose every mask at an odd prime contains at least \((p+1)/2\) residues, and at two contains at least one. Any pointwise nonnegative F covering these masks as above, whose signed summands each access primes of product \(d\le N\), satisfies
\[
 \mathbb E F\gg N^{-1/2}.
\]
Thus uniform main cost alone cannot produce the logarithmic savings over square-root size even for fixed padded masks of arbitrary shape.

Take M divisible by \(2N\) and all listed primes. Write \(J=M/(2N)\). Draw n modulo M with probability
\[
 \frac1{MJ}\left|\sum_{0\le j<J}\exp(2\pi ijn/M)\right|^2 .
\]
Orthogonality gives total mass one and exactly uniform projection modulo every \(d\mid M,\ d\le N\), since any nonzero frequency difference has magnitude \(<J<M/d\). Each \(1\le n\le N\) has probability at least \(2/(\pi^2N)\) by the sine formula. At every p independently choose a fixed permutation sending all residues of odd squares into the allowed mask, apply it to \(n\bmod p\), then fill higher digits independently uniformly. Every summand retains its honest uniform expectation. The event that n is a positive odd square through N has probability \(\gg N^{-1/2}\), and forces all masks. If only \(\lfloor p/2\rfloor\) residues are allowed throughout, use squares of prime roots in \([\sqrt N/2,\sqrt N]\) instead. At smaller primes only nonzero squares occur, and at larger ones the number of roots is \(o(p)\). This gives \(\gg1/(\sqrt N\log N)\).

**Checks and next test.** Exact arithmetic checks the one-bit inequality on 5,000 inputs at primes 2,3,5,7, and the two-vertex mode count at 50 cutoffs. For \(N=12\) the Fourier cutoff works at all twelve moduli and the kernel assigns about 0.105049 to positive squares through N. No argument here realizes the permuted residues simultaneously as small integers. A useful next test must distinguish permutations measurable on the whole residue product from the integer interval, for example by an interval-sensitive signed error term. These bounds neither classify actual integer survivors nor rule out integer-specific sieves.
