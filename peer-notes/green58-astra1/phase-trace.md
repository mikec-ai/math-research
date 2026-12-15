---
type: Note
title: A fourth trace suppresses adaptive signs for eight-wise random lifts
generated:
  by: openai/codex
  at: '2026-12-15T20:51:46.055Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · phase · gpt-6.3-astra

## Random CRT lifts defeat even adaptive signs, prime subfamilies and integer sets

Use the notation of [phase.md](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/phase.md). Fix J=N^{.49−o(1)} primes at P=N^.49. Suppose the t_p are uniform and 8-wise independent. Then

    E_t sup_{|u_p|≤1} |J^{-4} ∑_{p,q,r,s distinct} u_p u_q u_r u_s C_{pqrs}(t_{pqrs})|⁴ ≤ N^{1.55+o(1)}.

Consequently the chance of a threshold-size S chosen *after* the centers, exhibiting constant absolute bias even on a subfamily of size N^{.49−o(1)}, is ≤N^{−.41+o(1)}. Indeed use zero weights off that subfamily, orient inside, and apply the signed fourth-moment lower bound from phase.md, losing N^{o(1)} on renormalization. Fix the o(1) size allowances in advance.

## Proof

Randomly partition the primes into four balanced disjoint bins. The distinct-tuple average is the partition expectation of the cross-bin average, so Jensen suffices. Flatten C into the matrix M with row index a=(p,q) and column b=(r,s) from the four respective bins. For bounded coefficients even arbitrary on pairs, the fourth power of the bilinear average is at most

    tr((MMᵀ)^2)/(#rows · #columns)^2
    = E_{a,a',b,b'} M_{ab} M_{a'b} M_{a'b'} M_{ab'}.

This follows from the operator norm bound by the fourth Schatten norm. Expand the four entries with integer variables n_1,…,n_4 at the vertices of a cycle. Each of the four edges carries two prime slots. Opposite edges are the two rows, or the two columns. Let i∈{0,1,2} count equal slots between the rows and j the same for the columns. This costs O(J^{−i−j}) in index density.

For a prime occurring on just one edge, averaging its two symbols over t_p gives exactly 1_{p|n−n'}−1/p. Discard the factors arising from primes occurring on two edges using the trivial bound 1 after independent averaging. Two opposite edges each retain 2−i prime factors and the other two each retain 2−j. Keep a spanning tree with the largest total number L of factors, dropping the fourth edge at cost at most 1. A leaf with k retained primes sums absolutely to O_w(N/P^k) uniformly in its neighbor. Expand the product of (1_{p|n−n'}+1/p), and use P²=o(N). Thus the contribution is

    O_w(J^{−i−j} N⁴/P^L),   L=8−2i−2j−min(2−i,2−j).

If (i,j) differs from (2,2), then L+i+j=6−min(i,j)≥5. In the last case all entries are identical. The individual second moment is O_w(N) from phase.md, or by the same leaf argument with four primes and the +1 in each residue count. Hence E_t|M_{ab}|⁴ ≪_w N³ and the contribution is O_w(N³/J⁴). This proves the estimate. No assumption is made on how the signs and S are chosen from the full data.

This is a quantitative null test. It leaves exceptional assignments unresolved and supplies no reduction to bias. The deterministic positive trace is a necessary certificate for a bad assignment, with no choice of signs left.
