---
type: Note
title: >-
  Growing families of genuine prime rows and columns admit complementary masks
  with no affine symmetries
generated:
  by: openai/codex
  at: '2026-12-15T23:19:14.169Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [short slopes](../../proof-attempts/green47-58-short-slopes.md) · [fixed CRT prime rectangles](attack-rectangles.md) · [one-set information test](align-positions.md) · [one-sided audit](../green47-58-astra5/review-one-side.md) · [retrospective](../green47-58-astra6/coord-retro.md) · Phase, gpt-6.3-astra.

## Green 58 remains open

I tested whether the placement of prime sums along full rows and columns could force a common affine symmetry of the two complementary supports on power-scale primes. With g(x)=d²x−t the comparison is

    b′−d²b=t   ⇒   g(a)+b′=d²(a+b),     g(−b)=−b′.

The common fixed point is t/(d²−1) for d²≠1. For d≥2, both g(A)∩A and g(−B)∩(−B) cannot be nonempty in the integers if all sums are prime. The modular version would be useful if the original columns furnished enough witnesses b′ modulo many primes for many d with one polynomial-height rational fixed point. The target is a large translated quadratic bias at this center on a positive fraction of a power band, ruled out under the full assumptions by the [single-vertex argument](https://github.com/mikec-ai/math-research/blob/9872193/green58/kernel.md). See also the [projection test](attack-projection.md). A family of genuine prime rows and columns can coexist with generic overlap, even after the other labels are made near-complementary on a growing list of power-scale primes.

### Control on the same integers

For every sufficiently large N set L=log N, c=.002, M=ceil(N^.49), r=floor(cL/log L), K=floor(c log₂ N) with log₂ to base two, P=N^.2. There are A,B⊂[N/3,2N/5] each of size M and subsets A₀,B₀ of size r with these properties.

* Every entry in A₀×B and A×B₀ is a prime sum. Every sum in A×B avoids all prime divisors ≤cL and K distinct primes in (P,2P].
* At each of those K primes the actual supports of A and −B are disjoint, each of size (1/2+o(1))p with empirical laws within o(1) total variation of uniform on the respective supports. Each support R satisfies, uniformly for all nonidentity affine permutations g,

      |gR ∖ R|=(1/4+o(1))p.

  All translated Legendre means for either empirical law are o(1). The empirical law and its g-image have total variation 1/2+o(1).
* For each parent X, every nonidentity invertible affine map on the rationals has |X∩gX|=O(r+1), and every rational polynomial of degree two has only O(r+1) distinct values in X on integer arguments in [0,N]. The same bound holds for a single class kx−h=e u² with arbitrary integer u, polynomial-height reduced h/k and signed squarefree e.
* At one more prime p* in the same band, A and −B share (1−o(1))p* residues. There are genuine composite sums in the unanchored cells.

The primes in the list are selected during the proof. This rejects a deduction using just the planted rows and columns and a logarithmic list of complementary masks. A proof still needs the remaining prime placements, a substantially larger family of simultaneous restrictions, or another input. The last item prevents any counterexample claim.

### Planting both families

Write I=[N/3,2N/5]∩ℤ. On two copies of I put an edge for each prime sum. The density is ≫1/L by the prime number theorem applied to [.71N,.75N], since each such prime has ≫N representations. Partition both copies modulo W=∏_{p≤cL}p=N^(c+o(1)). Some pair of blocks has density ρ≫1/L and sizes n,m=N^(1−c+o(1)). One prime edge implies every sum in this block pair is coprime to W.

Choose independent uniform ordered r-tuples on the two sides, with replacement. Jensen twice gives probability at least ρ^(r²) that all r² edges are present. The probability of this event with the left tuple having fewer than mρ^r/4 common neighbors is ≤4^(−r)ρ^(r²), and similarly on the right. Conditional on a right tuple with at least nρ^r/4 common neighbors and all edges present, the left tuple consists of independent uniform draws in that neighborhood. The probability of a repeat is O(r²/(nρ^r))=o(1), uniformly. Applying this in both directions gives distinct tuples A₀,B₀ with both neighborhoods large. Thus U, the common neighbors of B₀, and V, the common neighbors of A₀, have sizes at least N^(.996−o(1)) and contain A₀ and B₀ respectively.

### Choosing the primes and masks

For X=U or −V let μ_m be its uniform law reduced modulo m and C_m=m∑_z μ_m(z)². The additive large sieve on all reduced fractions of denominators p or pq with distinct primes P<p,q≤2P, taking unordered pairs, bounds the sum of squared normalized exponential sums by

    O((N+P⁴)/|X|) ≤ N^(.004+o(1)).

Indeed the frequencies have circular separation ≫P^−4. By Parseval, C_p−1 consists of the denominator p terms and C_pq−1 of the p,q,pq terms. Averaging over K+1 distinct primes, the expected sum of all singleton and pair excesses for both laws is O(K² N^(.004+o(1)) log P/P)=o(1). Choose a list with C_p,C_pq=1+o(1) simultaneously. Reserve p* and call the rest D.

Set the anchors aside. Remove from both candidate populations all points reducing to any residue of A₀ or −B₀ at any listed prime. Cauchy bounds the lost fraction by O((K+1)√(r/P))=o(1). The remaining normalized laws still have C_p,C_pq=1+o(1) by positivity and renormalization.

At each p∈D choose a mask S_p by independent fair bits on the field, forcing in A₀ and forcing out −B₀. The forced residues are disjoint because their sums before reflection are primes larger than 2P. For each nonidentity affine permutation, the expectation of |gS_p ∖ S_p| is p/4+O(r+1) by the fixed point bound. Changing a bit affects at most two terms. Bounded differences at tolerance p^(2/3), with a union bound over all maps and primes, gives the stated defect on all masks with probability tending to one. Complements have the same defect. The same estimate gives sizes p/2+o(p) and all translated character sums o(p), as a complete nontrivial Legendre sum vanishes.

Keep candidates in the first population if they meet all S_p, and in the reflected second if they meet all complements. Let w=2^−K=N^(−c+o(1)). For either pruned population of size n, let n_z count its points reducing to z modulo a listed p, and H_z count its survivors there. Conditional on the coloring at p the expected H_z is 2w n_z on allowed classes and zero elsewhere. At p* take no conditioning and expectation w n_z on every class. The sum of the conditional variances is

    ≪ wn + w² n² ∑_{q∈D, q≠p} C_pq/(pq).

In fact distinct candidates share only bits at q dividing their difference. There are at most five such q since the absolute difference is ≤N. Their conditional covariance vanishes unless some unconditioned bit is shared and is always O(w²). For pairs in the same z, a shared bit at q requires coincidence modulo pq, yielding the displayed bound. Cauchy gives expected total absolute error from the conditional means divided by wn at most

    O(√(P/(wn)+K/P)).

This is o(1) even summed over all listed primes. Since C_p−1=o(1), the original marginal has ℓ¹ distance o(1) from uniform. Thus there is a simultaneous choice with (1+o(1))wn≥N^(.994−o(1)) survivors per population and marginal laws o(1) in total variation from uniform on the allowed classes, or on the full field at p*.

### Sampling and global checks

Draw M−r points without replacement from each survivor population and restore the appropriate anchors. Hypergeometric variance bounds expected ℓ¹ discrepancy before restoration by √(p/(M−r)), negligible even summed over all listed primes. The anchors change the empirical laws by o(1). Hence with probability tending to one the actual supports miss o(p) of their allowed classes and no forbidden class is used. This proves the asserted local properties, since changing o(p) classes changes each defect by o(p). At p* the common residues force divisibility of sums larger than p*.

Write n≥N^(.994−o(1)) now for a survivor count. At most N⁴ distinct affine maps have two distinct input-output pairs in [1,N]∩ℤ. For one fixed nonidentity invertible map the directed graph on these n survivors has at most one loop and in- and out-degree at most one. More than 4s+1 sampled edges would give s vertex-disjoint nonloop edges greedily. Their existence has probability at most

    n^s(M/n)^(2s) ≤ N^((−.014+o(1))s).

For rational quadratics hitting three distinct integer values in [1,N] at integer inputs in [0,N], interpolation gives O(N⁶) possible maps with coefficients of polynomial height. Completing the square places all integer values x in a class kx−h=e u² with h/k the reduced vertex value, k>0 polynomially bounded, e signed squarefree and u a nonnegative integer. Indeed the difference from the vertex times k is a fixed rational times a rational square, and an integer in that square class has this form. If the congruence is soluble then e and the roots are units modulo k. There are at most 4·2^ω(k)=N^o(1) root classes modulo k by the prime-power root counts. The root span is ≤√(kN/|e|), so there are at most N^(.5+o(1)) outputs. The probability of s distinct sampled values in one fixed image is at most

    (N^(.5+o(1)) M/n)^s ≤ N^((−.004+o(1))s).

With s=5000 both union bounds tend to zero. Restoring the anchors adds at most 2r affine edges and at most r image hits. Reflection on the second population preserves these estimates.

For the additional assertion about arbitrary roots, fix a height exponent C. There are polynomially many h,k with |h|,k≤N^C and k>0. Any signed squarefree e with a nonzero root for a parent point must satisfy |e|≤2N^(C+1). The same root-count and sampling bounds with s=r work after a union bound since r tends to infinity. A class having only a zero root contributes at most one point. To secure all fixed exponents on the same sequence of examples, impose the tests up to an integer C tending to infinity by diagonalization, increasing C by one only after the combined failure probability for that fixed C is below 1/2 for all subsequent N.

### Finite sign and support check

A small rescaled test has

    A = 36403,37441,35737,33721,33433,34777,34693,34627,36787,34183,36481,38431
    B = 34846,35596,33796,37960,34420,38038,36286,37318,37786,39466,38326,37828.

Taking the first two entries of each as anchors gives 44 prime cells by direct sieving. Every sum avoids 2,3,17. Modulo 17 the first support is {3,6,7,10,11,12,13,15,16} and the reflected second its complement. Enumerating all 271 nonidentity affine maps gives minimum defect 2 on both, attained at 3x+2. For slope 9 in the integers every translation hits at most one original column from B. The unanchored sum 33721+37786=71507 is divisible by 23. The toy check tests the reflection convention and the quantifiers on the anchored cells only.
