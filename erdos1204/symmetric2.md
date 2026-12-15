# A 1.80 upper bound for symmetric admissible sets

**Draft theorem.** A reflection-symmetric admissible set X in H consecutive integers has size ≤(1.80+o(1))H/log H. The result is restricted to symmetry. [Granville’s historical conditional argument](granville.md) concerns general sets. No priority claim or Lean verification.

The [1.90 argument](gap.md) provides the setup. Two changes are important. The smallest prime factor leaves a rough cofactor, which can be counted directly in the range where three factors barely fit. Also, a weighted second moment forces the omission of a positive proportion of the primes themselves. This uses the paired missing residues even where the large sieve alone is weak.

## Setup

Translate the integral reflection centre to zero, using the common parity, and take the positive half R ⊂ [1,Y], Y=⌊H/2⌋. Ignore a possible zero. Put L=log Y. For odd primes p≤√Y dividing at least one r∈R write

    p∈E,   u_p=(log p)/L,   h_p=1−2u_p,   μ_p=1/(p−1),
    W=∑_E μ_p,   T=∑_E μ_p h_p,   D=∑_E μ_p h_p².

Every such p misses a pair of opposite nonzero classes on R. The [weighted large sieve](../green58/primes58.md) gives |R|≤(2+o(1))(Y/L)/(1+T+o(1)), since 1/(p−2)≥μ_p. Changing its cutoff to √Y and weights to h_p costs o(1) by Mertens. Hence assume T<1/9. Then W≤0.512 for large Y. Indeed the minimum weighted cost for mass w=0.512 is at least w+exp(−w)−1+o(1)>1/9, by comparing to the top segment u∈[exp(−w)/2,1/2] as in the 1.90 proof.

Fix a≥0, x=Y/2^a. Count odd n with 2^a n∈R in units x/log x. The term n=1 is negligible. All errors below may depend on this fixed a.

## Loss among prime n

Take P=E∩[3,√x/(log x)^B] with B sufficiently large for [Bombieri–Vinogradov in prime-counting form](https://pub.math.leidenuniv.nl/~evertsejh/Chapter%2011.pdf#page=11) with error O(x/log³ x). Restriction to P changes each of W,T,D by o(1). For each p∈P take a missed pair on R and divide it modulo p by 2^a. For primes q≤x let Z(q) be the sum of h_p for which q hits that pair. Any q with Z(q)>0 is forbidden. Write ⟨·⟩ for summation over these primes normalized by x/log x. The theorem gives

    ⟨Z⟩=2T+o(1),     diagonal of ⟨Z²⟩=2D+o(1).

For distinct p,r∈P, a simultaneous hit selects four reduced classes modulo pr. The [Brun–Titchmarsh inequality](https://math.dartmouth.edu/~carlp/aks0328.pdf#page=30) bounds their normalized count by

    8 μ_p μ_r log x/log(x/(pr))
      ≤ (1+o(1)) 16 μ_p μ_r/(h_p+h_r).

The error is uniform since log(x/(pr))≥2B log log x and log Y−log x=O_a(1). Expand the off-diagonal over ordered pairs, then enlarge by positivity to all pairs in E, taking 0/0 as zero. For h,k∈[0,1],

    16hk/(h+k) = 4(h+k)−4(h−k)²/(h+k) ≤ 4(h+k)−2(h−k)².

Consequently

    ⟨Z²⟩ ≤ (2−4W)D + 8WT + 4T² + o(1) ≤ (8·0.512+4/9)T + o(1).

For W≤1/2 use D≤T and otherwise drop the nonpositive D term. Since 1_{Z>0}≥2bZ−b²Z² with b=2/(8·0.512+4/9), the omitted mass is at least 0.88T+o(1). Thus prime n cost at most 1−0.88T+o(1).

## Composite n

Assign each composite n to its least prime divisor p∈E. The total normalized cost is at most ∑_E μ_p F(u_p)+o(1), where

    F(u) = 2/(1−u)                              for u≤1/4,
           (1+log((1−2u)/u))/(1−u)              for 1/4<u≤1/3,
           1/(1−u)                              for 1/3<u≤1/2.

For u≤1/4 the cofactors n/p≤x/p are odd and admissible away from p. The large sieve with Q=√(x/p)/log(x/p) gives ≤(2+o(1)) x/((p−1)log(x/p)) by the coprime harmonic bound. The error is uniform since x/p≥Y^(3/4)/2^a. For u>1/4 write n=pq or n=pqr with p≤q≤r all prime. The prime cofactor costs at most (1+o(1))/(p(1−u)) by the prime number theorem. A triple requires u≤1/3. Sum π(x/(pq)) over p≤q≤√(Y/p), including equality. Since x/(pq)≥Y^(1/3)/2^a, the prime number theorem and partial summation give the additional cost at most

    (1/p)(∫_{u}^{(1−u)/2} dv/(v(1−u−v)) + o(1))
       = (1/p)(log((1−2u)/u)/(1−u) + o(1)).

Uniformity follows from Mertens on [Y^(1/4),√Y] and uniformly bounded integrands 1/(1−u−v) and derivatives there for u≤1/3. All per-prime errors sum to o(1) since W is bounded.

## Numerical certificate and parity

For λ=4.8 the positive part of F(u)−λ(1−2u) vanishes through 1/5. By Mertens,

    ∑_E μ_p F(u_p) ≤ λT + ∫_{1/5}^{1/2} (F(u)−λ(1−2u))_+ du/u + o(1).

The integral is below 0.363. [Exact rational check](check_moment.py) uses 1/1200 intervals, bounding each numerator at the left endpoint of its branch and each reciprocal 1/(1−u) at the right. For 1≤z≤2 set t=(z−1)/(z+1) and bound log z by 2(t+t³/3+t⁵/(5(1−t²))) via the power series. The script also verifies the two decimal threshold inequalities. Run with Python 3 and the -OB flags.

The total at fixed a is therefore ≤1+0.363+(4.8−0.88)/9+o(1)<1.80 for large Y. If R is odd only a=0 occurs. If even only a≥1 occur and ∑_{a≥1}2^(−a)=1. For fixed A, multiples of 2^A contribute at most (4+o(1))Y/(2^A L) by dividing and sieving away from 2. Let A tend to infinity after Y. Reflecting gives the claimed coefficient.

For arbitrary admissible X, each X∩(t−X) satisfies this theorem. Thus an asymptotic constant-two family must lose at least a tenth of its elements under every such intersection.
