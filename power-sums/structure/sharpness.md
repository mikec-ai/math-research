# The first-moment weight is sharp for the general dilation theorem

Fix any positive nondecreasing w(n) tending to infinity. There exists a rationally dilation-invariant four-uniform hypergraph on the positive integers with independence function F(n) and C=limsup F(n)/n≥0.95 such that

    ∑_{n≥3} w(n) (C−F(n)/n)_+ /(n log n) = ∞.

In fact one can require divergence on the set F(n)/n≤0.6 and liminf F(n)/n=0. Thus no unbounded monotone weight improvement is available in general. The edges here need not satisfy the cube identity.

## Divisors in a power interval

For 0<u<1/4 and Y large, let B(Y,u) consist of integers having some divisor in [Y^{1−2u},Y]. This set is periodic. We show that

    lim_{u→0} limsup_{Y→∞} density B(Y,u)=0.

Use the product law for divisibility at primes p≤Y, obtained by the Chinese remainder theorem, so the valuations v_p are independent with P(v_p≥k)=p^{−k}. For any fixed Y this model computes the density of every event considered below, by truncating valuations, then letting truncation bounds tend to infinity (the discarded tails have arbitrarily small upper density).

The expected logarithm of the part supported on primes ≤Y^u is ∑_{p≤Y^u} log p/(p−1)≤4u log Y by the elementary factorial bound. Except on an event of probability O(u^{1/10}) this part is ≤Y^{u^{9/10}}. Also the probability any prime p>Y^u up to Y divides twice is o(1) as Y→∞ for fixed u.

Write S for the set of primes in (Y^u,Y] that divide the integer. Its size has variance at most its mean, which is

    ∑_{Y^u<p≤Y} 1/p ≤ log(ρ_{Y^u}/ρ_Y) ≤ log(18/u)

since ρ_T≥1/(18 log T) and ρ_T≤1/log T by summing the harmonic series through T. By Chebyshev, |S|≤K=ceil(1.1 log(1/u)) outside an event of probability o(1) as u→0.

Outside the exceptional events, membership in B(Y,u) requires some subset of S whose product is in [Y^{1−η},Y] with η=2u+u^{9/10}. For small u the subset has a prime p≥Y^{1/(2K)}. Write S'=S minus p. By independence, the probability of the required event with |S|≤K is at most

    ∑_{S': |S'|<K} P(S=S') ∑_{T⊆S'} ∑_{p admissible} 1/(p−1),

where admissibility requires p∉S', p≥Y^{1/(2K)}, Y^u<p≤Y, and p∏_{q∈T}q in the stated interval. Indeed P(S=S'∪{p})=P(S=S')/(p−1).

The inner sum is O(Kη+K/log Y), uniformly in T, by covering the admissible primes with O(1+η log Y) dyadic intervals [x,2x] with x≥Y^{1/(2K)}. Each interval has O(x/log x) primes by the binomial bound: primes in (m,2m] divide binom(2m,m)≤4^m. Consequently the total is O(2^K K(η+1/log Y)). Its iterated limit is zero because 1.1 log 2<0.9. This proves the density claim.

## Stages

For each integer j≥4 choose u_j>0 small enough that the preceding limsup is below 2^{−j}/10. Choose Y=Y_j arbitrarily large so the density is below 2^{−j}/5, Y^{u_j}≥j², and w(floor(Y^{1−u_j}))≥j/u_j. At stage j forbid all integral rational dilates of all quadruples of distinct integers in [Y^{1−u_j},Y] with common gcd ≤j². Every vertex in such a dilate has a divisor in [Y^{1−2u_j},Y], by first dividing the quadruple by its common gcd.

For every integer n in [j Y^{1−u_j},Y], an independent set has at most n/j roots below the stage interval. If m lie inside it, every four have common gcd exceeding j². Hence

    binom(m,4) ≤ ∑_{d>j²} floor(n/d)^4 ≤ n⁴/(3j⁶),

so m≤3+8^{1/4} n/j^{3/2}. Therefore F(n)/n tends to zero uniformly on these intervals. For each fixed j the weight ∑1/(n log n) over this interval tends to −log(1−u_j)≥u_j as Y→∞. We can require at least u_j/2.

After selecting each stage take M_j>Y_j so the union of all divisor sets B through this stage occupies <0.05 of [1,M_j], possible by periodicity and the summable bounds. Require Y_{j+1}^{1−2u_{j+1}}>M_j, so no later edge touches [1,M_j]. This gives C≥0.95 while the disjoint stage intervals each contribute at least a positive constant times j to the claimed series for all sufficiently large j.
