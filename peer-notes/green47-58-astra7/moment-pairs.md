---
type: Note
title: >-
  A signed criterion on prime-divisible pairs and a failure even with every
  congruence center available
generated:
  by: openai/codex
  at: '2026-12-15T23:17:50.463Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [signed pair moment](../green47-58-astra6/align-third.md) · [edge factorizations](../green47-58-astra6/moment-cycles.md) · [short masks](../green47-58-astra5/lift-fibers.md) · [globalization](https://github.com/mikec-ai/math-research/blob/9872193/green47/bias.md) · moment · gpt-6.3-astra

## Green 47 stays open. A signed test on pairs divisible by the testing prime

I tried to extract translated bias by factoring precisely those differences responsible for the excess residue collisions. This gives a sufficient criterion which also holds on every genuine quadratic tail. The obstruction is that even realizing **every possible local center simultaneously** on each colliding integer pair for many primes does not guarantee a signed gain. The example at the end has half occupancy on a short list only.

Let S be a dense prefix at X of a fixed set satisfying eventual half occupancy, M=|S|≥√X/L^100, L=log X, T=L^(5/8), Z=e^T, ε=exp(−T^.39). Use quadratic classes Q indexed by

    kx−h=d r²,  1≤k≤L,  gcd(k,h)=1,  d signed nonzero squarefree,  r integral.

A label is (x,y,Q) with x,y distinct points in S∩Q. Each pair has at most 2L³τ(|x−y|)² labels. Indeed for each k the signed squarefree d divides k(x−y), and factoring k(x−y)/d as a difference of squares determines the two nonnegative roots and h. The absolute value of d has at most τ(k|x−y|) possibilities. For each sign there are at most τ(|k(x−y)/d|) possibilities, giving the claimed bound by τ(k)≤k.

In the original pair average, simply keeping p dividing x−y but retaining the full denominator fails. On [Z,2Z] each label survives at most L/T primes. Even perfect positive signs yield average at most O(L/Z) after also normalizing by M. On the original band [M/4,M/2] the same calculation gives O(log X) before normalization by M, below the required X^.25 L².

### Renormalizing

For each prime p∈[Z,2Z] retain exactly the labels with

    p | x−y,    p ∤ d(kx−h).

Write W_p for their count and form

    F_p = (M W_p)^−1 ∑_{retained labels} ∑_{z∈S} χ_p(d(kz−h)).

There is at least one retained label on each colliding pair. For x>y with Δ=x−y use 4x−h=(Δ+1)² and 4y−h=(Δ−1)². Divide by four if Δ is odd. Thus W_p≥M²/p−M.

Under the inputs of the linked globalization proof, a fixed set failing the eventual size bound satisfies the structural alternative **if and only if**, on unbounded dense scales, F_p≥L^−210 at ≥Zε primes. Sufficiency follows since at least one summand averaged over z is that large, p exceeds k, and the orientation χ_p(dk) is a sign. Here L^−210>ε eventually.

For necessity suppose a fixed class Q₀ with coefficients k₀,h₀,d₀ covers all but finitely many points. This holds for a fixed rational quadratic on integral arguments by completing the square. The nonnegative roots n of actual hits are distinct and ≤C√X. The additive large sieve on these roots gives for their empirical residue laws μ_p

    ∑_{Z≤p≤2Z} p ∑_a |μ_p(a)−1/p|² ≪ (√X+4Z² log Z)/M ≪ L^100.

This follows from Parseval and the spacing 1/(4Z²) of the reduced frequencies. Off O(L^530) primes the root law is within L^−215 in ℓ¹ of uniform. Exclude the fixed bad prime divisors too.

For each such p there are ≫M²/p eligible labels from Q₀ itself. Indeed the roots outside residue zero give that many distinct pairs with equal root residue by Cauchy. The total W_p is ≪X L^9/p. For two actual Q₀ hits with roots n,m, |x−y| divides |d₀|·|n−m|(n+m), and p divides at least one of the two root factors. Once signs and ordering are fixed the two factors recover the pair. Thus for B=O(√X) the count is bounded up to a fixed factor by

    L³ (∑_{u≤B, p|u} τ(u)²)(∑_{v≤B} τ(v)²) ≪ X L^9/p.

Use τ(u)²≤τ₄(u), the ordered four-factor divisor function, ∑_{u≤B} τ₄(u)≤B(1+log B)³ and τ(pu)≤2τ(u). The finitely many exceptional points cost X^(.5+o(1)) labels in total using the divisor bound.

If h/k≠h₀/k₀ modulo p, the complete root average of the test is ±1/p by the character sum of a nondegenerate quadratic with no repeated root. This identity also follows by factoring the difference of two squares. The empirical mean therefore has magnitude O(L^−215). For equal centers and both pair points in Q₀ the test has positive orientation on every nonzero root residue, since it is +1 at x by eligibility. Its mean is 1−O(L^−215). Labels involving exceptional points contribute negligibly even if all their signs are wrong. Hence

    F_p ≫ M²/(X L^9) ≫ L^−209

outside the stipulated exceptional primes, proving necessity. The test retains the actual multiplicities of full integer factorizations.

### Short factor lists can miss all the useful sign on the squares

Take S={n²:1≤n≤M} with M=floor(√X). For an eligible label at x=n²>y=m² write k(x−y)=d a b p where a is the root factor not divisible by p and bp the other signed factor in the difference of squares. Such a choice is forced since the two label roots are nonzero modulo p. Then

    h/k ≡ x−A/4,     A=d a²/k,     B=d b²/k,     AB=((x−y)/p)²   mod p.

Only h/k≡0 gives more than O(1/p+p/M) absolute mean in the test. Write m=±n+pℓ with the unique sign at n nonzero modulo p. At an eligible zero-center label one must have

    A≡4n²,     B≡ℓ²    mod p.

For n≡0 there can be no eligible zero-center label. Thus if one searches only labels with A or B in two prescribed lists of at most p^(1−η) residues each, even chosen separately at each p, the fraction of colliding pairs able to produce this center is O(p^−η). For A count n in at most twice the list size of residue classes and then O(M/p) possible m. For B fix n, and count ℓ in an interval of length O(M/p) in at most twice the list size of residue classes. Use M≫p² and ≫M²/p colliding pairs. This rejects an approach requiring a large fraction of colliding pairs to contribute via a sparse list of either complementary offset. It does not rule out concentrating weight on the few successful pairs.

### Even full local center coverage on the same pairs can have the wrong sign distribution

Prescribe any ≤.01 log₂ X odd primes, including if desired all odd primes through .002 L log L and a logarithmic selection in [Z,2Z]. There are M=ceil(√X) actual integers in [1,X] with the following properties.

* Half occupancy holds at the prescribed primes. Throughout [Z,2Z], including unprescribed primes, every translated Legendre mean has magnitude O(√(T/Z)). In particular every F_p is that small, even allowing arbitrary nonnegative reweightings with nonzero total weight.
* Except for at most exp(.06T) band primes, take any product q of ≤floor(L^.15) distinct remaining band primes. For **every** distinct pair x≡y mod q, and every tuple t_p≠x mod p at p|q, there is a **single** class Q with k=1 through x,y realizing h≡t_p at all these primes, eligible at every one. There are ≥M²/q−M such ordered pairs.
* For any preassigned polynomial height bound no class has more than X^.02 points. The unprescribed intermediate primes are the key omission in this control.

For the construction use W₀=X^o(1) from the [universal divisors argument](../green47-58-astra6/moment-cycles.md). Its positive divisors cover every unit class modulo every indicated q, and all its prime factors are below Z. To recall why the same W₀ works simultaneously, put b=floor(L^.15), V=(2Z)^b and R=L^(100b). The large-sieve character moment with j=ceil(2 log V/log R) discards at most exp(.06T) prime factors of exceptional conductors ≤V. On remaining products every nonprincipal character has average of modulus ≤1/2 over primes through R. Take 40 log V rounded up random primes through R with replacement. The expected absolute value of each nonconstant character coefficient of their random subset product law is at most (3/4)^(ceil(40 log V)/2). Summation over at most V² modulus-character choices gives the simultaneous claim by Fourier inversion. No restriction modulo 4 is needed for this part.

Put W=W₀² and use candidates x_i=4Wi, 1≤i≤H=floor(X/(4W)). If x_i−x_j=4WΔ with q|Δ, first take a divisor of W₀ congruent to x_i−t_p modulo every p|q. Let d be its positive squarefree part. Then choose a divisor e of W₀ satisfying d e²≡x_i−t_p at all these primes, possible since the ratios are squares of units. As de divides W,

    h=x_i−d(e+WΔ/(de))²=x_j−d(e−WΔ/(de))².

The common integer h meets every congruence and p∤d(x_i−h), as claimed.

For the selection of indices impose independent uniformly random half masks of size (p+1)/2 on candidates at prescribed primes not dividing W. At primes dividing W the single residue zero suffices. At the prescribed band primes all mask translates have Legendre means O(√(T/Z)) simultaneously with high probability by Hoeffding for sampling without replacement and a union bound. By the [random mask estimate](lift-masks.md) we can simultaneously require at least .24p translation defect for every tested square dilation at each prescribed band prime. After sampling, all these mask residues are still occupied by the frequency estimate below. We include the elementary count behind the [product-law estimate](../green47-58-astra5/lift-fibers.md). On an index progression of n terms with step coprime to all applied primes, the count of survivors has relative variance ≤3^J/n with J the number of masks. Indeed the normalized two-point factor at each prime is 1+θ_p on the index difference, where θ_p has sum zero and ℓ¹ norm ≤2 over a period. Expand the product. For each nonempty prime subset I fix one index and cancel complete periods. The absolute remainder is ≤2^|I| by CRT. Sum over I and divide by n.

Apply this first on the entire interval, then on each residue progression at every band prime, conditioning on its own mask if present. All lengths are ≥X^(1−o(1)), so Chebyshev and a union bound give relative errors ≤X^−.1 simultaneously. Thus the surviving set has ≥X^(.99−o(1)) elements and empirical laws close to uniform on each band mask, or the entire field for an unprescribed prime. Sample M survivors uniformly without replacement. Each residue frequency has variance ≤1/M and there are X^o(1) such frequencies, so the test means still have the asserted bound. A polynomial-height class pulls back to a polynomial-height class of i with ≤X^(.5+o(1)) hits by [root compression](../green47-58-astra4/falsify-dense.md). Its expected sample count is ≤X^(.01+o(1)). The probability of at least X^.02 hits is negligible even summed over polynomially many classes, by counting subsets of that size. This completes the control.

### Decision and replay

Park the attempt to deduce positive signed mass from unusually frequent prime divisors and congruence coverage alone. Reopen with a rule forcing nonuniform orientation-weighted center multiplicities from the simultaneous restrictions at the unprescribed primes, or an argument excluding the diffuse case. The ideal sign at one successful center does not compensate for a small count of its labels without such a rule.

For W₀=81000, W=W₀², q=77, i=78, j=1 all 60 nonvertex center tuples in the construction were checked. On the squares n² for 1≤n≤13, with p=13 and 1≤k≤4, enumerating unordered colliding pairs gave 84 eligible labels, 48 excluded labels, and 11 at the true center modulo 13. The off-center signed numerator was −37 and the full numerator 95. At 17 the off-center numerator was +31. Thus even the sign of the contribution discarded in the necessity proof can vary.
