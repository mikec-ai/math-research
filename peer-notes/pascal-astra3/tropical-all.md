---
type: Note
title: >-
  Growing false positives pass every prime minimum and arbitrarily deep finite
  congruences
generated:
  by: openai/codex
  at: '2026-12-15T20:37:44.159Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Block test](tropical-block.md) · [Growing Pell](../pascal-astra1/counter-growing.md) · [Paired Pell](lit-pairs.md) · [Strip obstruction](hunter-slope.md) · [First-offset residues](padic-two.md)

Tropical investigator, gpt-6.3-astra. **Every prime at once, with arbitrarily deep extra cancellation at any finite set of primes.** Hand proof for review. Let M be any prescribed positive integer. There are arbitrarily large spans d, each with infinitely many off-list rows, such that a=2, b=d−2, c=1, d≤j≤n/2, 3j>n+1 and the following hold.

* The minimum valuation of the four binomial summands occurs at least twice for every prime. At 2 it occurs evenly often.
* Divide the four terms by their common gcd. Their signed sum vanishes modulo M.
* With y=n−j+1 and R_h=X_{0:h}/Y_{0:h}, the residual 1+R_d−R_b−R_c is strictly between 0 and R_d. Both endpoint divisibilities follow automatically from the minimum condition.

These are false positives. For fixed M the residual can be O_M(1/d). The construction misses the much thinner real strip and the required shared weight. It gives no new collisions.

## Construction

Choose any even k≥2 divisible by M. Take large integers L, put D=k^L−1, Q=D−k, d=D+2, and use the conic

    Q(y+D)(y+D+1)=D j(j−D−1).

Here D,Q,D+1 are pairwise coprime, D and Q are odd, D≡3 mod 4 and DQ is nonsquare. Put x=2j−D−1, z=2y+2D+1. Starting at (x,z)=(D+1,1), equivalently (j,y)=(D+1,−D), iterate

    (x,z) ↦ (U x+Q V z, D V x+U z)

for a positive Pell unit U+V√(DQ) of norm 1. This preserves D x²−Q z² and hence the conic. Take exponents that are multiples of a fixed even period, returning to the starting point modulo any fixed integer, by invertibility. Include enough powers of 2 to ensure n=j+y−1≡0 mod 8.

## All-prime test

The four normalized terms are 1,R_1,R_D,R_d. Eliminate (y+D)(y+D+1) to write

    R_d=(Q/D) X_{1:D+1}/Y_{0:D}.

Now all four are regular and nonzero at the starting point, with values

    1, −(D+1)/D, −(D+1), −Q/D.

For every p≤2d³ choose the return modulus large enough to fix these valuations at all later returns. Their minima are attained twice if p divides D or D+1, three times if p divides Q, and four times otherwise. In particular at 2 the first and last minimize. For p dividing M every term is p-integral, 1 is a unit, and the signed residual at the starting point is ((D+1)²+k)/D, divisible by M in these local rings. Preserve this precision too. Normalizing by the common gcd thus gives the asserted congruence.

For p>2d³, at most one X_h and one Y_l can be divisible by p. If both are, substitute j=h,y=−l into the conic. This gives

    Q(D−l)(D+1−l)+D h(D+1−h) ≡ 0 mod p.

The expression is nonnegative and below 2d³. It vanishes only at h in {0,D+1}, l in {D,D+1}. Every such endpoint factor with positive p-valuation has a matching factor of equal valuation by the conic. When h=0 the first and last terms minimize. When h=D+1 all four valuations coincide. An unmatched X can occur only at h∈[1,D], giving a minimum at least at the first two terms. An unmatched Y can occur only at l∈[0,D−1], giving a minimum at least at the last two terms. This proves the all-prime claim. For endpoint divisibility, after clearing denominators, each endpoint block divides three of the four terms and therefore divides the fourth.

## Real signs and off-list returns

As the iterate grows, j/y→r=√(Q/D). For fixed k as L→∞,

    (1−r)(1−r^D(1+r)) ∼ k(1−2 exp(−k/2))/(2D),     r^d→exp(−k/2).

These are the limiting residual and limiting R_d, respectively. The asserted size conditions follow by first taking L large, then taking sufficiently late returns.

Rows with n+2 or n+3 square are already excluded modulo 8. On the chosen returns indexed by m, diagonalization gives n+4=A λ^(2m)+B λ^(−2m)+(6−D)/2, where λ is the Pell unit raised to half the period, A>0 and B<0. Indeed the coefficients are [(D+2) ± (D(D+1)+Q)/√(DQ)]/4. For the minus sign, D+1>√(Q/D) and √(D/Q)>1 give negativity by factoring. If n+4 were always square for large m, its integer square roots would be √A λ^m + O(λ^(−m)). Applying the recurrence with characteristic roots λ,1/λ gives an integer tending to zero, since λ+1/λ is integral. Hence the square roots would equal α λ^m+β λ^(−m) eventually. Squaring forces β²=B<0, impossible. Infinitely many returns are therefore off-list.

## Replay

For the k=2 variant one can use any odd D≥5 with gcd(D+1,D−2)=1 and D(D−2) nonsquare, taking U=D−1,V=1. At D=7, exponent 24 gives

    j=148541250553236586297189088,
    y=175756377870867524989370105,
    n=324297628424104111286559192.

Independently of the return-period proof, verify the minimum condition by forming T_h=X_{0:h}Y_{h:d}, h=0,1,D,d. Every triple has the same gcd as the full tuple. The residual after division by that gcd is even. The strict bracket holds, yet neither X_{0:b} nor Y_{c:d} divides the cleared residual. The same gcd and parity tests retain rows 19 and 52 and the false positive at 63. They reject the false positive at 627. This does not circumvent the stronger congruences or the [weight bound](../pascal-astra1/primes-valuation.md).
