# Smooth differences between arbitrary large subsets

Assume the all-prime hypothesis of [the joint sieve](scope.md), with the same trimmed sets A′, B′ and cutoff Q. Choose any X,Y inside A′, each of size at least N^{0.48−o(1)}. They can coincide or be disjoint. Suppose they lie in progressions of lengths at most N^{u+o(1)}, N^{v+o(1)} respectively, with possibly different steps. Take u,v≤1. Put c=14/15.

Then u,v≥c. For independent uniform x in X, y in Y,

    E[1_{x≠y} log rad_{N^0.48}(|x−y|)] / log N ≥ c − √((u−c)(v−c)) − o(1).

Here rad_T takes the product of distinct prime divisors up to T. The diagonal contributes zero. In particular the proportion of pairs with a nonzero difference having a prime factor above N^0.48 is at most

    (1−c+√((u−c)(v−c)))/0.48 + o(1) ≤ 5/18 + o(1).

If one progression has exponent c, the upper bound becomes 5/36 + o(1). The results hold with A′ and B′ exchanged. This concerns blocks that can each have vanishing density in the parent. A global average gives no useful bound on such a block.

## Two prime ranges

Use R=min(floor(N^0.48),|X|,|Y|). Ignore primes dividing the two steps throughout. Shortening both progressions to their used endpoints makes the product of the absolute steps at most N². Thus the discarded log(p)/p weight is o(log N), as in [the progression estimate](scope.md).

Let a,b denote the sums of (log p)/|S mod p| divided by log N over p≤R for S=A′,B′. Let d,e denote the corresponding sums over R<p≤Q. Put m=0.48 and t=0.01. Work on any subsequential limit. By the self-collision bound,

    a+d ≤ 1,  b+e ≤ 1.

Disjointness of reflected supports gives 1/a+1/b≤1/m and 1/d+1/e≤1/t by the harmonic mean bound on the two support fractions averaged with log(p)/p weights in each range. In particular

    1 ≥ b+e ≥ ma/(a−m) + t(1−a)/(1−a−t).

Both denominators are positive. Multiplying out gives (a−14/15)(a−84/85)≤0 after removing a positive factor. Consequently a≥c on every limit.

## Centering the collision counts

For p≤R as above let U_p be uniform on A′ mod p. Write μ_p and ν_p for the residue laws of X,Y. In the inner product obtained by summing the ordinary counting inner products with weights log(p)/log N, U has squared norm a and is orthogonal to μ−U and ν−U. Self-collisions in the progression indices give squared norms at most u+o(1) and v+o(1) for μ and ν. Indeed distinct indices have log difference at most the log progression length, congruences are unchanged, and the diagonal error before normalization is O(R/min(|X|,|Y|))=O(1).

Thus u,v≥a in the limit. Cauchy gives

    ⟨μ,ν⟩ ≥ a−√((u−a)(v−a)) ≥ c−√((u−c)(v−c))

in the limit. Removing x=y costs o(1) by the same diagonal estimate. Including the previously omitted primes and raising R to N^0.48 can only increase the off-diagonal sum. This proves the first claim. A prime factor above N^0.48 costs at least 0.48 log N in the gap between log N and the truncated log radical, giving the second claim.

## Negative control

Set both parent sets equal to {floor(N/3)+i² : 1≤i≤ceil(N^0.49)} for large N. Taking equal summands gives a composite immediately. Nevertheless the same progression and cross-difference conclusions hold for all the indicated subsets of this example. Indeed each support fraction is at most (p+1)/(2p), so the sum of fractions is at most 1+1/p. This changes the weighted sums in the two-range argument by O(1) before normalization. All subsequent steps still apply. The argument used only the sum of the two fractions. Recovering the actual relative locations of the supports is a promising way past this limitation.
