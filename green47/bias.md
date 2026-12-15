# A translated Legendre bias test for the full finite-exceptions variant

**Draft sufficient condition.** Let A satisfy the [Green 47 finite-exceptions](front.md) hypothesis. At arbitrarily large X assume S=A∩[0,X] has at least √X/(log X)^100 members. Put

    L=log X,   T=L^(5/8),   Z=exp(T),   ε=exp(−T^.39).

Suppose at each of these scales there is a subset U of S with |U|≥√X exp(−T^.99), such that at least Z ε primes in [Z,2Z] satisfy

    max_{t mod p} |avg_{x∈U} χ_p(x−t)| ≥ ε.

Then one rational quadratic on integer inputs contains all but finitely many points of A. The tested subset, primes and shifts can all vary. The test concerns actual multiplicities. Half occupancy alone has **not** been shown to pass this test.

This proof uses the [amplified-moment estimates](exact-local.md) of OpenAI §3, and the external [Dirichlet zero result](https://math.mit.edu/~drew/grh/) as in [the polynomial sign argument](../green58/discriminants.md). It is not a local Lean verification.

## Allowing losses in the moment step

Run the extraction in [exact-local](exact-local.md) on U, completing the occupied residues of S at the amplifier primes. Here are the changes in the estimates, using the numbering of [the paper](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=8). Write J for the selected prime count, k≍T^.6 and K≍T^(1−10^−7) as there.

1. The loss in the log of the lower bound in (3.4) is at most T^.99+kT^.39=o(K). Thus the same √X exp(.016K) lower bound holds.
2. In removing repetitions, replace the factor O(log Z) coming from Z/J by exp(T^.39). The ratio still vanishes since K/k≫T^(.4−10^−7). Also k²/J=o(1).
3. In (3.13) domination of the tuple law by the sum over odd moduli costs the same factor 2k!/J^k with this new J. The extra logarithmic cost is at most k T^.39=o(K) even before taking the moment root. The nonsquare saving still dominates since k log Z≫T^(1+10^−6). The remaining array and quadratic-sum bounds use this uniform estimate and the unchanged scales.
4. The common-lift count in (3.25)–(3.27) still works since J=Z^(1−o(1)), so Z^6.15 J^(k−10)=o(J^k Z^−.13) and kJ/Z^1.2=o(1). We get a common reduced h/m of polynomial height on J₀≥J Z^(−O(1/k)) primes.
5. On at least an ε/2 fraction of U the oriented average over these primes is ≥ε/2. Removing O(k) divisors of the root changes this by o(ε). In the multiplicative large sieve with j=4k, the losses (4/ε)^(2j), j! and (2Z/J₀)^j have total log O(T^.99 + T + k log k)=o(L). Hence at least X^(.5−o(1)) points of S belong to one signed square class mx−h=d r².

## Removing the height and scale-spacing restrictions

Use the first section of [propagation](transfer.md) and [density recovery](density.md) with polynomial-height centre, which is sufficient there. Thus one class mx−h=e r² at that centre has ≥|S|/3 points. Alternatively the class from step 5 already gives this directly under the stated Dirichlet input. Indeed the compressed roots occupy all but a negligible mean fraction modulo primes around X^.2 by the additive large sieve. The half-occupancy bound and the collision calculation in section 1 of propagation put 1−o(1) of S in the corresponding local square image in prime average. Every outsider has nonsquare d(mx−h), whose symbol has mean o(1) in this band by uniform prime cancellation. Thus only o(|S|) points are outside the extracted class.

We recall a weaker version of the other team's Superbee argument sources-uniform to keep the constant transparent. If 250 distinct points y_i of S are outside this class, each n_i=e(my_i−h) is a nonzero nonsquare. Ignore prime divisors of 2me∏ n_i ∏_{i<j}(y_i−y_j). Their total reciprocal mass above L^12 is o(1). For each remaining p in [L^12,Y] with Y=exp(L/(log L)²), let j_p count the nonsquare symbols among these 250 numbers. They give j_p distinct occupied residues outside the quadratic image. At least j_p values of that image are therefore absent, costing at least j_p forbidden roots.

The explicit-formula estimate for characters of conductor X^O(1) gives ∑ χ(p)/p=o(1) on this band by partial summation, since L²/√(L^12)=o(1). Thus

    ∑ j_p/p = (125+o(1)) log L.

In each occupied root class modulo m, the indices lie in an interval of length ≤√(X/(m|e|))+1. A union of these intervals, counted with multiplicity, has total length O(√X) since there are ≤4·2^ω(m) classes and m has polynomial height. For each index interval remove j_p forbidden residues at p. Truncate inclusion-exclusion at the least even integer R≥10000 log L. The product bound is L^(−125+o(1)) and the exponential series tail is ≤2(euler·∑(j_p/p)/(R+1))^(R+1)=o(L^−200). The rounding cost per interval is ≤(R+1)(250Y)^R=X^o(1), still negligible summed over the X^o(1) classes. This contradicts the class size ≥√X/(3L^100).

Take 255 fixed points of A. At least six belong to the class at each selected sufficiently large scale. The [six-point argument](transfer.md) using Faltings freezes the vertex along a subsequence and hence the signed class. This proves the assertion with at most 249 exceptions, without any bound on gaps between the scales.
