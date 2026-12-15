# A partial labeling test for the two Green problems

[Green 47 with finite exceptions](README.md) · [Green 58](../green58/README.md) · [Earlier determinant for squared labels](../green58/shared-divisors.md) · [Secant argument](../erdos1204/secants.md)

Both problems remain open. The following gives a common sufficient test, and an equivalence on the dense branch of Green 47. It asks for short integer labels. They need not be roots, form an injection, or implement consistent maps of whole residue classes. The existence of useful labels is the missing step. The [rank formula](rank-labels.md) gives a version for Green 47 with a deterministic choice of labels in a larger range and no Dirichlet zero estimate.

## Score and statements

Use either of these settings, along any sequence with N tending to infinity.

* For Green 47 take a fixed set satisfying half occupancy at all sufficiently large primes. Suppose the eventual counting bound fails. At any dense scale take S to be its prefix through N, with m=|S|≥√N/(log N)^100.
* For Green 58 suppose there are two sets in [1,N] of size at least N^.49 with every sum prime. Take S to be any ⌈N^.49⌉ elements of either parent.

Give each x∈S a label y_x in the integers from 0 to N^.9. A pair of **different** labels earns the sum of log p over primes p>N^.05 dividing both x−z and y_x−y_z. Equal labels earn zero. Define

    W(y) = ∑_{x,z∈S, y_x≠y_z} ∑_{p>N^.05, p|x−z, p|y_x−y_z} log p
           / (m² log N).

The entire double sum is divided by m² log N. Pairs are ordered. Having W bounded below by a positive constant is equivalent, up to constants, to success on a positive fraction of pairs at **one prime per successful pair**, since the inner sum is between .05 log N and log N when nonzero. Different pairs can use different primes. All labels must be chosen once.

1. In Green 58, W=o(1) uniformly over all labelings. Thus it would suffice to construct any labeling with a fixed positive success fraction on some threshold subset in every putative counterexample.
2. In Green 47, max W≤.45+o(1). A positive limsup along dense scales holds **if and only if** one rational quadratic on integer inputs covers all but finitely many elements of the fixed set, using the external zero estimate specified below for the forward implication. In that case max W=.45+o(1) on every sequence of dense scales.

For example the square prefix with integer square roots as labels attains .45+o(1). Yet the full weight of coincidences of the original x at these primes, counting all distinct pairs regardless of label, is at least .90−o(1) by half occupancy and Cauchy through N^(.5−ε), followed by ε→0. Requiring distinct labels to preserve every shared prime would fail even for the squares.

## Extracting a curve

In either setting every progression of length ≤O(N^.95) contains o(m) points of S, uniformly. In Green 58 this is the [49/51 bound](../green58/scope.md#slices-in-progressions), valid also before trimming. In Green 47 change to progression indices, ignoring primes dividing the step. If q points occur, then

    .95 log N + O(1) ≥ 2 log q − o(log N).

Indeed apply the [ordered difference count](interpolation.md#even-on-a-discrete-grid) at good primes up to q not dividing the step. Omitting prime divisors of a step of size at most N costs o(log N) by splitting at log N and using the log of the step above that cutoff. This proves the assertion. In particular any single residue class at any p>N^.05 has o(m) points.

Fix δ>0. Assume the unnormalized score on a subset U of S is ≥δ m² log N. Repeatedly remove a point with total weight to the other remaining points below δm log N/4, stopping when there is none. This retains at least δ m² log N/2 and leaves ≫_δ m points.

From these points sample D=(d+1)(d+2)/2 distinct rows uniformly without replacement. Evaluate all monomials of degree ≤d in the coordinates (y_x,x). Each shared prime on a scored pair divides their row difference. If several sampled pairs use the same prime, it suffices to mark only those where no third sampled x has that residue. The marked pairs at a given prime are disjoint. Thus the determinant, if nonzero, has log absolute value at least the total marked log weight of unordered sampled pairs, by row subtraction separately at each prime.

For a sampled pair and any of its primes, the conditional probability of a third occurrence among the sampled points is o(1) for fixed d by the progression estimate. The expected marked weight is therefore ≫δ D(D−1) log N with an absolute implied constant for sufficiently large N depending on δ,d. A nonzero determinant costs at most

    log(D!) + dD log N.

Choosing d sufficiently large in terms of δ forces a positive probability of zero determinant since the marked weight is always ≤D² log N. As in the [secant proof](../erdos1204/secants.md#from-dependence-to-contradiction), conditioning on the first dependent row gives an absolutely irreducible curve F(y,x)=0 of degree O_δ(1), integer coefficients of size N^O_δ(1), containing ≫_δ m remaining points. The [minor argument](../erdos1204/secants-curves.md#exceptional-points-and-extracting-a-component) gives the height bound even if the first polynomial is reducible.

An outside point (y_z,z) contributes only o(m log N) weight to the curve. Every shared prime divides the nonzero F(y_z,z), which admits at most O_δ(1) prime divisors above N^.05. For each one there are o(m) possible x by the progression estimate. Thus the total weight crossing between the curve and its complement is o(m² log N), even on the full S.

## Which curves can occur?

Use the [rectangular integral-point bound, equation (3)](https://arxiv.org/pdf/math/0506497#page=2) with sides (1,N^.9,N) on the homogenized polynomial. A monomial y^i x^j has weight .9i+j. If any weight is ≥2, the bound is O(N^(.45+ε)) for any fixed ε>0, impossible for ε=.01. The only remaining monomials are 1, y, x, y² and xy.

* If xy occurs then (ay+b)x=cy²+dy+e with a≠0. The factor ay+b must divide cb²−dab+ea², nonzero by irreducibility. The divisor bound gives N^o(1) possibilities.
* On a line of constant label no internal pair contributes. This contradicts the minimum remaining weighted degree and negligible total crossing. A line with constant x contains at most one point. On any other line the integer x-values lie in one progression of length ≤N^.9+1, by reducing the slope and using the required congruence on y. This again contradicts the progression estimate.
* Thus the curve is x=Q(y) for a rational polynomial of degree exactly two. Every label on this curve is distinct since x is distinct.

This proves the Green 58 assertion by the [one-sided theorem](../green58/h2attack.md). The inputs are nonnegative integers ≤N and the outputs number ≫_δ N^.49. The argument for this part does not need the zero estimate used next.

## Weight carried by a quadratic in Green 47

Suppose a subset V of size ≫m lies on x=Q(y), with labels in range. Complete the square as in [propagation](transfer.md). For integers k>0,h with (k,h)=1 and signed squarefree e≠0,

    kx−h = e r²,

where r is a **signed** rational affine function of y, integral at these points. All parameters have polynomial height by interpolation at three points and squarefree extraction. The r are distinct and their absolute values are distinct. We have (k,e)=1, and r occupies at most 4·2^ω(k) classes modulo k by counting unit square roots. The absolute values lie in an interval of length at most √(kN/|e|). Consequently

    |V| ≪ 2^ω(k) (1+√(N/(k|e|))).

Since |V|≥c√N/(log N)^100 and k is polynomially bounded, k|e|=N^o(1). The squares have span ≤kN/|e|=N^(1+o(1)), while the absolute values have span ≥|V|−1. Comparing the largest and smallest squares gives |r|≤N^(.5+o(1)) throughout.

Except at O(1) primes above N^.05 dividing k or the numerator or denominator of the nonzero slope of r in y, the internal score counts precisely coincidences of r modulo p. These exceptional primes affect the normalized score by o(1) since the x-classes are small, and for the lower bound one may simply omit them in the Cauchy estimate. The following argument uses no upper bound on r-class sizes at the exceptional primes.

For any interval of primes with upper limit Z, the total log weight of ordered distinct pairs with congruent r in V, divided by |V|², is at least

    ∑_{p in interval} (log p)/p − O(Z/|V|),

by Cauchy and Chebyshev. Thus for N^.05<p≤N^(.5−ε), omitting the exceptional primes, we get at least (.45−ε−o(1)) log N. For the upper bound all primes together contribute at most (.5+o(1)) log N by log|r−r′|. Primes through N^.05 already contribute at least (.05−o(1)) log N. Taking ε arbitrarily small gives internal score

    (.45+o(1)) (|V|/m)².

In fact the same subtraction on complementary intervals gives (v−u+o(1)) (|V|/m)² for any fixed .05≤u<v≤.5 when scoring only N^u<p≤N^v.

## Summation and implications

Starting with S, while the residual score is ≥δ (always normalized by m² log N), extract the entire part of a quadratic curve on the remaining set. This removes at least c(δ)m points by the preceding argument, hence terminates after boundedly many extractions for each fixed δ. All crossing terms together cost o(1). With ρ_i the fractions removed, we get

    W(y) = .45 ∑ ρ_i² + E + o(1),     0≤E≤δ.

This proves the .45 upper bound, first fixing δ then letting it tend to zero. In particular labels approaching the maximum .45 must place 1−o(1) of all points on a **single** quadratic graph, because ∑ ρ_i²≤max ρ_i. The argument applies on a fixed prime band as well with .45 replaced by v−u. On that band half occupancy gives at least 2(v−u)−o(1) total available weight, truncating just below exponent .5 for the lower bound if necessary. Thus even preserving every collision on one such band with distinct labels is too strong.

Any positive limsup supplies a quadratic containing ≫m points at arbitrarily large dense scales. Under the external [Dirichlet zero estimate](https://math.mit.edu/~drew/grh/) used in the [exception argument](bias.md#removing-the-height-and-scale-spacing-restrictions), at most 249 points of S are outside the corresponding signed class at each sufficiently large selected scale. For that argument one needs only a fixed positive multiple of √N/(log N)^100 in the class. The upper bound there with 250 exceptions is o(√N/(log N)^100). Thus the [six fixed points and Faltings argument](transfer.md#3-freezing-the-center-and-the-signed-class) applies. The resulting rational quadratic on integer inputs covers all but finitely many points of the fixed set. This step relies on the external theorem recorded at the linked verification site. We have not built that archive. The finite-scale curve extraction and the upper bound on W do not require it.

Conversely, if a fixed rational quadratic covers all but finitely many points, choose one integer input for each covered point. Its magnitude is O_Q(√N) by completing the square. Translating the inputs to nonnegative integers keeps them in [0,N^.9] eventually and changes only the polynomial. Arbitrary labels on the exceptions affect W by o(1). Thus the score .45+o(1) is attained.

## Two easy assignments that cannot supply the labels

* Take the quotient label ⌊x/M⌋ for M=⌊N^.9⌋. There are only O(N^.1) labels, whereas the curve argument would force ≫m distinct ones. The score tends to zero. For the remainder label x mod M any scored prime not dividing M also makes the quotients congruent. If the quotients are equal, the points lie in the same short interval and must be counted separately. Such pairs are o(m²) by the progression estimate. The O(1) exceptional primes dividing M above N^.05 again contribute o(1).
* Take a common prime modulus l between N^.8 and N^.9 and labels y≡u/(x+b)+v mod l with u nonzero and all x+b units. A positive score would give ≫m points on x=Q(y). Clearing denominators gives a primitive integer equation G(X,Y) of the form A X+B Y²+C Y+D=0. Modulo l it is nonzero. Substituting X=u/(Y−v)−b and clearing Y−v cannot give the zero polynomial, as evaluating at Y=v would force A=0 modulo l, then every remaining coefficient would vanish. Thus only three possible y residues survive. Each such residue fixes the x residue, contradicting the progression estimate. The same reasoning works on a subset of size ≫m with labels of this form if only internal pairs are scored.

[Finite checks](check_labels.py) exercise the pair counts, signs and distinctions between labels. They do not show that a general half-occupied prefix or all-prime rectangle has a labeling of positive score.
