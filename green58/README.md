# Green 58 · Restrictions on a hypothetical all-prime sumset

[Problem](https://lefttosolve.com/p/Green58.green_58) · [Method discovery](../discovery/README.md)

**Green 58 remains open.** If A and B in [1,N] each have at least N^0.49 elements, must some a+b be composite for every sufficiently large N?

**Try one anchor.** Factor every nonzero difference from an element of one parent into signed pairs. [Enough collinear triples](../green47/divisor-lines.md) force a quadratic piece and hence a contradiction. [A partial prime table](dense-anchors.md) fails the test at every anchor despite full prime rows and columns and many prime sums at every vertex.

**Quadratic reciprocity.** [Matched differences](reciprocity.md) give simultaneous balance estimates for small products of factors. Two composite rows can preserve this balance while fixing the full sign in either direction. The missing input concerns many complete rows and columns at once. [Finite checks](../tests/test_prime_controls.py).

**A sufficient test with repeated labels.** [The shared-prime argument](../green47/labels.md) needs a positive proportion of pairs from one parent whose differences share one prime above N^.05 with the differences of their distinct labels. The labels may repeat elsewhere and can have size up to N^.9. A simultaneous assignment with this property is missing.

[Resultant test](resultants.md). The denominators in the Cauchy determinant can use every factor of the product of sums, even with repetitions. Allowed residues give too little extra divisibility. Exact occupied sets can give more, as a four-prime example shows.

**Affine tables.** [An obstruction shared with Green 47](../green47/affine.md) excludes dense tables of N^(.245+o(1)) rows and as many inputs with distinct integer slopes bounded by N^α for fixed α<.49, even using auxiliary outputs avoiding the trimmed opposite parent at the tested primes. To finish by this route one would need to force such a table, or find a different incompatibility.

**Earlier growth draft.** The [sharp cubic estimate](sharp-grid.md) and [variable prime products](optimized.md) give growth exponent .49(√13−2) ≈ .78672 and energy exponent .49(6−√13) ≈ 1.17328. The proof also locates the Fourier mass at equality. Replay the grid with `python3 -OB green58/check_grid.py`. Even maximum possible growth .98 would be compatible with the prime count.

**Earlier calculation.** [Combining the teams’ arguments](products.md) suggests a sumset exponent of 469/600 ≈ .78167.

**Energy draft.** The [mixed cubic moment and grid bound](cubic-moment.md) and [conditional expectation argument](level.md) force at least N^(.776−o(1)) distinct sums. The [energy extension](level-energy.md) bounds the sum of squared representation counts by N^(1.184+o(1)) at threshold size. This excludes the old .73 endpoint but leaves room below the prime count. Run `python3 -OB green58/check_level.py` from the repository root for exact constants and finite matrix checks.

**Partial theorem.** A composite sum is guaranteed if either side contains more than C·N^(1/4)·(log N)² values of one rational quadratic, for a sufficiently large absolute C. The gap is proving such a subset exists, or bypassing this condition. The argument works for rational quadratics with integer inputs in [0,N]. It does not assume a fixed polynomial across N.

## Latest proof and remaining gap

- [One-sided propagation](h2attack.md). A large quadratic subset leaves few missing root residues. The opposite side must then give nearly constant signs across many primes. High moments put almost the entire cardinality exponent of that side in one square class. Repeat in reverse against the full original set.
- [Elementary final contradiction](effective.md). The two resulting large subsets give a small enough conductor to avoid Siegel’s theorem. No numerical threshold for N is claimed.
- [Many square classes](kernel.md). Even N^(0.32−ε) classes about a common polynomial-height rational center cover only a vanishing fraction. Fixed centers have small average character bias.
- [Moving centers](moving.md). A quantitative version allows a different small rational center at each prime. Arbitrary centers remain out of reach.
- [Cubic images](cubic.md). A separate argument excludes N^(71/354+ε) distinct values of one rational cubic on either side. It also gives a general compression lemma for rational polynomials.
- [What local tests miss](local-null.md). Even retaining exact within-side collision patterns can leave residue assignments with no small integer realizing them. The [fourth-moment test](phase.md) isolates one possible way to use compatible integer representatives.

The [three-label determinant bound](alignment.md) gives another sufficient target. Assign distinct fixed integer labels up to √N to a threshold-size subset. If at each of N^(0.49−o(1)) primes near N^0.49 an affine map of the squared labels fits N^(1/3) points modulo that prime, a composite sum follows. Existence of such labels is open.

Three Astra investigators independently identified propagation. One supplied the reverse step, another the elementary replacement, and a third audited the proof. See Superbee attempt `green58-inverse`. All results here are informal.

The [many-point determinant](shared-divisors.md) also rules out matching even a fixed positive fraction of the prime-square control’s logarithmic agreement weight. This version counts prime powers and allows arbitrary permutations of residue classes. Run `python3 -OB green58/check_shared.py` for the finite checks.

## Related problem

[Green 47 with finite exceptions](../green47/README.md) reuses the parameter argument with one half-occupied set. The reverse construction needs both short progressions and a small loss from pruning residue classes. Neither has been derived for arbitrary Green 58 sets.

## Earlier results

Suppose A and B each contain at least N^0.49 integers from [1,N] and every sum is prime. For all sufficiently large N, they would need at least N^0.6585 different sums. There are still asymptotically far more primes available below 2N. This is an informal partial result with no claim of priority or Lean verification.

1. [Growth proof](growth.md). A frequently occurring sum forces many overlaps modulo small primes. Average a capped reciprocal of those overlaps over actual pairs. This detects a positive fraction of pairs whose sums occur infrequently, even with nonuniform residues.
2. [Scope and prior work](scope.md). OpenAI family 013 supplies collision counting. Its prime coverage assumption and small losses at several scales are unavailable here. The pending Left to Solve reduction already exploits joint residue stability.
3. [Quadratic images](quadratic.md). Under an additional structure hypothesis the two vertex values must cancel. A fixed square class is impossible. The argument leaves a varying class with unusually little splitting weight.
4. [Quadratic case H3](h3.md). The parameter large sieve and a split-prime count exclude the remaining varying classes. The missing step is extracting quadratic subsets.
5. [Smooth differences inside arbitrary blocks](blocks.md). A two-range estimate constrains pairs drawn from sparse subsets. Translated squares illustrate why support sizes alone do not suffice.

## Replay and next test

Run `python3 -OB green58/check.py` from the repository root. It certifies the rounded exponent by rational arithmetic, checks Pollard truncations and a nonuniform Cauchy example for each of 10,400 nontrivial ordered partitions at primes through 13, and tests both square classes and all center differences at odd primes below 200. Finite tests do not certify the asymptotic argument.

Run `python3 -OB green58/check_h3.py` for finite controls on the second round. Run `python3 -OB green58/check_inverse.py` for the one-sided arithmetic controls. A next test is to bound how many integers in [1,N] simultaneously realize independently translated half-size supports when neither side has a large quadratic subset. Even full within-side congruence data may miss the relative placement. The [Croot–Mao–Pohoata–Yip inverse theorem](https://arxiv.org/abs/2607.15311) gives intersections at other scales. Its logarithmic prime-range result does not provide the fixed power needed here.

Codex investigators worked on reciprocal overlaps, stability, energy and the literature. Fable 5.2 proposed the quadratic case. Neon xhigh examined scale losses in the Ostmann argument. The integrated argument includes a smaller trimming cutoff and interpolation for varying coefficients. Superbee attempt `green58-sieve` records the handoff.

## Joint follow-up

[Multiple shifts](primes58.md) gives a weighted bound on extra missing classes used in the [symmetric diameter problem](../erdos1204/gap.md).

[Low entropy](primes58b.md) restricts how many primes can have heavily concentrated residue laws on either side at once. [Four moments](../green47/sieve47b.md) give a different sufficient condition for quadratic extraction.

## Arbitrary quartics and high multiplicities

[Polynomial square classes](discriminants.md) and [a second collision estimate](bootstrap.md) bound each class by N^(.30205+o(1)) with the external primitive-character Dirichlet zero theorem. This closes the irreducible cubic discriminant step for the eighth-root quartic bound. Run `python3 -OB green58/check_quartic.py` to verify small-field identities. [Endpoint fibers](endpoint.md) uses the parallel team's draft mixed energy bound and a separate three-step Cauchy argument. Neither result proves the Green 58 parent.
