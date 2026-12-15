# A consequence for primes in progressions beyond the square root

**Erdős 1204(i) remains open.** This is an informal conditional theorem and a direct counterexample test. It concerns actual omissions chosen by the investigator. The implication starts with the conjectured **upper** bound for admissible sets. It does not deduce that bound from prime distribution.

Let M(H) be the maximum cardinality of a subset of [1,H] missing at least one class at every prime. The claimed minimal diameter asymptotic in [part (i)](README.md) implies M(H)≤(1+o(1))H/log H. Indeed a fixed excess gives k with k log k≥(1+δ)H along a subsequence and diameter ≤H−1. The converse uses the standard prime construction, or the one below with both bands empty.

Fix 1/2<a<b<2/3. Put L=log H and

    D_H(J) = ∑_{p prime, log p/L ∈ J} ( H/(pL) − min_{c≠0 mod p} π(H;p,c) )₊ · L/H,

where π counts primes up to H in the specified class. Then

    limsup_H ( M(H)L/H − 1 )  ≫_{a,b}  (limsup_H D_H((a,b]))².            (1)

In particular a positive answer to 1204(i) forces D_H((a,b])→0. For each fixed δ>0 the primes in the band having **any** nonzero class with fewer than (1−δ)H/(pL) primes then have reciprocal sum o(1). A different class may be chosen at every prime. This controls lower deviations averaged over prime moduli in fixed exponent intervals. It gives neither a power of log saving nor a bound on the largest upper deviations.

## Adding the products that pay for the omissions

Take one fixed subinterval J=(u,v] of (a,b], of length h>0, with reflected interval I=[1−v,1−u). Use a letter for its exponent interval also to indicate the corresponding set of primes. Put

    A = ∫_I dt/t,     B = ∫_J dt/t,     y=H/L².

Form the disjoint union of the primes y<n≤H and the products n=rq≤H with r in I and q in J. Each product has a unique such ordering. The size of the prime part is (1+o(1))H/L, and the size of the product part is

    ( ∫_I dt/(t(1−t)) + o(1) ) H/L = (A+B+o(1)) H/L.                   (2)

In fact for each r we can count all primes q≤H/r and subtract those ≤H^u. The subtraction costs O(H/L²) in total by the prime number theorem. The upper endpoint H/r is at most H^v. Apply the prime number theorem uniformly at H/r and Mertens' theorem to the remaining sum. Endpoint conventions change none of these limits.

All primes ≤y outside the two bands already miss zero. For each p in J delete one nonzero class minimizing the number of **primes** in [1,H] in that class. By the prime number theorem the minimum is ≤π(H)/(p−1)≤(1+o(1))H/(pL) uniformly. Thus the loss from the prime part in units H/L is at most B−D_H(J)+o(1), by the union bound. The lemma below shows the cost in products is O_{a,b}(h²)+o(1) in the same units. This is where it matters that the classes could have been chosen adversarially for the products.

For p in I delete a least occupied class of the remaining pool. The cost is at most (1+A+B+o(1))(A+o(1))=A+O_{a,b}(h²)+o(1) by averaging. For every y<p≤H do the same. Here the sum of reciprocals is o(1). Larger primes automatically miss a class. We obtain

    M(H)L/H ≥ 1 + D_H(J) − C_{a,b} h² − o(1).                       (3)

The constant is independent of the fixed subinterval. Errors may depend on that interval and tend to zero with H. No simultaneous construction for different J is required.

Partition (a,b] into K equal bands, with K fixed. Apply (3) in whichever has the largest deficit at H, at least D_H((a,b])/K. Take limsups. If d=limsup D_H((a,b])>0, choose K at least 2C_{a,b}(b−a)²/d rounded up, and at least one. Since d≤log(b/a), K can be chosen O_{a,b}(1/d). The resulting excess is ≥d/(2K). For d=0 start with primes above y and delete one least occupied class at each modulus y<p≤H. This proves (1).

If part (i) holds, the qualitative limit D_H→0 extends to the closed exponent interval [1/2,2/3]. The end strips of width ε each cost O(ε)+o(1) by Mertens, so one can first use the result on the interior and then let ε tend to zero.

## Cost of a nonzero class among the products

For p in J and any c≠0 mod p the number of the products in (2) congruent to c satisfies

    # ≤ C_{a,b} (h + 1/L) H/(pL).                                     (4)

Summing over p in J proves the asserted cost since B≪_{a,b}h. We include the sieve details because ordinary equidistribution of primes in one fixed class would not suffice here.

Cover the ranges by dyadic boxes r∈[R,2R), q∈[Q,2Q), enlarging the region at its boundaries. Use only boxes meeting the two intervals and rq≤H. There are O(hL+1) choices of R and for each the sum of RQ over the Q's is O(H). There are O(L²) boxes altogether.

Count first **integer** pairs in a box with rq≡c mod p. For squarefree d coprime to p the count with d dividing rq is

    (p−1) RQ/p² · g(d) + O( 3^ω(d) √p log² H ),
    g(d) = ∏_{ℓ|d} (2/ℓ − 1/ℓ²).                                  (5)

At each ℓ|d expand the indicator as the sum for ℓ|r and ℓ|q minus the term where both hold. Every term now prescribes r=m r', q=n q' with m,n dividing d, and r'q'≡c/(mn) mod p. Both factors on the right of the division are units. The box for r',q' has lengths R/m,Q/n up to rounding. For intervals of length at most p the main term is their area times (p−1)/p² and the error is O(√p log² p). This follows by completing both interval indicators in additive characters and applying the Weil bound to the nonconstant Kloosterman sums. Each indicator has sum of absolute normalized Fourier coefficients O(log p) by the geometric sum. See [Shparlinski, Theorem 13 and (10)](https://arxiv.org/pdf/1103.2879#page=13). For longer intervals split each into full periods and one remainder. A full period paired with a partial one costs O(1) error by counting units. Full periods paired together give the main term exactly. Both the extra error and the effect of rounding are O(1+(R+Q)/p)≪√p since R,Q≪H^b and p≥H^a. This gives (5) uniformly in c.

Choose λ>0 so 2λ<1−3b/2 and λ<1−b. Sieve the product rq at primes below Z=H^λ. Both primes sought are larger than Z and p>Z. Use the [Selberg quadratic form, Lemma 3.3.2](https://kam.mff.cuni.cz/kamserie/clanky/2010/s968.pdf#page=58) with divisor cutoff Z. We give the squarefree denominator explicitly, before the weakening to a completely multiplicative sum in that source. Put h(d)=∏_{ℓ|d} g(ℓ)/(1−g(ℓ)) on squarefree integers and set

    G = ∑_{d<Z squarefree} h(d) ≫ (log Z)².

Indeed retain only ℓ≤Z^(1/10). Their full product of (1−g(ℓ))^−1 is ≫(log Z)² by Mertens. The normalized weights independently include ℓ with probability g(ℓ), giving expected log d at most (1/5+o(1))log Z. Markov retains a fixed fraction.

For clarity let λ_d be supported on squarefree d<Z and determined by ∑_{d:m|d} g(d)λ_d=μ(m)h(m)/G for squarefree m<Z, with μ the Möbius function. Inversion gives λ₁=1 and

    |λ_d| = [h(d)/(g(d)G)] ∑_{u<Z/d squarefree, (u,d)=1} h(u) ≤ 1,

since h(d)/g(d)=∑_{v|d}h(v) and all uv so formed are distinct and below Z. The square of ∑_{d|rq}λ_d majorizes the desired indicator on the integer pairs in the box. Its quadratic main factor ∑_{d,e}λ_d λ_e g(lcm(d,e)) equals ∑_m (∑_{d:m|d} g(d)λ_d)²/h(m)=1/G by expanding 1/g(gcd(d,e)). Thus (5) applies even though the box counts pairs with multiplicities and uses its continuous main term. The sieve error is bounded by summing 3^ω(d) times the errors in (5) over squarefree d≤Z². Since 9^ω(d)≪_ε d^ε for every ε>0 this is O(H^(2λ+o(1))√p). Even summed over all boxes it is o(H/(pL²)) by the choice of λ. The main terms cost O_{a,b}((hL+1)H/(pL²)), proving (4).

## A test even beyond the range of (4)

For any 1/2<a<b<1, partition (a,b] into K equal intervals J. For each such J let P_J consist of all primes ≤H together with the products in (2) for that J. Define D_H^*(J) by replacing π(H;p,c) in D_H(J) with the number of members of P_J in the class. The construction proving (3) works with D_H^*(J) in place of D_H(J) **without (4)**. Choose a nonzero class minimizing the combined cost at each p in J. Since |P_J|=(1+A+B+o(1))H/L and A+B≪_{a,b}h, even when this minimum exceeds H/(pL), the excess summed over the band costs O_{a,b}(h²)+o(1) in normalized units by averaging over the p−1 classes. The other costs are unchanged.

Consequently a positive answer implies

    limsup_H ∑_{J in the partition} D_H^*(J) ≪_{a,b} 1/K.

Here K is fixed when taking the limsup. To refute part (i) it would suffice to keep this limsup bounded below by a fixed positive number for arbitrarily large K. In this version the extra products depend on the band of the tested modulus. They cannot simply be discarded because they form a small part of the global pool. In an exceptional class they could supply most of its members.

## What would decide the question

A fixed positive limsup of D_H would disprove part (i). The full Elliott–Halberstam conjecture would instead imply D_H→0 in this range, by replacing H/(pL) with Li(H)/(p−1) at total cost o(1) and applying its maximal discrepancy bound. [Maynard's uniform residue class result](https://arxiv.org/abs/2006.08250) requires moduli with suitably sized divisors. It does not supply this conclusion for the prime moduli here. Even a proof of D_H→0 would leave other constructions open.

The [random shift test](sparse-shifts.md) explains why randomizing the classes on a sufficiently sparse set of primes cannot produce a fixed gain in expectation. Formula (3) instead selects classes using the actual prime counts. No persistent deficit has been established. A finite deficit or a shortage restricted to one dyadic band of moduli has too little weight to certify a counterexample this way.

Run `python3 -OB erdos1204/check_prime_deficit.py` for exact finite checks of the two bands, the deletion accounting and the modular counting formula. They do not certify the asymptotic estimates or the existence of a positive deficit.
