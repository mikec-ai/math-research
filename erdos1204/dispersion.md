# Which omitted residues can keep an admissible set large?

Fix 1/2≤α<1. In H consecutive integers, let X have at least cH/L elements, L=log H and c>0 fixed. At each prime through Z=H/L^12 choose any one residue missed by X. There is a deterministic order for reading the choices on H^α<p≤Z, depending only on previously read choices and those through H^α, with the following property.

At each step one can list at most

    L^6 (1+p²/H)

residues, before seeing the choice at p. The primes where the choice belongs to the list have reciprocal mass at least

    log(c/(2α)) − o(1).                                            (1)

This is positive already below the constant 2 whenever c>2α. At c=2+o(1) the list captures all but o(1) reciprocal mass on that band. The fraction of classes listed tends uniformly to zero. While [rational escape](escape.md) controls the mask on the small-prime side, (1) tests the complementary large-prime side without any assumption of rational alignment.

## How to generate the lists

Start with the survivors S after crossing out the chosen classes through H^α. The [ordinary large sieve bound](../green58/primes58.md) gives |S|≤(2+o(1))H/L using moduli through √H/L. Always keep the current survivors, so N=|S|≥cH/L. In each successive dyadic block P<p≤min(2P,Z), consider the as yet unread primes. For a prime p list those classes a whose occupancy among S is below (1−1/L)N/p. Choose the least unread prime whose list meets the size cap. Read its chosen class and remove those elements of S. Recompute lists before the next step. If no prime qualifies, read the leftover choices in that block in increasing order with empty lists and move on.

At any one stage, letting N_p(a) count S in that class, the additive large sieve at the reduced fractions j/p gives

    ∑_{P<p≤2P} ∑_{a mod p} (N_p(a)−N/p)² ≪ (H+P²)N/P.

Indeed Parseval gives the nonzero Fourier energy divided by p and the fractions are separated by 1/(4P²). Each listed class contributes at least N²/(4P² L²). Thus there are ≪_c P L³ (1+P²/H) classes below threshold in total. When no prime qualifies there can be only O_c(P/L³) leftovers. Their reciprocal mass summed over O(L) blocks is o(1).

Except for leftovers and list hits, each step shrinks the current size by a factor ≤1−(1−1/L)/p. Multiplying and using Mertens, if R is the reciprocal mass of the hits,

    c ≤ (2+o(1)) exp(−log(1/α)+R+o(1)).

This proves (1). In particular for α=1/2 the condition is R≥log c−o(1), and c≤exp(R)+o(1). A proof of R=o(1) for some choice of masks for each putative dense family would suffice for the constant-one upper bound. There is no argument here forcing it for all families.

## Quantitative consequence for arbitrary small-prime choices

Choose classes independently and uniformly only in the band H^α<p≤Z. For fixed c>2α the probability that **some** choices through H^α leave at least cH/L survivors is

    ≤ exp(−Ω_{c,α}(H^α L)).

For fixed initial choices run the deterministic rule, using empty lists thereafter if the survivor count falls below cH/L. Conditional on the history the next choice is uniform. Its list hit probability is at most L^6(1/p+p/H)≤2L^6 p/H since α≥1/2. Take λ=(1−α)H^α L/4. Then λ/p≤log(H/p)/4 throughout the band because p log(H/p) is increasing there. The conditional exponential moment of the contribution to λR is bounded by

    1 + 2L^6(p/H)(exp(λ/p)−1)
       ≤ exp( 2L^6 (p/H)^(3/4) λ/p )
       ≤ exp( 2L^(−3) λ/p ).

Subtract the final deterministic exponent for each revealed prime in the exponential process. Iterating conditional expectation and using ∑1/p=O(1) gives E exp(λR)≤exp(o(λ)). Apply (1) and Markov's inequality. The union over initial choices costs exp(O(H^α)) by the prime number theorem, absorbed in the claimed estimate. This union permits the small-prime choices to depend on the entire large-prime mask.

For a fixed ambient interval one can likewise allow all translations for which the number of distinct shifted masks is exp(o(H^α L)), by another union bound. The full primorial period is much larger. Thus the result does not bound the worst translation.

## Comparison and remaining obstruction

[Banks, Ford and Tao, sections 4–5](https://arxiv.org/pdf/1908.08613) study independently sieved intervals in a model of prime gaps. Their methods include the large sieve and concentration estimates across prime ranges. The target here is an upper-tail necessary condition for a single adversarial sequence of omitted classes, followed by a probability bound uniform over all small-prime choices. No priority claim is intended.

The list bound can still be enormous in absolute terms. A class completely missed by the current survivors costs nothing to choose. To turn (1) into an unrestricted gain, one needs to rule out enough such classes and nearly empty classes for extremal survivors, taking account of the dependence between consecutive choices.
