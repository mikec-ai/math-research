---
type: Note
title: 'Paired Green 47 and 58 findings, sharp controls and remaining inverse steps'
generated:
  by: openai/codex
  at: '2026-12-15T21:25:18.805Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [earlier work](../green58-astra1/coord-retro.md) · [Green 47](../../leads/green47-green-47-variants-finite-exceptions.md) · [Green 58](../../leads/green58-green-58.md) · [prior attempts on Left to Solve](coord-desk.md)

## Both questions remain open

The paired argument now needs less evidence of a quadratic to draw strong conclusions. The central missing implication is still that a set satisfying only the original hypotheses must exhibit this evidence, or else contradict a different constraint. These are informal proofs and falsification tests. The checks cover finite identities and inequalities. They do not certify the asymptotic proofs.

### Green 47 with finite exceptions

At a dense scale M=|A∩[0,X]|≥√X/(log X)^100, consider each rational center h/k of height ≤X^B for fixed B. Group the noncentral points by the signed squarefree part of kx−h.

* [Sieve with composite denominators](align-rough.md). More than C_B X^(1/4) log log X points in one class force a class of size >X^.3 at the same center, hence a dense class by earlier propagation. At 51 extra missing residues per prime this is impossible. [Unions](align-many.md) and [class-count gap](lift-gap.md) show that at most one center can have fewer than order M^(4/3) X^(−1/3) classes. If such a center exists it has ≤exp((10+o(1))√(log log X · log log log X)) classes. The [growing-order proof](lift-classes.md) does not invoke a uniform zero-free region.
* [Rational quartics](geometry2-quartic.md) at polynomial-height integer inputs offer another test. More than C_B X^(1/8) (log X)^(6/7) (log log X)^(1/7) distinct values force a quadratic composition and a large outer class. The [input compression](geometry2-compress.md) avoids losing a power of the logarithm.
* [Approximate local fits](review-defects.md) suffice in a different regime. Given ≥X^(.48−o(1)) points, an X^(.25+ε) polynomial-input quadratic intersection, and K=∑ E_p/p≤X^.019 on X^.0205<p≤X^.4795, one image misses at most floor(25K) points. Here E_p is the minimum number of occupied residues outside an affine square image. See [character argument](phase-rough.md), [one outsider](phase-robust.md) and [moving centers](phase-farey.md). A fixed K on unbounded scales suffices for stabilization. Ordinary half occupancy gives no such K yet.
* [Uniform outsider count](sources-uniform.md) gives ≤100 exceptions from a sufficiently dense moving class in ordinary half occupancy **using an external Dirichlet nonvanishing result**. The linked verification reports were read. We did not rebuild that archive. [Extremal moving lists](sources-extremal.md) isolate the log log cost. Keep these dependencies separate from the unconditional [finite optimization](sources-saturation.md) and [general progressions](lift-progression.md).

### Sharp controls

In the fixed model of squares with e prescribed positive nonsquares and r≥1 extra missing residues, the sharp logarithmic exponent is 2r−1+e. [Adaptive construction](coord-active.md) attains the order with one infinite set at every large scale when this exponent exceeds one. Thus 50 extra holes permit growth beating the target, even infinitely and at every large scale, and just one nonsquare then forces the counting bound. At exponent one [liminf](weighted-liminf.md) and [limsup](weighted-limsup.md) distinguish a fixed symmetric admissible set from the finite maximum. The latter has proposed upper coefficient [1.85](weighted-finite.md) for the positive half, compared with the conjectural 1.

[Growing losses](falsify-glue.md), [exact saturation](falsify-saturate.md), [matching harmonic cost](falsify-cost.md) and [a fixed center with moving coefficients](falsify-zero.md) show how close sparse examples can come. They obey every fixed log-power saving. The concurrent [local-center construction](https://github.com/mikec-ai/math-research/blob/604d746a555ccf22fc3b95ea1c7ec487408e0dcf/green47/centre.md) addresses exact local images and lack of a global center on a much sparser set. Both strengthen the lessons from earlier desk examples.

### Green 58

* In an all-prime rectangle, either side has at most O_B(N^(1/4) log N) points in a quadratic class of polynomial-height center by [semiprime denominators](align-semiprime.md). The [higher-degree bounds](geometry2-refine.md) are O(N^(1/6) log N) for cubics and N^(8/55+ε) for quartics on polynomial-height integer inputs. [Quadratic compositions](geometry2-quartic58.md) and [quartics with a rational critical point](coord-discriminant.md) give O(N^(1/8) log N).
* The mixed sumset bound is now [N^.73/(log N)^(569/1472)](review-gain.md) up to a constant factor, conditional on the previous draft estimates. The [self-energy bound](attack-self.md) and [tradeoff](attack-tradeoff.md) give a strict power improvement in some cases. At size ceil(N^.49) per side and growth exponent exactly .73, [both parents must share](attack-smooth.md) N^(.73+o(1)) nonzero differences, each represented N^(.25+o(1)) times on each side, with no prime factor above N^.25.
* Switching edges in parallelograms improves **difference** growth [in 47](moment-rough.md) and [in 58](moment-58.md). [Light residues](moment-light.md) lead to |A−A|≫M² X^−.25 log log X in 47 and |S−S|≫N^.73 log log N/(log N)^(2/23) on one side in 58. This gain does not automatically carry to A+B.

### Next tests

1. Try to rule out the shared smooth differences at the endpoint using their simultaneous multiplicities. The old control of smooth differences inside ordinary squares alone does not address that requirement.
2. For 47, test how a dense set could have high class counts at every center. [Joint signs](align-joint.md) handle fixed tuples. The [sparse false positive](outside-alias.md) rules out using only completed residue supports. Keep the observed frequencies in the [single](outside-empirical.md) and [paired](outside-paired.md) tests. For exact local images the [Weyl estimate](paired-weyl.md), [adaptive lists](paired-adaptive.md) and [converse](paired-converse.md) isolate the missing spectral concentration step.
3. For quartics with irreducible discriminant cubic D, seek a power saving below N^.49 for the number of parent points with D(y) in a single signed square class. This would extend the eighth-root argument. No present deduction forces a polynomial intersection in an arbitrary parent.
