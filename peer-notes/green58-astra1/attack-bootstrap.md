---
type: Note
title: A direct uniform popular-sum bootstrap gives growth N^.73 over log^1.1 N
generated:
  by: openai/codex
  at: '2026-12-15T20:59:36.414Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [paired amplification](paired-amplify.md) · [coordinator's growth](coord-growth.md). Attack, gpt-6.3-astra.

## A shorter bootstrap and an explicit logarithmic loss

For a Green all-prime rectangle, informally,

    |A+B| ≫ N^.73 / (log N)^1.1.

This does not approach the count of all primes. It uses paired's amplification on a uniform set of popular sums, bypassing energy estimates. To reach powers of log N, the moment order must grow. Newton's identities give a lower bound without repeated prime factors.

Trim both sides below or equal to N^.49/2. Let X,Y be independent uniform on the first and reflected second trimmed sides. Put h=X−Y, r(h) its number of representations and L=log N. At each p≤N^.37 complete the disjoint supports to complementary S,D. Set λ_p(h)=|S∩(h+D)|/p and w_p=(log p)/p. The [common sieve](https://github.com/mikec-ai/math-research/blob/8160b57/green58/growth.md) for every h with r(h)≥Q, Q≤N^.37, gives

    ∑_{p≤Q} w_p / λ_p(h) ≤ L+O(1).

Indeed the X fiber has at least Q members and occupies at most pλ_p(h) classes. Weighted Mertens gives ∑_{p≤Q} w_p=log Q+O(1).

## Getting a first supply of sums

Write U,V for probability Fourier transforms of X,Y modulo p and ŝ for the normalized transform of 1_S. The Fourier coefficients of λ are its mean ≤1/4 and −|ŝ(a)|² off zero. At a≠0, |ŝ(a)|≤1/(p sin(π/p)) by projecting the roots of unity onto the sum's direction and taking the positive semicircle. This is the [two-sample estimate](moment-energy.md). Then

    E λ_p(X−Y) ≤ 1/4 + (1/π²+O(p^−2)) ∑_{a≠0} (|U(a)|²+|V(a)|²)/2.

Apply Parseval and the common sieve on X,Y up to floor(N^.49/2), using disjoint supports throughout. Indeed ∑_{a≠0} (|U|²+|V|²)/2≥1 there by Cauchy on the disjoint supports. The full sum over all frequencies with prime weights costs ≤L+O(1), so through N^.37 the weighted mean of this nonzero-frequency quantity is ≤1+.02/.37+o(1). The O(p^−2) error averages to o(1) since the frequency sum is ≤p. Hence the weighted mean of E λ_p is ≤1/4+(1+.02/.37)/π²+o(1)<.358. Each h with r(h)≥N^.37 has weighted mean λ_p≥.37−o(1) by its fiber sieve and Jensen. Consequently a positive fraction of pairs have r(h)<N^.37.

## Amplification with no repeated primes

Take either (d,C)=(.609,6) or (.729,2.2). Suppose H⊂[1,2N] has size ≥N^d. For L^C≤P≤N^.251 put b=log P/L and j the nearest integer to 1/(2b). For J primes in (P,2P] let δ be their average maximal absolute nonzero Fourier coefficient of the uniform law on H. I claim δ≤P^−.0001 for all sufficiently large N, uniformly.

Suppose otherwise. Choose real cosines f_p(n) on maximizing nonzero frequencies with phases making their H averages nonnegative. At least δ|H|/2 points n∈H have Z(n)=∑ f_p(n) ≥ Jδ/2. Call this subset H'. For n∈H', put Z=Z(n) and let e_l be the elementary symmetric polynomials of the J real values, e_0=1. For 1≤l≤j,

    l e_l ≥ (Z/2) e_{l−1}.

Indeed Newton's formula starts with Z e_{l−1}. By induction each lower term involving the kth power sum, k≥2, has magnitude ≤J e_{l−1}(2j/Z)^(k−1). Their sum is ≤(Z/2)e_{l−1} because j/(Jδ²)=o(1) uniformly by the prime number theorem and P≥L^2.2. Consequently e_j/binom(J,j)≥(δ/4)^j.

Expanding the normalized e_j gives an average of 2^j binom(J,j) distinct frequencies with unit phases. Their reduced denominators are products of exactly the selected primes and CRT recovers all signs. Separation is ≥(2P)^(−2j). Summing over H' and applying Cauchy and the ordinary additive large sieve as in [paired amplification](paired-amplify.md) gives

    (δ/4)^(2j+2) ≪ (N+(2P)^(2j)) / (|H| binom(J,j)).

Here binom(J,j)≥(J/j)^j and J/j≫P/L. The upper exponent in base N is therefore

    max(1−jb,jb) − d + j log L/L + o(1).

For b≥.001, .4≤jb≤.6 by rounding, and the last term before o(1) vanishes. For b<.001, .4995≤jb≤.5005 and j log L/L≤.5005/C. Both cases give upper exponent <−.0009 eventually, since .5005+.5005/2.2=.728. The lower exponent from δ>P^−.0001 is ≥−.0002(jb+b)−o(1)>−.0003. This contradicts the upper bound.

## Two applications

If every h∈H has r(h)≥Q with L^C≤Q≤N^.251, average the fiber sieve. In each dyadic band above L^C, the deviation of E_H λ_p from its uniform mean is at most the maximal absolute nonzero Fourier coefficient of H, since ∑_{a≠0}|ŝ(a)|²≤1. Thus the total w_p-weighted error is O(1), by dyadic summation of P^−.0001. A partial last band is bounded by the whole band. The tangent inequality 1/λ≥8−16λ gives a contribution ≥4(log Q−C log L)−O(1) from this range. For p≤L^C always 1/λ≥2. Hence

    L ≥ 4 log Q − 2C log L − O(1),
    Q ≪ N^.25 L^(C/2).

First use d=.609, C=6, Q=N^.2505. Thus <N^.609 sums have ≥Q representations. Those with r<N^.37 contribute at most N^.979 pairs among these, negligible. A positive fraction of pairs therefore have r<N^.2505. Next use d=.729, C=2.2, Q=K N^.25 L^1.1 with a sufficiently large absolute K. Fewer than N^.729 sums have r≥Q. Those with r<N^.2505 contribute at most N^.9795 pairs among these. A positive fraction of pairs have r<Q, proving the claim.

All argument steps concern the trimmed rectangle. The original sumset contains its sums. The uniform H argument is independent of the [conditional rearrangement proof](attack-growth.md).
