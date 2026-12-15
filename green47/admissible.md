# A third direction · symmetric admissible tuples

[Erdős 1204(i)](https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i) asks whether the least diameter A(k) of k distinct integers missing a residue at every prime is asymptotic to k log k. This is also the largest possible size question on an interval after inversion. Translation preserves admissibility.

## An exact special case

Let T be a set of squares in [0,H²], and let U consist of all signed integer square roots of T. Thus U=−U in [−H,H]. For every odd prime p,

    |U mod p| = 2 |T mod p| − 1_{0∈T mod p}.

The two roots of a nonzero square are opposite, while zero has just one root. Consequently U misses a class precisely when |T mod p|≤(p−1)/2. At p=2 require T to occupy at most one parity. Conversely every symmetric integer set arises this way. More generally, the threshold (p+1)/2−r means at least 2r−1 missing root classes, with one extra when zero occurs. This is the counting mechanism in the [51-class proof](slack.md).

Let D(H) be the largest size of T with these odd-prime restrictions at r=1 and the parity condition. Then **D(H) ∼ H/log H is equivalent to the symmetric case of the sharp admissible-set bound** on [−H,H], since |U|=2|T|−1_{0∈T}. The lower bound follows by taking squares of primes q in (3H/log H,H]. For p≤3H/log H the roots miss zero. Larger primes exceed the total number of signed roots for large H by the prime number theorem. The predicted upper bound follows from the full Erdős conjecture since 2H≥A(|U|). A fixed-factor improvement over this lower construction would disprove Erdős 1204(i).

For fixed r and every prime p>4r the corresponding square-set maximum, with the parity condition, has order H/(log H)^(2r−1). The lower bound follows by [pruning prime squares](reverse.md). For the upper bound use the [large-sieve denominator calculation](front.md) on roots in [1,H], deleting zero first. For each 4r<p≤H^(1/(10(2r−1))) there are at least 2r−1 forbidden roots. The product of local factors is ≫ᵣ(log H)^(2r−1) by Mertens. Under the normalized expansion the expected log of the selected squarefree modulus is at most (log H)/10+Oᵣ(1). At least half the weight therefore lies below √H for sufficiently large H. The large sieve gives the claimed order. At r=1 this argument loses the sharp constant. The all-odd-prime version has the same order by the preceding prime construction.

## How this can feed the other problems

A sharp bound for symmetric admissible sets would settle the leading constant in this square-set model. The Green 58 parameter method lets us test whether a more general set contains enough quadratic values for a root sieve to apply. Conversely the signed-root model is a control for proposed improvements to that sieve.

An arbitrary admissible set need not stay admissible after adjoining its negatives. For example, {0,2} is admissible while {−2,0,2} covers all classes modulo 3. The symmetric case alone does not close Erdős 1204(i). The one-class deficit also falls far short of the arbitrary fixed deficits needed in the infinite construction.
