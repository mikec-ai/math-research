# A limitation of quadratic progressions in the diameter problem

[Theorem 2 of the draft](Admissible.pdf#page=4) would disprove Erdős 1204(i) if we could make a fixed fraction of the omitted classes overlap within dyadic blocks of prime steps, in aggregate over a fixed exponent interval. [Theorem 1](Admissible.pdf#page=1) uses the [Green–Ruzsa square construction](https://arxiv.org/pdf/1712.02108#page=16) on a shrinking interval. Here we test the actual overlaps of its polynomial-length extensions. The original diameter problem remains open.

## Statement

Fix 1/2<a<b<1. For each H take P between H^a/2 and H^b, K=H/P and any subset of the primes P≤p<2P. Choose one representative f(p) per prime and set

    D_p = [1,H] ∩ (f(p)+pℤ),    S(P) = ∑_p |D_p| − |⋃_p D_p|.

For fixed ε>0 the following two constructions each satisfy

    S(P) ≪_{a,b,ε} H (log log H)^C / (log H)²                         (1)

for an absolute C. The primes, periods and coefficients may vary from block to block, with a,b,ε fixed.

1. **Small periods.** Any integer function f of period M with |f|≤H and M≤H^(−ε) min(K,P/K).
2. **Quadratic residues.** For an odd squarefree M with H^ε≤M≤P and K√M≤P H^(−ε), let f(p) be the representative in [1,M] of A p²+B p+C₀ modulo M, with (A,M)=1.

In particular if a>2/3 these two tests cover the quadratic construction at **every** odd squarefree modulus M≤P. Choose ε small in terms of a,b, using K/√P≪H^(1−3a/2) and min(K,P/K)≫H^min(1−b,2a−1). One can translate all classes in a block by the same integer of absolute value ≤H. For case 2 the proof then also counts signed indices, as explained below. Without the translation the indices are nonnegative.

Summed over the O(log H) dyadic blocks in a fixed interval, (1) is o(H), too small for the counterexample test. This does not treat arbitrary choices of omitted classes or all sizes of the modulus when a≤2/3. It also does not rule out disproofs which do not use the overlap test.

## Two counting facts

We charge at most one zero-index incidence per prime and remove it before counting pairs. This costs O(P/log P), negligible in (1). Each remaining point of multiplicity m costs m−1≤binom(m,2) if m≥1. Thus upper bounds for pairs of distinct primes suffice. All relevant indices have absolute value O(K)<P eventually.

Use the [Selberg square in the prime-deficit argument](prime-deficit.md#cost-of-a-nonzero-class-among-the-products) as follows. Given a nonnegative weighted list of integers and a main scale X, suppose its weight on multiples of squarefree d is Xg(d)+r_d, where d uses only primes outside an excluded integer W (divisors of W are excluded). Take g multiplicative on squarefree d, with either g(l)=2/l or g(l)=2/l−1/l², and W an even integer with 2≤W≤H^O(1). For a sufficiently small fixed λ>0 and Z=H^λ, the weight avoiding all nonexcluded primes below Z is at most

    ≪_λ X (log log H)^C / (log H)² + ∑_{d≤Z²} 3^ω(d)|r_d|.              (2)

Only squarefree d coprime to W enter. Indeed in the squarefree denominator retain primes below Z^(1/10) outside W. The unrestricted product there is ≫ (log Z)²(φ(W)/W)² by Mertens and 1−g(l)≤(1−1/l)². The normalized weights select primes with probability g(l) and have expected log divisor ≤(1/5+o(1)) log Z, so at least a fixed fraction lies below Z. Use W/φ(W)≪log log H, for instance by splitting prime factors at log H. The square expansion in the linked proof gives (2) with this restricted divisor set. We write H^o(1) only where a fixed power saving absorbs it, using the standard divisor bound on integers of polynomial size.

## 1. Small periods

For distinct primes p,q with x=p mod M, y=q mod M, an intersection gives

    ip−jq=D=f(y)−f(x),     0<|i|,|j|≪K.

A common translation cancels. Both x and y are units for large H. If D=0 there are no such pairs since p would divide j. Otherwise put g=gcd(i,j), i'=i/g, j'=j/g, T=max(|i'|,|j'|). We need

    g | D,      i'x−j'y ≡ D/g (mod M).                            (3)

Given compatible data, all solutions in p,q form one progression with step (Mj',Mi'). Indeed after writing p=x+Ms and q=y+Mt the equation in s,t has coprime coefficients. The parameter interval inside the two boxes has length at most P/(MT). Use a containing interval with ≍P/(MT) integers, possible since P/(MT)≫H^ε. For any prime l not dividing 2M i'j'D, divisibility of either coordinate removes two distinct classes of the parameter. The two classes cannot coincide since the equation has nonzero right side modulo l. Applying (2) to the product of the coordinates, with errors O(2^ω(d)) by counting residue classes, bounds the prime pairs by

    ≪ P/(MT) · (log log H)^C/(log H)².

Choose 2λ<ε so that even the accumulated error per parameter interval is absorbed.

For fixed x,y,g satisfying g|D, sum 1/T over the compatible i',j'. Up to size U there are O(U²/M+U) choices by (3), fixing one coordinate first. Dyadic summation gives O(K/(gM)+log H). Summing over g|D costs

    ≪ (K/M) log log H + τ(|D|) log H ≪ (K/M) log log H,

using ∑_{g|D}1/g≤|D|/φ(|D|) and K/M≥H^ε. The M² choices of x,y now give (1).

## 2. Quadratic representatives

First treat positive indices i,j, so that a collision has

    |ip−jq|≤M,   A(p²−q²)+(B+i)p−(B+j)q ≡ 0 (mod M).              (4)

To include the common translation, all indices still have absolute value ≪K. Opposite signs are impossible in (4) since M≤P. Two negative indices are covered by changing the signs of A,B and taking the absolute indices. Only differences of representatives occur here.

When i=j, split M=de with d|p−q and e|A(p+q)+B+i. Squarefreeness guarantees such a split. There are O(M/(di)) nonzero differences, by the first condition in (4). For each, there are O(P/e) choices of p since 2A is a unit. Summing costs O(P τ(M) log H), negligible in (1).

For i≠j let T=max(i,j) and interchange coordinates so j=T. Denote by F the solutions of the congruence in (4) modulo M. Set

    D=(i−j)(i+j+2B),     G=gcd(D,M).

For l|M change variables to X=2Ap+B+i and Y=2Aq+B+j. Then X²−Y²=D modulo l. This gives l−1 points if l∤D and 2l−1 otherwise, by factoring X²−Y². Thus |F|≤M·2^ω(G). With e_M(t)=exp(2πit/M) let

    S(r,s)=∑_{(x,y)∈F} e_M(rx+sy).

Then uniformly in r,s,

    |S(r,s)| ≤ 2^ω(M) √M √G √gcd(r,s,M).                         (5)

For l∤D the pair X−Y,X+Y lies on a nonzero modular hyperbola. A nonconstant additive frequency gives a Kloosterman sum bounded by 2√l, including the one-zero-frequency case. See [Shparlinski, equation (1)](https://arxiv.org/pdf/1103.2879#page=2). For l|D or both frequencies zero use the count ≤2l. Multiply by CRT. In using (5) below the zero frequency itself is evaluated exactly.

### Counting pairs in the strip

Fix a nonnegative smooth compactly supported function ψ majorizing 1 on [−2,2]. Give an integer pair p,q satisfying the congruence in (4) weight

    ψ(p/P) ψ((ip−jq)/M).

The weight majorizes the required indicator and has bounded support for fixed data. For positive integers u,v coprime to M impose u|p,v|q. The total weight is

    X/(uv) + O( H^o(1) · PM/(Tuv M²) · √M √G · (g' + MTuv/P) ),
    X = (∫ψ)² PM |F|/(T M²),       g'=gcd(jv,iu).               (6)

Here and below u,v≤H and the constants can depend on ψ. We detail the error estimate because using a rectangular box instead of the strip in (4) would lose a factor of T.

Write p=ux, q=vy. Apply Poisson summation on each allowed residue class of (x,y) modulo M. The Fourier transform of the weight at (r/M,s/M) is bounded for every fixed N by a constant times

    PM/(Tuv) · (1+|s|/(Tv))^(-N) · (1+P|jvr+ius|/(MTuv))^(-N).

This follows from changing variables to ux/P and (iux−jvy)/M. In the sum each term is multiplied by M^−2 times a complete sum with frequencies scaled by the inverses of u and v. This leaves gcd(r,s,M) unchanged. The origin gives X/(uv).

To bound the other frequencies, put B₁=Tv, B₂=MTuv/P and take dyadic enlargements |s|≤RB₁, |jvr+ius|≤RB₂ with R≥1. Bound √gcd(r,s,M) by ∑_{d|M,d|r,d|s}√d. For each d divide the two coordinates by d. If jvr+ius=0, excluding the origin gives O(Rg'/d) pairs since the second divided coordinate is a nonzero multiple of jv/g'. Otherwise the divided linear form takes O(RB₂/(dg')) nonzero values, and the second divided coordinate has O(1+Rg'/d) choices for each value by the same progression spacing. Summing with weight √d gives

    ≪ τ(M) R² (g'+B₂).

The dyadic sum converges by rapid Fourier decay. Using (5) proves (6).

In (2) omit primes dividing 2M and sieve the product pq. For squarefree d coprime to 2M, expand the divisibility condition using 1_{l|p}+1_{l|q}−1_{l|p,q} at l|d. Each term has u,v|d. Thus (6) gives precisely the density g(l)=2/l−1/l² in the main term. With g₀=gcd(i,j) we have g'≤uv g₀. For each of the 3^ω(d) terms the absolute error is at most

    H^o(1) (P/T) √(G/M) (g₀ + MT/P).                                (7)

All intended prime pairs survive this sieve since Z<P.

### Averaging the exceptional factors

For 1≤U≤H and i≠j positive up to U we have

    ∑ 2^ω(G) ≪ U²(log log H)^C + U H^o(1),
    ∑ g₀ √G ≤ H^o(1) (U² + U√M).                                  (8)

These include the case D=0. For the first estimate expand 2^ω(G)=∑_{d|G}1. For each i there are at most 2^ω(d) possible residues of j mod d since at each l|d we require j=i or j=−i−2B. Use ∏_{l|M}(1+2/l)≪(log log H)^C and ∑_{d|M}2^ω(d)=3^ω(M).

For the second estimate bound √G by the sum of √(de) over de|M with d|i+j+2B and e|i−j. Fix s=i+j. For g|s, pairs with g|i,j have nonzero difference divisible by lcm(e,g). Thus there are O(U/lcm(e,g)) possible differences. Each determines the pair. Summing with weight g over g|s costs at most H^o(1) U gcd(e,s)/e. Finally

    ∑_{s≤2U, d|s+2B} gcd(e,s)
       ≤ ∑_{f|e} f (2U/(df)+1) ≤ H^o(1) (U/d + e)

since d and e are coprime. Multiplying by U√(de)/e and summing over the divisor pairs gives the second estimate of (8).

Take η=ε/4 after shrinking ε, if necessary, to less than (1−b)/10. Use the sieve only on pairs with G≤L=P H^(−2η). For those pairs we also have

    ∑ √G ≤ H^o(1) (U² + U√L).                                       (9)

Indeed expand into ∑_{d|G}√d, necessarily with d≤L, and count j for each i as in the first bound of (8).

Group T in dyadic ranges up to O(K). By the first bound of (8) and |F|≤M·2^ω(G), the sum of X is ≪ P K(log log H)^C, absorbing P H^o(1) since K≥H^(1−b). Hence the main terms in (2) are acceptable. Apply the second bound of (8) to the g₀ term of (7), and (9) to the MT/P term. Summed over i,j before the sieve factor, (7) contributes at most

    H^o(1) P K (1/√M + 1/K + K√M/P + √(M L)/P).

The last term is at most H^(−η) since M≤P. The sieve factor ∑_{d≤Z²}9^ω(d)≤H^(2λ+o(1)) is harmless for 2λ<η.

### Large G

It remains to count pairs with G>L. We can now dispense with primality. Since M≥G, the hypothesis on K√M gives

    G/K² ≥ GM H^(2ε)/P² > H^(2ε−4η).

For fixed G|M and fixed h=j−i>0, at most one pair of indices is possible. Indeed i+j must be −2B modulo G/gcd(G,h), which is much larger than K, while i+j≪K. This includes exact resonance i+j+2B=0.

Modulo G the conic factors as (X−Y)(X+Y)=0. Split G=de so that

    d | 2A(p−q)−h,            e | 2A(p+q)+2B+i+j.

Write z=p−q, w=p+q. Each variable lies in one residue class, respectively modulo d and e, and both have size O(P). Moreover

    |(i+j)z−h w| ≤ 2M.

If e≥√G, choose w first in O(P/e) ways, then z in O(1+M/(d(i+j))) ways. If d≥√G choose z first in O(P/d) ways, then w in O(1+M/(eh)) ways. Either contribution is at most

    ≪ P/√G + PM/(G h).

Sum over h≪K, the splits and G|M. Since M/G≤H^(2η), the bound is

    ≪ H^o(1) P (K/√L + H^(2η)).

This saves a fixed power compared with PK, proving (1).

## Checks and scope

[Finite checks](check_periods.py) exercise the modular counts, the splitting argument and the reduction from overlaps to prime pairs. Run `python3 -OB erdos1204/check_periods.py` from the repository root. The fixtures include 756 conics, 36 with D=0, and 140 large-divisor tests. They do not establish the asymptotic estimates. The result concerns progressions separately inside each block. Interactions between different blocks, and a construction that chooses different lifts of the quadratic residues depending on p, remain outside the argument.
