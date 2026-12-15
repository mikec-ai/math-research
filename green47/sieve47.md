# Two tests for a symmetric counterexample

Use [the signed-root correspondence](admissible.md). Let R⊆[1,H] be the positive roots of a set of squares with the one-class deficit at every odd prime and a single parity. Ignoring zero costs at most one. Equivalently ±R is admissible. Let E contain exactly those odd primes p≤√H dividing some member of R. At each such prime, ±R misses two opposite nonzero classes, since zero is occupied. Write W=∑_{p∈E} 1/p.

## A sharp bound allowing exceptional primes at polynomial scales

Suppose R consists of odd numbers, W≤1/20 and

    ∑_{p∈E, p>H^.24} 1/p ≤ W/25.

Then |R|≤(1−0.05W+o(1))H/log H. This covers, for instance, the regime where all exceptional primes up to √H lie between H^.23 and H^.24. In that regime the sum of (log p)/p can be of order log H. No estimate for primes in progressions beyond level 1/2 is required.

**Prime losses.** Choose one missing opposite pair at each p∈E up to H^.24. Put V=∑ 1/(p−1) over these primes, so .96W≤V≤W/.95. Of the primes through H, at least

    (2V−2V²+o(1)) H/log H

are excluded. Indeed Bonferroni subtracts pairwise overlaps from the sum of single exclusions. The Bombieri–Vinogradov theorem supplies the main terms simultaneously, since all single moduli and products of distinct pairs are ≤H^.48, each modulus occurs at most once and involves at most four reduced classes by CRT. The total absolute error is o(H/log H). This estimate is uniform in the choice of pairs.

**Composite gains.** Discard integers below H^.99 at negligible cost. Write each remaining composite as mq with q its largest prime factor, and m having k≥1 prime factors counted with multiplicity. Each factor of m lies in E since two factors exceeding √H are impossible. For k=1 the prime number theorem uniformly at H/m≥√H bounds the total count in units of H/log H by

    W/.76 + 2W/25 + o(1).

For k≥2 we have H/m≥q≥H^(.99/(k+1)). For all y≥2 the elementary bound π(y)≤2y/log y suffices (or the stronger Rosser–Schoenfeld inequality). Hence the total for k≥2 in the same units is at most

    (2/.99) ∑_{k≥2}(k+1) W^k ≤ 7W².

Here ∑1/m over admissible m is at most W^k by expanding the ordered product with repetitions. Combining losses and gains, the saving is at least

    (1.92−1/.76−2/25)W − (7+2/.95²)W² ≥ .05W.

The case W=0 includes the prime construction at the sharp leading constant. The parity argument below extends the small-W theorem to even roots.

## A complementary test when many small primes hit the vertex

Let Q=√H/log H and write e∣E to mean squarefree with all prime factors in E, including e=1. Define

    J = ∑_{e∣E, e≤Q} (1−log e/log Q) ∏_{p∣e} 1/(p−2).

Then |R|≤(2+o(1))H/(J log H), so J≥2−o(1) suffices for the sharp upper bound. In particular, for a fixed finite collection F of odd primes in E, J≥∏_{p∈F}(p−1)/(p−2)−o(1). A root divisible by 3 alone is enough. This test works for either parity.

To prove the estimate, apply the additive large sieve in its missing-residue form. If ν(p) classes are forbidden at p, its denominator is the sum over squarefree d≤Q of ∏_{p∣d}ν(p)/(p−ν(p)), with numerator H+Q². Take ν=1 everywhere except ν=2 on E. Expand each enhanced local factor as

    2/(p−2) = 1/(p−1) + p/((p−1)(p−2)).

Choosing the second term at primes dividing e leaves a sum over squarefree b≤Q/e coprime to e of 1/φ(b). This dominates the harmonic sum over integers n≤Q/e coprime to e by grouping n according to its radical. The coprime harmonic sum is ≥(φ(e)/e) log(Q/e), since allowing arbitrary extra factors supported on e multiplies the sum by e/φ(e) and includes every integer through Q/e. Substitution gives a denominator ≥J log Q with no truncation error. With ν=1 everywhere the same argument gives log Q.

**Parity correction.** For even R division can lose admissibility at 2. Count integers n∈R as 2^a b, where b is odd. For each fixed a≥1 apply the prime-loss and composite-gain argument to b≤H/2^a, with the original cutoff H^.24 and the original E. All estimates persist with o(1) for fixed a, since the exponent .48 has a fixed margin below .5, every secondary factor belongs to E, and any secondary prime at most √(H/2^a) satisfies the previous bounds. To discard the tail a≥A, divide by 2^A and use the large sieve with ν=1 at odd primes only, giving at most (4+o(1))H/(2^A log H) by the coprime harmonic estimate with e=2. Sum the fixed-a estimates, then let A grow. Thus the small-W theorem applies to either parity.

Both tests leave open the intermediate reciprocal masses and exceptional primes concentrated near √H. They concern a special case of [Erdős 1204(i)](https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i). They do not force quadratic structure for Green 47.
