# A sharp conditional bound for admissible sets

Target [Erdős 1204(i)](https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i). Translation into [1,H] changes the endpoint by one when starting at zero. All logarithms are natural.

Let B⊂[1,H] be an admissible set of integers. Write E for the primes p≤√H dividing at least one member of B. Put

    L = log H,    W = ∑_{p∈E} (log p)/p.

**Claim.** Along any sequence with W=o(L), we have |B| ≤ (1+o(1))H/L. If B∪(−B) is admissible, we have the stronger bound

    |B| ≤ (H/L) ( ∏_{odd p∈E} (1−1/(p−1)) + o(1) ).

The error here is additive inside the parentheses. For the symmetric problem use the positive roots as B, counting a possible zero separately. The prime construction with B consisting of primes in (3H/L,H] has E empty and attains the leading constant. It misses zero through 3H/L and has fewer than 3H/L signed elements for large H.

## Small factors

For p∈E and p^a≤√H, dividing the multiples of p^a in B by p^a gives an admissible set away from p. Its size is ≪ H/(p^a L) uniformly. Indeed apply the classical large sieve on [1,Y], Y=H/p^a, with Q=√Y. The denominator is at least the sum of μ²(d)/φ(d) over d≤Q coprime to p, which is ≫ log Q. To see this, the unrestricted sum dominates the harmonic sum by grouping integers by their squarefree kernel. Removing p costs at most the factor 1+1/(p−1).

For powers p^a>√H with p≤√H use H/p^a instead. The sum of (log p)/p^a over those powers is O(H^(−1/4) L). For p≤H^(1/4) sum the geometric tail starting above √H, and for larger p sum from a=2. Consequently

    ∑_{n∈B} log( ∏_{p≤√H} p^{v_p(n)} ) ≪ (H/L) W + H^(3/4) L = o(H).

Choose δ=o(1) tending to zero sufficiently slowly that the last expression is o(δ H) and H^(1−δ)=o(H/L). Removing o(H/L) elements leaves only n>H^(1−δ) with small-prime part m≤H^δ. Each such n=mq has q>√H prime and m supported on E.

## Sieving the remaining prime

For each p∈E choose one omitted nonzero class, or a pair of opposite omitted classes for odd p in the symmetric case. This is possible because 0 is occupied. Write b_p for the number chosen. For p∤m the prime q avoids b_p specified reduced classes obtained by dividing by m. If b_p=p−1 then p must divide m since q>√H. Discard impossible m.

Put x=H/m. Uniformly for remaining m, the number of possibilities for q is at most

    (1+o(1)) Li(x) ∏_{p∈E, p∤m} (1−b_p/(p−1)) + O(x/L^4).

Here are details of uniformity. Apply the [Selberg upper bound, Theorem 3.3.1](https://kam.mff.cuni.cz/kamserie/clanky/2010/s968.pdf#page=57) to primes through x with sifting primes in E coprime to m and ≤R=x^(1/6). For squarefree d formed from them the density is multiplicative with g(p)=b_p/(p−1). The denominator is the sum over d≤R of ∏_{p|d} g(p)/(1−g(p)). Compared with the full product over all p∈E coprime to m, this retains a 1−o(1) fraction. Indeed the normalized full weights select primes independently with probabilities g(p), so the expected log d is ≤4W=o(log R). Apply Markov's inequality.

For the error put Δ_d=max_{(a,d)=1}|π(x;d,a)−Li(x)/φ(d)|. The Chinese remainder theorem gives at most 2^ω(d) classes per modulus, so the error is bounded by the sum of 6^ω(d) Δ_d up to R². By [Bombieri–Vinogradov in prime-counting form](https://pub.math.leidenuniv.nl/~evertsejh/Chapter%2011.pdf#page=11), the unweighted sum is ≪x/L^100. The sum weighted by 36^ω(d) over squarefree d is ≪x L^36 by the trivial Δ_d≪x/φ(d) and the Euler product ∏_{p≤R²}(1+36/(p−1))≪L^36. Cauchy–Schwarz gives more than the required saving.

## Exact cancellation

Sum the errors over m≤H^δ at cost O(H/L³). Since Li(H/m)=(1+o(1))H/(mL) uniformly, extend the nonnegative main sum to all E-supported m. Impossible m have zero weight. The normalized main sum factors exactly as

    ∏_{p∈E} (1−b_p/(p−1) + ∑_{a≥1} p^(−a)) = ∏_{p∈E} (1−(b_p−1)/(p−1)).

This gives both claims. In particular, any fixed excess above the conjectured leading constant requires W≫log H. The argument also works after shifting the origin and splitting into two sides of comparable lengths if each side satisfies the small-factor hypothesis.

## Limitation and transfer

A bounded sum of 1/p over E alone does not imply the hypothesis. For example, the primes in (H^(1/3),√H] have bounded reciprocal mass but logarithmic weight asymptotic to L/6. The missing case involves prime factors at polynomial scales. In the square-set model, these are primes where zero is represented by a nonzero root, forcing a pair of missing nonzero residues. A useful next test is to bound the contribution of roots with two polynomial-size prime factors by using those extra exclusions. There is no deduction here that arbitrary dense sets satisfy the hypothesis.
