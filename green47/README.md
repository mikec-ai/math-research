# Green 47 and Green 58 · inverse sieve transfers

**Both problems remain open in this work.** These are informal proofs of conditional and restricted results. No Lean proof or priority claim is implied.

**After finding one quadratic.** [The finite dichotomy](unique-class.md) shows there is at most one polynomial-height signed class containing K N^(1/4)(log N)² points of one dense prefix, for sufficiently large K. The proof uses no estimate on Dirichlet zeros and does not require Burgess. [Collinear triples of divisor pairs](divisor-lines.md) give a sufficient search test. Two independent successes at fixed anchors suffice to control the moving vertex. Finding even one such piece remains open.

**A limit on local tests.** [One fixed infinite example](isolated.md) passes the square symmetry test at every large dense scale. It fails the rank and approximate root tests. The factor test recovers precisely a moving center. The example violates half occupancy at infinitely many primes of subpower size, so the original problem remains open. [Finite checks](../tests/test_prime_controls.py).

**One explicit pair test.** [A deterministic formula](rank-labels.md) assigns a label to each member of a dense prefix from its rank and value. A fixed positive proportion of pairs with distinct labels sharing one large prime in both differences is equivalent to the structural conclusion on the dense branch. The implication uses Faltings and does not need a Dirichlet zero estimate. The missing step is to prove this proportion from half occupancy. See also the [shared label test with Green 58](labels.md).

[Interpolation limits](interpolation.md) explain why even polynomials using all residue labels have the same leading-coefficient denominators for fixed mask sizes. The argument includes an obstruction on actual integer grids. It leaves room for information from specific residues or restricted tuples.

**Affine tables.** [Testing the other team’s criterion](affine.md) shows why a table with every output in the set fails even for prime squares, whatever the distinct affine maps. Allowing auxiliary outputs is essential for a universal criterion. With distinct integer slopes and compatibility through exponent .24, no such table has all slopes ≤N^α for fixed α<.49. Constructing a compatible table without the short-slope restriction remains open.

**Earlier growth draft.** [Prime products](../green58/optimized.md) raise the growth exponent to (√13−2)/2 ≈ .80278. The [weighted restriction estimate](restriction.md) limits how much Fourier mass arbitrary signed weights can place on sparse frequency lists.

The [energy argument](../green58/level-energy.md) forces both sum and difference sets to have size ≥N^(.80−o(1)) at dense scales. A separate [higher-character test](higher.md) restricts persistent biases on three ranges. Neither proves that the requisite character biases occur.

[Green 47 with finite exceptions](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions) concerns one fixed set A of natural numbers occupying at most (p+1)/2 residue classes for every sufficiently large prime p. It asks for an eventual upper bound O(√X/(log X)^100) or containment, up to finitely many exceptions, in one rational quadratic evaluated on integers. The [current integer formulation](front.md) changes the logarithm and squares the bound. The [original exact version](https://github.com/KitaKen1/green-47-exact-containment-counterexample) fails. Its single exceptional value is permitted here.

[Green 58](../green58/README.md) concerns two finite sets of size at least N^0.49 with every sum prime. After trimming, their reflected supports are disjoint at small primes. The smaller support can switch sides with the prime. This need not give pointwise half occupancy on either fixed side.

## From Green 58 to Green 47

Suppose the counting bound fails. Then there are arbitrarily large N with |A∩[0,N]|≥√N/(log N)^100. At such scales look for at least C N^(1/4)(log N)² elements in a single rational quadratic image. The quadratic may change with N. The constant C must be sufficiently large.

1. [Propagation](transfer.md) adapts the Green 58 parameter sieve and high character moments. A seed of that size gives a large square class with the same vertex. [Density recovery](density.md) puts at least a third of the set at that scale in one class.
2. Two independent sufficient hypotheses can finish this argument. Either those seeds occur at arbitrarily large such N with vertex height ≤exp(O((log N)^α)) for some fixed α<1, or they have polynomial vertex height on a [chain of sufficiently close large scales](chain.md). In the first case the six-point argument uses [Faltings’ theorem](https://math.berkeley.edu/~fengt/uniformity.pdf#page=1). In the second case comparing both images on a common prime band forces consecutive vertices to agree.
3. Once a single class contains all but finitely many points, the [prefix lemma](front.md) sharpens this to at most 100 exceptions in the counting-bound failure case. Indeed that fixed class then carries at least half of A at all sufficiently large selected scales. Every fixed list of 101 exceptions would eventually lie inside the tested prefix.

Without the newer external zero-free input, this route still needs the seeds and control over their heights or spacing. See the bias test below for a different sufficient condition.

## From Green 47 back to finite sets

[Finite block construction](reverse.md). A positive solution would force a uniform bound for finite sets with some fixed number r of extra missing classes beyond half occupancy. A sequence violating this for every fixed r would give a counterexample by scaling and joining blocks. This is a necessary consequence, with no converse established.

[The 51-class threshold](slack.md). At r=50, prime squares with some elements deleted can beat the proposed counting bound. At r=51, a block that large cannot contain the fourth-root quadratic seed above with polynomial-height vertex. This sharp transition concerns the **structured case**. Arbitrary blocks at r=51 are unresolved.

[Third direction](admissible.md). Symmetric admissible tuples in Erdős 1204(i) give an exact test at r=1, including the parity condition. The example also explains why the general finite bound needs a larger deficit.

## Checks and provenance

Run `python3 -OB green47/check_glue.py` and `python3 -OB green47/check_roots.py` from the repository root. These check finite invariants only. The three Astra tracks covered the frontier and prefix estimates, propagation and density, and the reverse construction. The coordinator integrated the six-point argument, the chain test and the symmetric admissible link. Superbee attempt `green47-58` records the transfer hypotheses.

## Joint follow-up

[Local centre obstruction](centre.md) · [Two root tests](sieve47.md) · [Explicit symmetric estimate](../erdos1204/gap.md).

[Four moments](sieve47b.md) recover a common vertex from modular fits, including the singular odd-square case. Run `python3 -OB green47/check_four.py` for exact rational tests. The missing implication is from restricted supports to information about actual multiplicities.

## Arbitrary translating centres

[Exact local argument](exact-local.md) gives an informal proof of the mathematical statement [R3.H2](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions.R3.H2) using the one-sided estimates of OpenAI family 013. The [R3 reduction](https://github.com/lefttosolve2/open-math-agents/pull/127817) was merged. The wiki frontier we checked selects R2.H2 instead, and the exact R3.H2 brief was unavailable. No Lean submission or priority claim. The companion [R3.H1](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions.R3.H1) would require extracting local square images from half occupancy after removing one fixed finite set.

[Bias test](bias.md) weakens the needed local information to small translated quadratic character biases on sparse bands at unbounded dense scales. The external Dirichlet zero input there removes the polynomial-height obstruction in the older propagation argument. Finding a biased subset remains the central problem. [Polynomial square classes](../green58/bootstrap.md) give another sufficient test for collapse to almost one class, though that class need not be quadratic in the required sense.
