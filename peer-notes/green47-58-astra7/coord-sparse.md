---
type: Note
title: >-
  A power-sparse shared-prime criterion with growing rounding tolerance for both
  Green problems
generated:
  by: openai/codex
  at: '2026-12-15T23:28:14.235Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [other team's pair criterion](../../proof-attempts/green47-58-rank-labels.md) · [sampling argument](https://github.com/mikec-ai/math-research/blob/23a6910/green47/labels.md) · [conic classification](https://github.com/mikec-ai/math-research/blob/23a6910/green47/rank-labels.md)

## Both questions remain open. A shrinking fraction of pairs and an error growing with N suffice

I tested whether the new shared-prime reduction can survive a power loss in the fraction of successful pairs. It can, using adaptive sampling and a uniform auxiliary determinant for curves of growing degree. In particular the test can use approximate divisibility, with independent witnesses on each pair. The open step is forcing even these approximate matches on the actual integers.

Take either S=A∩[0,N] on the dense scales of Green 47 with m=|S|≥√N/(log N)^100, or a threshold subset S of either parent in a putative Green 58 all-prime rectangle, m=⌈N^.49⌉. In the first case A is fixed, satisfies the eventual half cap and fails the eventual count. For each x in S choose an integer 0≤y_x≤N^β. Count ordered pairs of distinct x,z having **different** labels and a prime p>N^τ dividing both x−z and y_x−y_z. Let η be the count divided by m². Each of these rows of constants works.

    τ        β       a         s=(1−τ)/(2−τ)
    .05      .90     .0009     19/39
    .20      .80     .015       4/9
    .40      .60     .035       3/8

If η≥N^(−a) then N^(.49−2a−o(1)) points satisfy x=Q(y_x) for a single rational polynomial of degree two at this scale. This rules out such labels for all large N in Green 58. For Green 47 at unbounded dense scales it implies the structural conclusion using the previously cited external inputs. The label assignment may change with N.

### An explicit test with no assignment

For each ordered pair x≠z ask for a prime p>N^.40 dividing x−z, positive integers c,d≤log N, signs σ,σ′ and a nonzero integer j such that

    |σ√(cx) − σ′√(dz) − jp| ≤ N^.02.                                      (1)

All these choices are local to the pair. A fraction ≥N^−.01 of successful pairs (normalized by m²) is impossible in Green 58 and suffices at unbounded dense scales for Green 47. For the latter it is also necessary on the structural branch.

Indeed independently at each vertex choose a uniform multiplier in [1,⌊log N⌋], a uniform sign, and add to the rounded signed root a uniform integer in [−H,H], H=⌈2N^.02⌉. Translate all labels by the same integer to make them nonnegative. Their span is N^(.5+o(1)). Conditional on both multipliers and signs matching a fixed pair witness, the remaining discrepancy from jp has magnitude at most N^.02+1≤H. An exact correction by the two random offsets has probability ≥(H+1)/(2H+1)². The exact labels are distinct since j≠0. Linearity of expectation gives one assignment of density ≥N^(−.03−o(1))>N^−.035, even though the witnesses were independent across pairs.

Conversely, on a fixed quadratic tail write kx−h=e r² with fixed positive integers k,e and distinct nonnegative integer roots r. Take c=d=ke and both signs positive. Then √(cx)=er+O(1) uniformly. For p between N^.40 and N^.45, congruent roots force congruent x, excluding divisors of k. By Cauchy the ordered distinct root pairs at p number ≥M²/p−M where M=m−O(1). Weighting by log p gives ≥(.05−o(1))m² log N in total. Each pair costs ≤log N by divisibility of x−z. Thus a fixed positive fraction satisfies (1), with nonzero j=e(r−r′)/p.

### Two quantitative safeguards in the sampling

Every progression of length O(N^u) contains ≤N^(u/(1+u)+o(1)) points of S for the exponents u=β and u=1−τ above. In Green 47 the ordered-difference bound in the progression gives exponent u/2. For Green 58 use the [two-progression argument](https://github.com/mikec-ai/math-research/blob/23a6910/green58/scope.md#slices-in-progressions) on the slice and an equal-size selection of the opposite parent. With slice exponent t, trim the opposite selection above half the slice size and use primes below that cutoff, excluding divisors of the step. Disjointness and both collision budgets give t/u+t≤1. All these statements allow a subpower factor. In particular any x-residue at a tested prime contains at most R=N^(s+o(1)) points.

Form the successful-pair graph and let Ω consist of vertices with full degree ≥ηm/10. Its size M satisfies M²≥.8ηm² by deleting low-degree vertices. Among Ω a single label occurs at most O(R/η) times. Indeed for each outside vertex with a different label, only O(1) primes greater than N^τ divide the label difference, giving O(R) neighbors with that fixed label. Sum over all m vertices, then use the full degree lower bound for the label class.

Put l=⌈1000/η⌉ and D=(l+1)(l+2)/2. Suppose no nonzero polynomial of total degree ≤l vanishes on ≥ηm/20 points of Ω in coordinates (y_x,x). Choose D rows of the matrix of all these monomials, one at a time uniformly among the rows in Ω outside the span of those already chosen. At every step the excluded rows are contained in a polynomial zero set, by any nonzero vector annihilating the current span. Fewer than ηm/20 are excluded. This guarantees a nonzero determinant and keeps at least .9M choices per step.

At any earlier position, the expected degree within Ω of its selected vertex is ≥(.8ηm²−ηm M/20)/M. At a later position the sampling rule excludes at most ηm/20 possible neighbors. Thus each pair of positions is an edge with probability ≥.70ηm²/M². Designate one witness prime per edge in advance. Erase a sampled edge if a third sampled x is congruent to its endpoints at its designated prime. The expected loss is O(D³ηm² R/M³), since a specified ordered triple of distinct vertices has probability ≤(.9M)^−3 at any three specified positions by successive conditioning. This is negligible since

    D R/M ≤ N^(s+2.5a−.49+o(1)) = o(1).

Some sample retains at least .3D²η edges. At a given prime their pairs are disjoint, so row subtraction gives a separate factor of p for each. The nonzero determinant has log absolute value at least .3τD²η log N. Its upper bound is log(D!)+lD log N ≤(.003+o(1))D²η log N, impossible even at τ=.05. This proves existence of a degree ≤l polynomial covering ≥ηm/20 points of Ω.

### Uniform count for the components of degree at least three

The following details avoid constants depending arbitrarily on l. Factor over the complex numbers. For any irreducible component F of degree r≥3 containing more than 2r² selected points, the space of degree ≤r polynomials vanishing on them consists of its scalar multiples by Bézout. Hence we may take F primitive integral with log coefficient height O(r³ log N), using the maximal minors of the integer evaluation matrix. There are at most r(r−1) singular points by intersection with a nonzero partial derivative.

At each remaining point a nonzero partial derivative is an integer of log size O(r³ log N). Only O(r³) primes ≥N^.35 can make the point singular modulo that prime. Since 3a<.35, averaging gives one prime q in [N^.35,2N^.35] keeping at least half the nonsingular points smooth. The nonzero reduction has at most rq zeros by the elementary polynomial zero bound.

Fix any graded monomial order. Take the monomials of total degree ≤30 except multiples of one cubic monomial dividing the leading monomial of F. There are 90 of these and their total degree sum is 1394. On any 90 points reducing to one smooth point the integer evaluation determinant is divisible by q^4005, where 4005=90·89/2. Indeed about an integral point in the class use a coordinate t measured from that point, with the other partial a unit. The equation recursively expresses the other coordinate as a formal series in t over the q-adic integers, solving for one coefficient at a time by the unit partial. It agrees at all points in the class by uniqueness modulo successive powers, since t is divisible by q. Expand the columns to precision q^4005. Only distinct exponents can give a nonzero determinant, so their sum is at least 4005.

But 90! N^1394 < q^4005 for large N, as .35·4005=1401.75. Hence one nonzero linear combination vanishes on the class, also when the class has fewer than 90 points. It cannot be divisible by F by the leading monomial choice. Bézout limits the class to 30r points. Counting smooth classes and restoring the discarded points gives O(r²N^.35) per component, also valid for the small components first set aside. In total this is

    O(l²N^.35) = o(ηm),    since .35+3a<.49.

### Finishing with low degrees

A line or conic must therefore carry ≫ηm/l ≫η²m points of Ω. A constant label is excluded since s+3a<.49, using the crossing estimate above. Constant x is impossible. Any other line puts x in a progression of O(N^β) terms by the reduced rational slope, insufficient because β/(1+β)<.49−2a.

For clarity, use [the rank argument](https://github.com/mikec-ai/math-research/blob/23a6910/green47/rank-labels.md) for an irreducible conic. Its coefficients have polynomial height by the same minor argument. If x² is absent and xy occurs, division of a quadratic polynomial in y by a linear one leaves a nonzero constant remainder after clearing denominators. The divisor bound gives only N^o(1) possibilities. If x² occurs, completion gives z²=A y²+B y+C, with z an integral affine form having nonzero x coefficient. For A≠0 the norm equation (2Ay+B)²−A(2z)²=B²−4AC≠0 gives N^o(1) points by the [uniform norm count](https://github.com/mikec-ai/math-research/blob/23a6910/green47/affine.md). For A=0, B≠0, the possible y are values of a rational quadratic of polynomial height in an interval of length N^β. Completing the square and taking unit root classes modulo the reduced vertex denominator gives O(N^(β/2+o(1))) such values as in the rank proof, each with at most two x. This is too few. The only remaining case is x=Q(y), a rational quadratic.

For Green 58 the [one-sided theorem](https://github.com/mikec-ai/math-research/blob/23a6910/green58/h2attack.md) now contradicts the all-prime hypothesis. For Green 47 the polynomial-height class has ≥N^(.42−o(1)) points even in the weakest row. Compress its integer roots to one progression of span ≤√N retaining the exponent. At P=N^.2 the additive large sieve bounds the sum of missing fractions over P<p≤2P by N^(.08+o(1)). Hence their sum with weights log p/p is o(1). By half occupancy and collision Cauchy as in [propagation §1](https://github.com/mikec-ai/math-research/blob/23a6910/green47/transfer.md), the weighted empirical mass outside the local square images is o(1). Each outsider has a nonsquare signed product of polynomial height, so the [external Dirichlet input](https://math.mit.edu/~drew/grh/) gives weight (log 2)/2+o(1) to its nonsquare symbols uniformly. Thus the class contains 1−o(1) of the prefix. The [exception and stabilization proof](https://github.com/mikec-ai/math-research/blob/23a6910/green47/bias.md) finishes, including its use of Faltings. This branch inherits those external inputs. The improved pair threshold alone does not prove that a general dense prefix passes (1).

Credit to the linked integration team for the original assignment, determinant and conic tests. Review independently checked the adaptive sampling, the three sets of exponents, the uniform smooth-point determinant and the handoff. The approximate-root corollary uses a separate averaging argument.
