# Isolated dense prefixes with the wrong rank labels

[Green 47](README.md) remains open. Half occupancy on **all** sufficiently large primes is essential to the question. Here is an obstruction to recovering the [rank test](rank-labels.md) from anchors, all power-sized primes and a small loss in the weighted count of prime factors. The construction violates half occupancy at infinitely many primes. We quantify that failure below.

A dense scale X means |A∩[0,X]|≥√X/(log X)^100. Half occupancy at an odd prime p means at most (p+1)/2 occupied residues.

## One block with prescribed old points

Write L=log N. Let U be any set of K integers in [0,N/4], where

    250 ≤ K ≤ log L.

No compatibility among these anchors is needed. Define the open interval

    B(N,K) = ( exp(L^(40/K)), exp(L^(1−40/K)) ).

For large N one can adjoin a block V of integers h+t², with N/3≤h≤N/2 and 1≤t≤√N/2, having these properties uniformly in U.

* |V|≥√N/L^91. At each odd prime outside B(N,K) where U obeys half occupancy, U∪V also obeys it.
* The successful pair probability in [the rank test](rank-labels.md#criterion), on U∪V at N, is o(1).
* In the smaller interval J=(exp(L^.17),exp(L^.83)] inside B(N,K), the odd primes where U∪V violates half occupancy have reciprocal sum at least .05 log L.

The last property is included to distinguish actual violations from primes at which no constraint was imposed.

### Choosing the translate

Let D be the product of primes through 10K. Choose h uniformly among integers in [N/3,N/2] congruent to a fixed anchor modulo D. Use only positive t divisible by D. At primes dividing D this cannot add an occupied residue. By the prime number theorem log D≤10 log L+o(log L) uniformly, since K≤log L.

For each prime p>10K let j_p be the number of **distinct** anchor residues outside the full image h+𝔽_p². For any modulus d coprime to D the distribution of h modulo d differs from uniform in total variation by O(dD/N), by counting consecutive indices. Hence for 10K<p≤2√N,

    E j_p ≤ K/2 + O(KpD/N).

For uniform h modulo p each fixed residue lies outside with probability (p−1)/(2p). Distinct anchors can only reduce the count if they coincide modulo p.

We can require

    ∑_{p in J} 2j_p/p ≥ .65 K log L.                              (2)

Indeed, primes dividing some nonzero anchor difference cost reciprocal sum O(K² L exp(−L^.17))=o(1) in J, by counting prime factors. The other primes have K distinct anchor residues. Mertens' formula gives ∑_{p in J}1/p=.66 log L+o(1). Thus the expected left side of (2) is (.66+o(1))K log L. Its variance is o(K²). The diagonal costs O(K²∑_{p in J}1/p²). For distinct p,q the covariance of j_p,j_q is O(K²pqD/N) by comparison with independent uniform residues modulo pq. After weighting, the off-diagonal cost is O(K² D exp(2L^.83)/N). In particular (2) holds with probability 1−o(1).

### Preserving the tested primes

Let E consist of the primes 10K<p≤2√N outside B(N,K). Its reciprocal sum satisfies

    K ∑_{p in E} 1/p ≤ 80 log L + o(log L).

For the lower interval use Mertens between 10K and exp(L^(40/K)) when nonempty. The main term is at most (40/K) log L. For the upper interval subtract log log(exp(L^(1−40/K))) from log log(2√N). The error before multiplication by K is O(1/log(10K)) by the usual Mertens bound, so its contribution is o(log L) uniformly, including bounded K.

The nonnegative cost ∑_{p in E}2j_p/p has expectation ≤80 log L+o(log L), since the error in the expectation contributes O(KD/√N). Conditioning on (2) increases this upper bound by at most a factor 1+o(1). Fix h satisfying (2) and with cost at most 80 log L+o(log L).

At each p in E independently omit j_p image residues uniformly from those not occupied by anchors. There are at least (p+1)/2−K eligible residues, so this is possible. Retain t if h+t² avoids every omission. The combined occupancy is at most (p+1)/2. For each t the logarithm of its survival probability is at least

    ∑_{p in E} log(1−j_p/((p+1)/2−K))
       ≥ −∑_{p in E} 2j_p/p − O(∑_{p>10K} K²/p²)
       ≥ −80 log L − o(log L).

The error is O(K/log K)=o(log L) by the prime counting bound, uniformly in the indicated range. There are ⌊√N/(2D)⌋ candidates. The expected number retained is at least √N/L^(90+o(1)), so some choice gives the claimed size. All primes above 2√N obey the occupancy bound by cardinality alone.

### Many primes actually fail

Suppose the failed primes in J have reciprocal sum less than .05 log L. For each remaining prime p in J, at least j_p image residues are absent because the anchors already occupy j_p outside residues. This forbids at least f_p=max(0,2j_p−1) root residues, since only the vertex has one preimage. Choose exactly f_p such residues. By (2) their total weight W satisfies

    W = ∑ f_p/p ≥ (.65K−.10K−.66−o(1)) log L ≥ 130 log L,
    W ≤ 2(log L)².

Here only the good primes of J enter W. Count t in the whole interval [1,√N/2] by inclusion-exclusion truncated at the least even R≥100(log L)². Each tuple of i primes has rounding error at most (2K)^i by the Chinese remainder theorem. As in [the exception sieve](transfer.md#2-bounding-fixed-exceptions-uniformly-for-moving-centers), the count is bounded by

    √N (exp(−W) + ∑_{i>R} W^i/i!) + (R+1)(2K exp(L^.83))^R.

The series tail is at most 2(exp(1)W/(R+1))^(R+1), and the last term is N^o(1). This is o(√N/L^91), contradicting the retained count. No zero estimate for Dirichlet characters is needed.

## Why the rank score vanishes

Put m=|U∪V| and keep the original ranks in that union when labeling V. Pairs touching U have proportion O(K/m)=o(1). The set V itself obeys half occupancy at every odd prime, since it lies in one translated square image. Thus if a fixed positive proportion of pairs succeeded, the [rank-label curve argument](rank-labels.md#a-positive-proportion-forces-one-quadratic-at-this-scale) applied on V would give a rational quadratic x=Q(y) of polynomial height containing ≫m labeled points. This uses only the finite spacing and progression bounds on V. The ranks of points of V are consecutive after the first K, so the number with 1+ord₂(i)>C is still at most m/2^C. Three selected indices separated by ≫m inside a common bounded multiplier group have x-gaps ≫m² by spacing on V. Consequently [the same interpolation](rank-labels.md#why-the-vertex-stays-small) puts the vertex value of Q within O(L^700) of zero.

But any rational quadratic Q of polynomial height with vertex value different from h has only N^o(1) distinct outputs h+t² in this range on integer inputs of polynomial size. Indeed completing the square gives

    k(h+t²)−b=e r²,     (kt)²−ke r²=k(b−kh)≠0,

where b/k is the reduced vertex and e is signed squarefree. The parameters and variables have polynomial height. Absorb the square part of ke into r and use the [uniform integer norm bound](affine.md#1-actual-prime-squares-arbitrary-distinct-affine-maps), with the split case covered by ordinary divisors. This contradicts h≥N/3. All estimates hold along any proposed sequence of positive success probabilities, proving uniform decay.

## Gluing the blocks

Start with 250 distinct nonnegative squares. At stage j use **every** old point as U_j and take N_j arbitrarily large subject to the hypotheses, with log log N_j≥|U_j|² and N_j/4>N_{j−1} (take N₀=0). We may also put the lower endpoint of B_j=B(N_j,|U_j|) above N_{j−1}², because U_j is fixed before choosing N_j. Adjoin V_j as above. Later blocks lie beyond N_j. Let A be the union.

At each odd prime outside the union of all B_j, induction preserves half occupancy, and excess in the infinite set would have a finite witness. Primes in earlier bad bands need not be repaired. At each peak N_j the count is at least √N_j/(log N_j)^91, and the rank score tends to zero. No fixed rational quadratic contains a cofinite subset, by the same norm bound applied to its intersection with each late block. Integer arguments giving outputs through N_j are automatically of size O_Q(√N_j) for a fixed quadratic.

In fact the score tends to zero along **all** dense scales X of A. Let j be the last block begun by X. Then X≥N_j/3 and the prefix has at most √N_j points for large j. Density gives X≤N_j(log X)^200. In particular X≤N_j² for large j, by monotonicity of √X/(log X)^100. Only a negligible fraction are old anchors. The same argument on the present portion of V_j at scale X applies, since its translate h≥N_j/3 still dominates (log X)^700 and has polynomial height in X.

Write L_j=log N_j and K_j=|U_j|. At every such dense X, the next omitted band starts above N_j²≥X. All odd primes through X where even the final A fails therefore lie below exp(L_j^(1−40/K_j)). This is X^o(1) since log L_j/K_j≥K_j tends to infinity. Their total weight ∑(log p)/p is o(log X) by weighted Mertens. In contrast the actual failed primes already in the current middle interval, which ends below N_j/3, have reciprocal sum at least .05 log L_j, which is (.05+o(1)) log log X. These failures persist forever. The example leaves precisely the need to exploit half occupancy inside the omitted subpower ranges as well. It does not disprove Green 47.

## Prescribing primes and testing local symmetry

Here is a stronger version of the construction. For **any** prescribed set of odd primes R with

    liminf_{X→∞} (∑_{p≤X, p∈R} 1/p) / log log X = 0,

one can require the final set A to obey half occupancy at every prime in R. Moreover, fix any countable list of exponents 0<β<1 before beginning. At every sufficiently large dense scale X, for each fixed β in that list and each fixed 0<c<C, the final set can obey half occupancy throughout

    exp(c (log X)^β) ≤ p ≤ exp(C (log X)^β).                       (3)

The threshold may depend on β,c,C. One can include all rational β in (0,1). On the other hand, the actual prime failures can have reciprocal mass **(1−o(1)) log log X** through every large dense X. Thus this statement concerns a weaker problem than Green 47.

### Making the extra choices

At step j take K=|U_j| and take N=N_j so large that the hypotheses in the gluing argument hold and log L≥j⁴ K². Keep K fixed while taking N through a subsequence witnessing the liminf for R. Require

    ∑_{p≤N, p∈R} 1/p ≤ log L/((j+1000)K).

For the first j exponents β in the list, include all primes in

    exp(L^β/j) ≤ p ≤ exp(j L^β).

Take N still larger so that all these intervals lie above N_{j−1}² and below 2√N. By Mertens their combined reciprocal mass is O(j log(2j)), counting overlaps repeatedly. Enlarge E by these primes and by R through 2√N, in each case using only p>10K. Primes at most 10K and above 2√N are already handled. The extra cost in log survival is at most

    O(log L/j + K j log(2j)) = o(log L).

Indeed R adds at most 2 log L/(j+1000) to the linear cost, and the quadratic error over all primes is already included. At each fixed stage choose N large enough to make the cost of the extra intervals and the remaining error together smaller than .1 log L. This leaves the original exponent 91 available.

The induction at primes of R starts with squares, so these primes remain good. At the additional intervals no earlier block is large enough to violate half occupancy, and future omitted bands start above these primes. Since N/3≤X≤N² at every dense scale associated with this stage, each fixed interval (3) eventually lies inside its enlarged stage interval. This proves both assertions about the selected primes.

### How many primes actually fail?

For all sufficiently large stages we make a stronger choice of h. Use the middle interval

    J* = (exp(L^(1/√K)), exp(L^(1−1/√K))].

Its reciprocal weight is (1−o(1)) log L as K tends to infinity. As before, primes dividing a difference between two anchors cost o(1) reciprocal weight there. At every other p in J*, for uniform h mod p, put χ equal to the quadratic character with χ(0)=0. Then

    K−2j_p = ∑_{u∈U} χ(u−h) + #{u∈U : u≡h mod p}.

The second summand is at most one. The mean square of the first sum is at most K, since distinct translates have correlation −1/p. This follows by summing χ((u−h)/(v−h)) away from h=v. Consequently the probability of j_p<K/4 is O(1/K). Our actual h in the prescribed progression adds O(pD/N) to the probability. The expected reciprocal weight of primes in J* with j_p<K/4 is o(log L). By Markov we can impose that the weight itself be o(log L) with probability 1−o(1). This and condition (2) can therefore both be imposed before choosing h by its expected survival cost.

If a fixed positive proportion of log L were carried by good primes in J*, discard the exceptional j_p<K/4. At each remaining good prime at least ⌊K/3⌋ root residues are absent. The total weight W of these exclusions is eventually above 130 log L and at most 2(log L)². Apply the preceding even-order truncation of order O((log L)²). Its rounding error is still N^o(1) since

    (log L)² L^(−1/√K) = o(1)

by log L≥K². This contradicts the block size. Thus good primes in J* cost o(log L) reciprocal mass, and failed primes cost (1−o(1)) log L. The interval lies below N/3 for large j, so the conclusion holds with X at every associated dense scale, counting failures of the final set.

### What the local dilation test sees

This example also tests the other team's [short list of square multipliers](https://github.com/mikec-ai/math-research/blob/b5d4ece/peer-notes/green47-58-astra7/coord-short.md). Take β=5/8 in the list. Write P=exp((log X)^β) at any sufficiently large dense scale X. For all but o(P/log P) primes in [P,2P] the empirical distribution of the full prefix modulo p has total variation distance o(1) from the law of h+u² with u uniform mod p. In particular the defect there tends to zero **simultaneously for every nonzero square multiplier** with the corresponding shift. The global rank test still fails.

Indeed take the actual root set T of the portion of V_j present at X. It has size M≫√X/(log X)^100 and lies in [1,√X]. For its residue probabilities ν_p the [ordinary additive large sieve](../green58/h3.md) and Parseval give

    ∑_{P≤p≤2P} p∑_z |ν_p(z)−1/p|²
        ≪ (√X+P²)/M ≪ (log X)^100.

Cauchy and Markov give the claimed total variation statement for T since P grows faster than any power of log X. Passing to h+u² cannot increase the distance. Old points have total mass o(1). The reference law is invariant under x↦d²x+(1−d²)h for every nonzero d mod p. The triangle inequality proves the defect bound, also for squared Hellinger distance since it is bounded by total variation.

There is no contradiction with the other team's implication. Their assumption of eventual half occupancy includes the omitted primes. The example shows that a successful local test at the indicated scale, even at every dense prefix, cannot by itself replace the use of those other primes when fixing one quadratic for the whole set.

### What the sparse pair test sees

The other team's [approximate pair test](https://github.com/mikec-ai/math-research/blob/1284090/peer-notes/green47-58-astra7/coord-sparse.md) asks for a fraction X^−.01 of ordered pairs x≠z with some prime p>X^.40 dividing x−z and

    |σ√(cx)−σ′√(dz)−jp| ≤ X^.02,

for positive integers c,d≤log X, signs σ,σ′ and a nonzero integer j. Their [shift calculation](https://github.com/mikec-ai/math-research/blob/6d80e90/peer-notes/green47-58-astra7/coord-origin.md) rules out prescribed origins by averaging over translates at one scale. Here the zero-origin test fails at **every** large dense scale of one fixed set. The following direct argument works for every translate h in the construction, even when the old points constrain its choice.

Pairs involving old points number at most X^(.5+o(1)). Otherwise x=h+t², z=h+s². Give s the sign making s=t+kp with k a nonzero integer. At p of size P, there are O(√X/P) possible k and O(√(X log X)/P) possible j. Since X^.4≤P≤2√X, summing over dyadic ranges gives at most X^(.6+o(1)) tuples of p,k,j,c,d,σ,σ′.

For each tuple take t real on the interval where |t|,|s|≤√X and set

    f(t)=σ√c √(h+t²),   r(t)=σ′√d √(h+s²),   g=f−r.

A direct calculation gives

    |f′g″−f″g′| = √(cd) h |kp| (h+t²+ts+s²) / ((h+t²)(h+s²))^(3/2)
                ≥ X^(−.60−o(1)),

since X/(3(log X)^200)≤h≤X. We have |f′|≤X^o(1), |f″|≤X^(−.5+o(1)). On |g′|<X^−.29 this forces |g″|≥X^(−.60−o(1)). The derivative g′ has at most three monotone pieces, since g″=0 requires

    c^(1/3)(h+s²) = d^(1/3)(h+t²),

a nonidentity of degree at most two. On each piece the small-derivative region therefore has length at most X^(.31+o(1)). On either side of that region |g′|≥X^−.29 with fixed sign, so the portion where |g−jp|≤X^.02 has length O(X^.31). Counting integer t gives at most X^(.91+o(1)) pairs overall. This is too few, as the squared prefix size is X^(1−o(1)).

### What changes with a freely chosen origin

In contrast, the [factor test](https://github.com/mikec-ai/math-research/blob/061f108/peer-notes/green47-58-astra7/coord-retro.md) succeeds and identifies the moving vertex. Fix a positive integer c≤log X. The test uses integers a,b with

    ab=c(x−z),   p|a for some prime p>X^.40,
    X^.49 ≤ |a+b|, |a−b| ≤ X^.51,

and looks for a single interval of length X^.505 containing a possible D=(a+b)²−4cx for at least X^−.01 times the squared prefix size in distinct ordered pairs. For c=1, take a=t−s and b=t+s on positive roots. Discard roots below X^.49, a negligible fraction. Cauchy's inequality on root residues for X^.40<p≤X^.45, summed with weights log p as in the [rank test](rank-labels.md#a-quadratic-gives-successful-pairs), gives a positive fraction with the required prime. All have D=−4h.

Conversely, for **each** such interval and c, at most X^(.9725+o(1)) pairs can put a D in it other than −4ch. Again discard pairs involving old points at negligible cost. Choose the sign of s so p divides u=t−s and put v=t+s. As b=cuv/a, one has the identity

    D+4ch = (a²−cu²)(1−cv²/a²).

There are O(√X) nonzero u, each with O(1) eligible primes. For each p there are O(X^.11) possibilities for a since |a|≤X^.51. For a nonzero D+4ch, the nonzero integer a²−cu² has magnitude at least p² because both a and u are multiples of p. Thus v² lies in an interval of length at most

    X^.505 a²/(c p²) ≤ X^.725.

This allows O(X^.3625) integer v, and u,v determine x,z. The product of the counts gives the assertion. As .9725<1−.01, every successful interval must contain −4ch itself. In fact a successful c must be a square. If a²≠cu² and D=−4ch, then a²=cv², which also forces c square.

The distinction matters for transferring the test. The freely chosen origin detects the present block even when there is no quadratic for the infinite set. A proof on the original problem can still use this detection, provided it uses the full prime hypothesis to stabilize the vertex. The construction breaks that hypothesis. The [finite checks](../tests/test_prime_controls.py) test the algebra and the deletion counts, not the asymptotic existence statement.
