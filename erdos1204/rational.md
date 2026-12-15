# Common rational omitted classes

[Overlap test](kakeya.md#what-would-settle-part-i) · [Other periodic masks](periods.md) · [Erdős 1204(i)](README.md)

Fix 1/2<a<b<1 and ε>0. Take H large, H^a/2≤P≤H^b, and any subset of the primes in [P,2P). For a reduced rational s/t with t>0 choose the omitted class

    D_p = {1≤n≤H : tn ≡ s mod p}

at every selected p not dividing t. At selected primes dividing t the class may be arbitrary. Write

    λ = max(1, |s|/(tH)),       W = P/λ.

**Claim.** If λ t^(3/4)≤P H^(−ε), then uniformly in s,t and the selected primes,

    ∑_p |D_p| − |⋃_p D_p| ≪_{a,b,ε} H log log H / (log H)².

Thus even with a separate rational in every dyadic block these choices give o(H) savings altogether. The range includes t up to P^(4/3) H^(−4ε/3) when |s|≤tH. For integer centres it permits |s|≤HP H^(−ε) whenever the range is nonempty. This does not decide what happens for arbitrary choices of omitted classes.

## From coincidences to a thin strip

The hypothesis gives t≤P^(4/3) and W≥t^(3/4)H^ε. Only O(1) primes in the block divide t. Removing them from consideration costs O(H/P+1) in the claimed bound. If tn=s has an integer solution in the interval, remove that point from all the progressions at cost O(P) incidences. Both costs are negligible since P and H/P grow by fixed powers.

At every other point of multiplicity m≥2, the saving m−1 is at most the number of pairs. A pair of distinct primes p,q there satisfies

    tn−s=h p q,      0<|h|≤2λ tH/P²,      (h,t)=1.

The coprimality follows by reduction modulo each prime dividing t. There are O(λ tH/P²) possible nonzero integers h, even if the bound is below one. For each h we count pairs satisfying

    pq ≡ −s/h mod t,      1≤(s+h p q)/t≤H.

The congruence is vacuous when t=1. Each triple h,p,q determines at most one n.

The region in [P,2P)² cut out by the second condition is covered by O(λ) squares of side W. For λ≤2 this follows just by covering the box. Otherwise |h|≥λ tH/(8P²) for a nonempty region, since |s|−tH≥|s|/2. Thus pq ranges over an interval of length at most 8P²/λ. Splitting the p range into intervals of length W leaves q in an interval of length O(W) on each piece. Indeed for any two points in the piece,

    P |q−q'| ≤ |pq−p'q'| + q' |p'−p| ≤ 10 P W.

We may enlarge the squares at the edges and choose their coordinate intervals positive.

## Rectangle estimate at composite moduli

For real intervals of lengths U,V≤W and any unit c modulo t, the number of positive integer pairs x,y in the intervals satisfying xy≡c mod t is

    φ(t) UV/t² + O(H^o(1) (√t + 1 + W/t)),                       (1)

where the intervals are inside the positive real axis. The same holds with no congruence for t=1 by simple rounding.

For t>1 use the complete Kloosterman bound in [Shparlinski, equations (1)–(2), p. 3](https://arxiv.org/pdf/1103.2879#page=3), citing Iwaniec and Kowalski, *Analytic Number Theory*, Corollary 11.12. For frequencies r,s′ the absolute complete sum over xy≡c is at most

    H^o(1) √t √gcd(r,s′,t).

Multiplying one coordinate by a unit reduces the estimate to c=1. Here t has polynomial size in H. First use intervals with fewer than t integers each. The normalized Fourier coefficients of each interval are bounded by 1 at zero and O(1/|r|) for 0<|r|≤t/2. The zero pair gives φ(t)/t² times the product of integer counts. In the remaining sum bound √gcd(r,s′,t) by the sum of √d over d dividing t,r,s′. At multiples of d the total absolute mass of the nonzero coefficients of either interval is O(log(2t)/d). Since the origin was excluded, the summed error divided by H^o(1)√t is

    ≪ ∑_{d|t} √d (log(2t)/d + log²(2t)/d²) = H^o(1).

For longer intervals split their integer points into full periods and a remainder. A pair of full periods gives the main term exactly. A full period paired with a remainder counts units in the latter, with error O(τ(t)) by inclusion-exclusion. There are O(1+W/t) such pairs of pieces. Replacing integer counts by the original lengths costs O((1+W)/t). This proves (1).

## Two prime factors

Fix a covering square and a unit class c. Put X=W² φ(t)/t². To sieve the product xy in this square consider squarefree d coprime to 2t. At each prime l|d expand the indicator for l|xy as the sum for l|x and l|y minus the term where both hold. Each of the 3^ω(d) terms prescribes u|x,v|y with u,v|d. Apply (1) on dividing by u,v, with reduced class c/(uv). Thus the count with d|xy equals

    X ∏_{l|d}(2/l−1/l²) + O(3^ω(d) H^o(1) (√t + 1 + W/t)).

Take a Selberg divisor cutoff Z=H^δ with 0<2δ<ε and δ<a. The desired primes exceed Z. Use the [squarefree Selberg upper bound](periods.md#two-counting-facts), taking the multiset of products xy in this square, excluding sieve primes dividing 2t, and using the continuous main scale X with its error also at d=1. The [square expansion](prime-deficit.md#cost-of-a-nonzero-class-among-the-products) gives a main term at most

    ≪_δ X (t/φ(t))² / (log H)².

Indeed, as in [the periodic-mask sieve](periods.md#two-counting-facts), retain in its denominator primes below Z^(1/10) not dividing 2t. The full Euler product is ≫(log Z)² (φ(t)/t)² by Mertens, and under the normalized weights the expected log divisor is at most (1/5+o(1))log Z. Markov keeps a fixed fraction of this weight below Z.

The error costs at most

    H^(2δ+o(1)) (√t + 1 + W/t)

by summing the preceding errors with multiplier 3^ω(d) up to Z². Compared to W²/t the terms in parentheses have ratios at most H^(−2ε), H^(−2ε) and H^(−ε) respectively, by W≥t^(3/4)H^ε. This leaves a fixed power saving. Thus the prime pairs per square are

    ≪_{a,ε} W²/(φ(t) (log H)²).

Multiplying by O(λ) squares and O(λ tH/P²) cofactors h, and using λW=P, gives O(H(t/φ(t))/(log H)²). The usual bound t/φ(t)≪log log H for t of polynomial size follows by splitting the prime divisors at log H and using Mertens. This proves the claim.

## Scope of the restriction

A bound on the denominator alone cannot constrain general masks. In fact the Chinese remainder theorem can realize every block of independently assigned classes by an integer centre s. Its conventional representative can be as large as the product of the prime steps. In that representation it is the restriction on |s| that fails. The following extension handles different centers under a stronger size restriction.

## Several small rational centers in the same block

For a second reduced fraction u/v, v>0, write μ=max(1,|u|/(vH)). Suppose s/t≠u/v and

    (λt)(μv) ≤ (P²/H) H^(−ε).                                     (2)

Ignore prime steps dividing their assigned denominator, and points where either linear form tn−s,vn−u vanishes. The number of common hits from pairs of primes assigned to these two centers, with multiplicity, is

    ≪_{a,b,ε} H (log log H)^3 / (log H)².                            (3)

To see this, write

    tn−s=ip,     vn−u=jq,     D=sv−ut≠0.

Then 0<|i|≤2λtH/P, 0<|j|≤2μvH/P, and g=gcd(i,j) divides D. There are O(H^(1−ε)) index pairs by (2). For fixed i,j, impose the real interval conditions n∈[1,H] and p,q∈[P,2P), with p=(tn−s)/i and q=(vn−u)/j. Write L_ij for the length of the resulting interval. Since (i,t)=(j,v)=1 for any solution, n lies in a single class modulo lcm(|i|,|j|) if the congruences are compatible. The two prime candidates are integral linear forms on this progression. For each prime l not dividing 2tvijD, each form has one zero class, and the two zeros are different.

Use the [squarefree Selberg bound](periods.md#two-counting-facts) with local density 2/l, omitted primes dividing 2tvijD, and cutoff H^δ, 0<2δ<ε, δ<a. Counting the allowed parameter interval in each of the 2^ω(d) classes for squarefree d gives error O(2^ω(d)). Thus the count is at most

    ≪ (g L_ij/|ij|) (log log H)²/(log H)² + H^(2δ+o(1)).

The total error is negligible. To sum the first term integrate over n. At each n the absolute values |i| lie in [|tn−s|/(2P),|tn−s|/P] with |i| positive. The analogous interval holds for j. The sum of 1/|i| over signed multiples of d there is O(1/d) even if only one multiple fits. Majorizing g by the sum of d over divisors d of D dividing both i and j gives

    ∑ g L_ij/|ij| ≪ H ∑_{d|D} 1/d ≪ H log log H,

where only pairs with g dividing D enter and D has polynomial size. This proves (3).

In particular suppose each prime takes its class arbitrarily from a list of at most (log H)^(.5−η) reduced fractions for a fixed 0<η<.5, each satisfying

    max(t, |s|/H) ≤ (P/√H) H^(−ε).

The fractions may differ between blocks. Each fraction satisfies the single-center condition after shrinking ε and each pair satisfies (2). Each denominator has O(1) prime divisors in the block. Removing these steps costs O((H/P+1)(log H)^(.5−η)), and removing the possible integer centers from all classes costs O(P (log H)^(.5−η)). Both are negligible. Sum the individual bounds and (3) over the list. The total savings per block are o(H/log H), so summing over O(log H) blocks still gives o(H). The endpoint restrictions in the overlap test only decrease the counts.

## Correlating separate exponent bands through a common cofactor

An alternative to the dyadic overlap construction is to try to force first-order savings between **different** exponent ranges. Can we achieve this by taking two integer centers whose difference has many divisors, so the cofactor indices in the two progressions share large common factors? For centers of size O(H) the answer is no.

Take P,Q independently in [H^a/2,H^b] and distinct integers X,Y of absolute value ≤C H with fixed C. Count n in [1,H] together with primes p∈[P,2P), q∈[Q,2Q) satisfying

    n≡X mod p,     n≡Y mod q.

The count is O_{a,b,C}(H/(log H)²) **uniformly** in D=Y−X≠0. In particular two exponent intervals of width h inside [a,b] contribute at most O((h+1/log H)² H) after summing over the two lists of dyadic blocks. The centers can even vary by block pair. A bounded list per block gives the same order. For identical integer centers and distinct primes, only the center itself can occur since pq≫H^(2a), so remove those point incidences before counting savings. This rules out a first-order gain as h decreases. It leaves open a second-order comparison for fixed h.

### Why engineering the common factors does not help

Remove primes dividing D at cost O(H^(1−a)+1) distinct points per such prime if counting one side only. For the stated **triple** count, at each such point other than Y there are at most O(1) possible q since q divides n−Y. At Y itself there are O(Q) choices. Treat p and q symmetrically. Since D has O(1) prime divisors in the tested ranges, the total removed is O(H^(1−a)+H^b), negligible. This also disposes of n=X,Y and p=q.

Write

    n−X=i p,    n−Y=j q,    g=gcd(i,j),    r=i/g,    s=j/g,    d=D/g.

Then g divides D and rp−sq=d. Since r,s are coprime and p,q do not divide D, gcd(rs,d)=1. For fixed i,j the real interval where n∈[1,H] and the two prime candidates are in their size ranges has length L_ij. The integer congruences for n give one progression of step |ij|/g. As above, both candidates are linear forms on this progression with two distinct roots modulo primes not dividing 2rsd, one root each. Applying the same upper sieve with cutoff H^ξ for 0<2ξ<2a−1 gives

    ≪ (g L_ij/|ij|) F(r) F(s) F(d)/(log H)² + H^(2ξ+o(1)),
    F(t)=|t|/φ(|t|).

Here we keep the dependence on the excluded primes more precisely. For primes dividing rs, exactly **one** root remains, since the two forms have slopes of magnitudes |s| and |r| with no common factor and the constant form modulo the prime is nonzero by gcd(rs,d)=1. At a prime dividing d the two roots coincide, again leaving one. Thus the local density is 1/l instead of 2/l at odd primes l dividing rsd. In the Selberg denominator the unrestricted product is reduced there by a factor (l−2)/(l−1) compared with the two-root product. This is (1−1/l)(1−1/(l−1)²), so the extra loss over F is bounded by an absolute constant after multiplication. Omit 2 throughout. The same expected-log argument and squarefree remainder bound as above apply. There are O(H^(2−2a)) index pairs, so the sum of errors is negligible.

Integrate the main terms over n. For fixed g the factor before the logarithms at each n is bounded by

    F(d)/g · ∑_{r} F(r)/|r| · ∑_{s} F(s)/|s|,

where r,s are nonzero, coprime to d, and their absolute values lie respectively between R and 2R and between S and 2S, with R=|n−X|/(2gP), S=|n−Y|/(2gQ). In this bound we dropped the mutual coprimality constraint on r,s after sieving. Crude bounds for the two sums are O(log log H). Take 0<η<(1−b)/3. The terms g>H^η cost o(1) in this integrand by the divisor bound on D. The two intervals |n−X|≤H^(1−η) or |n−Y|≤H^(1−η) contribute o(H) to the integral by the same crude bounds.

Elsewhere for g≤H^η we have R,S≫H^(1−b−2η). For all positive R in that range,

    ∑_{R≤r≤2R, gcd(r,d)=1} F(r) ≪ R φ(|d|)/|d| + H^o(1).

Indeed expand F(r)=∑_{l|r} μ²(l)/φ(l), then count multiples with gcd(r,d)=1 for each l coprime to d. The main term uses ∑ 1/(l φ(l))<∞ and the error is O(τ(|d|) ∑_{l≤2R} 1/φ(l))=H^o(1). The same applies to s. Thus each reciprocal sum is O(1/F(d)). The remaining factor sums exactly to

    ∑_{g | |D|} 1/(g F(D/g)) = (1/|D|) ∑_{d | |D|} φ(d) = 1.

This proves the uniform estimate. The finite [cofactor checks](../tests/test_prime_controls.py) verify the congruences, root counts and the exact cancellation. For unrestricted assignments the centers need not be small or chosen from a bounded list.
