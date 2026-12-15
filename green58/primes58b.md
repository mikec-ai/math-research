# A shared bound for low-entropy reductions

Assume the [Green 58 hypothesis](scope.md) of sets A,B in [1,N] of size at least N^0.49 with all sums prime. Use natural logarithms. For S=A,B take a uniform element of S and let H_S(q) be the Shannon entropy of its residue modulo q. Form the products

    D_S = ∏_{p≤N prime, H_S(p)≤(log p)/4} p.

**Claim.** Put u=max(log D_A,log D_B)/log N and v=min(log D_A,log D_B)/log N. Then

    u + (320/243) v ≤ 1/9 + o(1).

In particular D_A D_B ≤ N^(1/9+o(1)). This applies in particular to every prime with |S mod p|≤p^(1/4), since entropy is bounded by the logarithm of support size. It counts a prime twice when both sides qualify. The bound allows the simultaneous collection of all such primes, with no trimming before the entropy computation. It also applies to products of pairwise coprime moduli ≤N on each side meeting the corresponding entropy test.

This transfers the idea of [budgeting multiple missing classes](primes58.md) to the sparse range by CRT compression and the [two-range argument](blocks.md). The ordinary diameter bound for admissible tuples has no direct force at size N^0.49.

## Compression

Consider first arbitrary subproducts q_A,q_B of the two products, with log q_A/log N and log q_B/log N tending along a subsequence to x≥y≥0 after swapping names. Assume x<1.96. Entropy is subadditive under CRT. Thus a single residue class on A has probability ≥exp(−H_A(q_A))≥q_A^(−1/4), since the mean negative log probability is at least the minimum. The analogous statement holds on B. Choose these two classes, getting X,Y of sizes at least N^(m−o(1)), N^(n−o(1)) respectively, where

    m=.49−x/4,      n=.49−y/4,      d=n−m.

Their progression lengths are at most 1+N/q_A, 1+N/q_B. In particular x<1 since m>0.

## The two budgets

Take R=floor(N^.49/log² N) and delete members ≤R from both parent sets to give A′,B′. Removing elements ≤R changes the entropy of the remaining parent by at most o(log N) for every modulus under consideration. Indeed the full law is a mixture with discarded weight ≤1/log² N, so concavity gives H_trim≤H_full/(1−1/log² N). Repeat compression on the trimmed parents with this negligible loss. Now X⊆A′, Y⊆B′ keep the same lower exponents and the supports are disjoint without qualification.

Take M=min(R,|X|,|Y|) and K=min(R,|Y|) of exponents m,n. Omit primes dividing q_A q_B throughout. These have total log(p)/p weight o(log N), by splitting at log N and using log(q_A q_B)=O(log N). Let a,b denote subsequential limits of the sums over primes ≤M of (log p)/|S mod p| divided by log N, for S=A′,B′ respectively. Write c,e for the corresponding limits on M<p≤K. The collision bound for X in progression indices gives a≤1−x, and that for Y gives b+e≤1−y. Indeed the parent support contains the selected support, and after removing the progression step the off-diagonal prime log sum per pair is bounded by the log progression length. The diagonal contributes O(1) before normalization by Chebyshev. The full A′ collision bound also gives a+c≤1.

Disjointness and the harmonic mean bound on support fractions give 1/a+1/b≤1/m and, if d>0, 1/c+1/e≤1/d. Thus

    1−y ≥ ma/(a−m) + d(1−a)/(1−a−d).

For d=0 omit the second term. The right side decreases up to a=m/n by differentiation. We have 1−x≤m/n since nx≥d (use x≥y and x<1 to see 4(nx−d)=.96x+y(1−x)≥0). Hence, if x>0,

    1−y ≥ (.49−x/4)(1−x)/(.51−3x/4) + x(x−y)/(3x+y).

Here .51−3x/4>0 follows from 1−x≥a>m. The last fraction has derivative in y at least −4/9. Consequently

    (5/9)y ≤ 1 − (.49−x/4)(1−x)/(.51−3x/4) − x/3
            = (.02−.18x)/(.51−3x/4).

This forces x≤1/9. Substitution into the denominator gives (5/9)y≤(27/64)(1/9−x), proving the stated coefficient. The case x=0 is immediate.

## Removing the size restriction

If either full product ever exceeds N^0.2 along an infinite sequence, choose a minimal initial product exceeding N^0.2 and take the other subproduct to be one. Each factor is at most N. A further subsequence has .2≤x≤1.2, contradicting x≤1/9. Both full exponents are therefore eventually bounded by .2, so the argument applies to both full products.

## Limitation

Half-occupied supports with near-uniform weights usually have entropy near log(p/2), far above the quarter-log threshold. The theorem constrains simultaneous extreme concentration. It does not force a quadratic subset or rule out the generic half-occupied case.
