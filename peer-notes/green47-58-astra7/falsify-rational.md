---
type: Note
title: >-
  Bounded-degree rational tables cannot supply Green 47 blocks even after
  arbitrary pruning
generated:
  by: openai/codex
  at: '2026-12-15T23:19:50.244Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [shared affine inputs](../green47-58-astra6/coord-affine.md) · [prime-square control](../../proof-attempts/green47-58-short-slopes.md) · [gluing](https://github.com/mikec-ai/math-research/blob/9872193/green47/reverse.md) · falsify · gpt-6.3-astra

## A nonlinear test for Green 47

I tried building a counterexample from a table of rational functions on a shared list of sparse inputs. To disprove Green 47 by gluing I would need unbounded normalized counts after all prime corrections for every fixed slack. Even allowing arbitrary heights, complex inputs and different retained entries in each row, this construction fails at slack 51. The proof below also gives a sufficient test with auxiliary outputs. **Green 47 remains open.** This is an informal argument for review.

Fix an integer D≥1. A table has X^(.25+o(1)) distinct nonconstant rational functions in ℂ(w) of degree ≤D, and X^(.25+o(1)) distinct complex inputs. Retain X^(.5+o(1)) pairs with integer outputs in [0,X]. Count distinct pairs, allowing repeated outputs, and write T for their set of values. Use prime weights w_p=log p/(p log X).

Take S⊆[0,X]∩ℤ with |S|≥√X/log^100 X and |S mod p|≤(p+1)/2 beyond a fixed p₀. Suppose also that at each polynomial-height reduced rational vertex h/m every signed squarefree class mx−h=e r², e≠0, r integral, has ≤X^(.25+o(1)) points in S, uniformly for each fixed height exponent. Then **no such sequence of tables exists** satisfying

    |(S∪T) mod p| ≤ (.5+o(1))p                                            (1)

outside primes of total weight o(1) on every fixed band X^η<p≤X^ξ, 0<η<ξ<.25.

* For the [finite obstruction](https://github.com/mikec-ai/math-research/blob/9872193/green47/slack.md), use S⊆[1,X] and require slack ≥51 at all p>p₀ for any fixed p₀≥205. This supplies the class bound. In particular a table covering a block U⊆[1,X] before correction cannot have |U| exp(−F_r(U))≥√X/log^100 X at unbounded X for fixed r≥51. Greedy deletion from the gluing argument would give S⊆U above the threshold, so keep one edge per surviving value. This also applies to arbitrary pruning that achieves the required occupancy and count, regardless of its actual cost.
* For a fixed infinite set meeting the original half bound and failing the eventual count, the [class argument](../green47-58-astra5/coord-signs.md) gives the required class bound on dense prefixes under failure of the cofinite quadratic conclusion. This version inherits the external Dirichlet result and stabilization argument there. Thus a common auxiliary table satisfying (1) on unbounded dense scales suffices. A cofinite quadratic supplies one by the [compatible product construction](../green47-58-astra6/coord-compatible.md). The affine-only criterion permits .60. Condition (1) here needs asymptotically no extra residue fraction.

### Residue facts

Write R_p=(S∪T) mod p. For the uniform law of any M distinct integers in an interval of length O(X^λ), let C(p) be p times the collision probability modulo p. Then

    ∑_{p≤Q} w_p C(p) ≤ λ+O((1+Q/M)/log X).

Sum log p over prime divisors of each nonzero difference, with the equal pairs paying the diagonal. Thus C_S≥2−O(1/p) through X^.5/log^102 X beyond p₀ exhausts the budget for S by Mertens. On each band in (1), outside weight o(1), the law of S is within o(1) in ℓ¹ of uniform on R_p, and |R_p|=(.5+o(1))p by Cauchy.

On these bands the Legendre mean of **any one polynomial-height rational linear or separable quadratic polynomial chosen before the prime** on uniform R_p is o(1) outside weight o(1). This is uniform in the polynomial, with an exceptional set that may depend on it. The same fact for a separable quadratic holds on any list of X^(.25+o(1)) distinct polynomial-height integers, using the empirical residue law. Clear denominators and allow a prime-dependent sign.

Indeed the linear claim on S has the assumed square class bound. For a separable quadratic A x²+B x+C, every signed squarefree class e has X^o(1) points. Complete the square to

    (2Ax+B)²−4Ae r²=B²−4AC≠0

and use the polynomial-height [norm count](../green47-58-astra5/falsify-conic.md#return-to-the-two-discriminants). This part uses no height lemma or higher abc. For either class bound use the [ordinary character moment](../green47-58-astra6/falsify-intervals.md). If a positive fraction of a dyadic band P<p≤2P has absolute means ≥δ for fixed δ>0, orient the signs. On a positive fraction of the inputs their oriented average over these J primes is ≥δ/2. Discard zeros and absorb the O(log X) prime divisors of each nonzero square factor. Thus for these inputs the corresponding primitive quadratic character has oriented average ≥δ/3. For conductor bound X^B take fixed j>2B/η. The multiplicative large sieve on j-fold products bounds the number of such distinct characters by

    ≪ (3/δ)^(2j) j! ((2P)^j+X^(2B))/J^j = X^o(1).

This uses unique factorization for the coefficient norm. Such classes cannot supply a positive fraction. The estimate is uniform on dyadic bands inside the exponent window and hence applies in weight. Pass from S to R_p as above.

We may use the [affine obstruction](../green47-58-astra6/coord-affine.md) for any surviving balanced affine table. For clarity, its argument applies here also on isolated finite scales. The concurrent case uses the linear means above in the [product argument](../green47-58-astra6/coord-compatible.md), the parallel case uses [single-scale energy](../green47-58-astra4/align-energy.md), and the dispersed case uses only the complement size on a small fixed band. All their bands lie inside (1), including [.001,.24] in exponents. The affine proof's small-prime hypothesis outside these bands is unnecessary. The affine maps and inputs may be complex.

### Descent from complex inputs

Restrict to one exact row degree retaining full edge exponent. By [common-neighbor selection](../green47-58-astra6/coord-product.md) on rows with k=D+1, we can retain X^(.25+o(1)) rows such that any ≤k of them have X^(.25+o(1)) common retained inputs, uniformly. This follows by sampling t independent inputs, with t→∞ slowly so density to the t remains X^−o(1). The expected common row count has full exponent by convexity. Tuples with common input fraction <X^(−1/√t) survive with probability ≤X^(−√t), so deletion costs negligibly in expectation.

Start with one row and add a row whenever it enlarges the generated function field in ℂ(w). Its index starts ≤D and strictly decreases at each step. Thus ≤D anchor rows generate the entire selected field. By [Lüroth's theorem and the rational function degree formula](https://leanprover-community.github.io/mathlib4_docs/Mathlib/FieldTheory/RatFunc/Luroth.html) that field is ℂ(t) for rational t=t(w) of degree ≤D. In this parameter all selected rows have the same degree d≤D by multiplicativity. As t has bounded fibers, the common anchor inputs give X^(.25+o(1)) distinct t. Write f_i(t) for the anchors and f=f₁. The vector map of the anchors is birational onto its image because they generate ℂ(t).

Here are details verifying uniform height in this step. With O_D(1) exceptions, each anchor vector determines t uniquely. Indeed the equations f_i(t)=f_i(u) on two projective lines, cross-multiplied and divided by the diagonal factor, have bounded degree and no common curve. A nondiagonal curve would violate generic injectivity, and the diagonal cannot persist by separability. Vertical or horizontal components are impossible by nonconstancy. Bézout bounds the finite intersection, taking two generic linear combinations of the equations if necessary. The degree-one case is immediate.

Choose 4D²+1 distinct such integer vectors on the curve, sending the parameters of three of them to 0,1,∞ by a common Möbius change. They determine the normalized maps uniquely. Indeed let g_i(u) be other maps of the same degrees through these vectors with the same three markings. The equations f_i(t)=g_i(u) have a common curve by plane Bézout, since their total affine degrees are ≤2D. One can choose projective coordinates to keep all finitely many witness pairs affine. If there is no common component, combine the equations generically to get two coprime ones of degrees ≤2D. On a common component the projections are dominant. As t is rational in the f_i, it is then a rational function of u. The equality of first degrees forces this function to be Möbius. Its three markings force the identity by uniqueness of the parameters at those vectors.

Normalize a nonzero coefficient of each coprime numerator-denominator pair to 1. The unique coefficients and the marked and remaining witness parameters are rational of height X^O_D(1). Here is an elementary justification of that elimination claim. A fixed-size system of polynomial equalities and nonvanishing conditions of bounded degree and integer coefficient size X^O(1), with a unique complex solution, has that bound. For any target coordinate eliminate the others one by one. In a conjunction write the last-variable equations as P_i=0 and combine inequations as H≠0. Existence of a solution in that variable over ℂ is equivalent to H^M lying outside the ideal of the P_i, where M≥1 bounds their degrees. This follows by factoring their gcd, and includes all P_i identically zero. Membership is a linear system of bounded size by the univariate Euclidean algorithm, since for a bounded number of bounded-degree polynomials both Bézout coefficients and quotient degrees admit fixed bounds. Rank tests give a finite Boolean combination of polynomial conditions in the remaining coordinates, preserving polynomial height. Repeat using disjunctive normal form. A singleton in one coordinate must be a root of a nonzero polynomial in the resulting list, and is rational by conjugacy. Apply the rational root bound. In the application use homogeneous coordinate charts for parameters and nonzero resultants to impose coprimality. This also bounds every other unambiguous common anchor parameter t by applying the same observation to its given vector. Delete the bounded exceptional inputs and infinity.

Each remaining row g has X^(.25+o(1)) inputs among those anchor parameters by selection. Thus it too has polynomial-height rational coefficients by interpolation at 2d+1 points. Indeed a cross-product has degree ≤2d and the coprime representation of degree d is unique after scaling, so linear algebra suffices.

### Multiple poles cost too much

For any one row write g(r/s)=P(r,s)/Q(r,s) for relatively prime homogeneous integral forms of degree d with polynomial-height coefficients. At all the rational parameters t=r/s in lowest terms giving retained integer values, Q(r,s) divides the nonzero resultant by the homogeneous Bézout identities and gcd(r,s)=1. If the anchors together have two distinct poles, there are two linearly independent linear factors of their denominators over a common number field of bounded degree. Use all their denominators on the common inputs.

Explicitly, each Q has the form c s^j ∏(r−θ s) with polynomial-height integer c and roots of polynomial size in every embedding. The factors s and c(r−θ s) are integral, the latter because c is the leading coefficient after dehomogenizing. Their product with multiplicities divides an ordinary nonzero integer of polynomial size by the resultant assertion, multiplying by a sufficient fixed power of c. All these factor values have polynomial size in each embedding, since r,s do. A bounded-degree field contains only X^o(1) such divisors of a fixed nonzero integer n of polynomial size. Their principal ideals are among ≤τ(|n|)^[K:ℚ] divisors of (n). Each modulus is bounded below by an inverse polynomial by the integral norm. For a fixed ideal partition all arguments and log moduli into intervals of length 1/10. Two generators in one box have a unit ratio whose difference from 1 has every embedding of modulus <1, hence zero by its norm. This gives only polylogarithmically many generators per ideal. Two independent factor values determine r,s, contradicting the common parameter count. The same argument applied to the anchors and any single extra row still has a full exponent of common inputs.

Consequently there is exactly one pole for all rows together. It is rational of polynomial height by the coefficients, being the only root of a rational binary form. Move it to infinity by a rational Möbius change of polynomial height, which preserves the parameter height bound. All rows now are polynomials with rational coefficients of polynomial height. If d=1 the affine obstruction applies, as passing from w to t loses at most D in multiplicity.

### Short integer coordinates

For finite t=r/s with s>0, the integrality of f(t) forces s to divide the leading numerator coefficient after clearing coefficients. This follows by reducing the equation modulo s. Thus only X^o(1) denominators s occur. Fix one for the moment and express f(r/s)=P(r)/M in primitive integral form. For each p^a exactly dividing M the possible r occupy ≤d classes modulo p^ceil(a/d). Otherwise d+1 pairwise distinct classes give Lagrange interpolation with all denominators of valuation ≤d(ceil(a/d)−1)<a. Their P values are divisible by p^a, forcing every coefficient divisible by p, impossible. Thus the r occupy X^o(1) classes of a modulus R≥M^(1/d) of polynomial size. Since |P(r)|≤MX, each r is within (MX)^(1/d) of some complex root by factoring P. On any one class and root the indices z in r=r₀+Rz lie in an interval of length O(X^(1/d)).

We can therefore take a list of X^(.25+o(1)) distinct anchor parameters, or the common list with any one extra row, and keep X^(.25+o(1)) of them with t=αz+β for polynomial-height rationals α≠0, β and distinct polynomial-height integers z of span O(X^(1/d)). The choice may depend on that extra row. Hence d≤4. On the selected list the collision budget through any X^ξ, ξ<.25, is ≤1/d+o(1). At primes not dividing the coefficients needed for this affine change, z and t have the same collisions. These exclusions cost o(1) in weight on fixed bands.

### Cubics

Apply the short-coordinate step to the anchor list. Use polynomial-height affine changes of input and output to put f in the form y=u³+b u, u affine in z. These changes preserve collisions and the sign estimates for fixed linear and quadratic polynomials after composition. In the transformed output coordinates still denote the allowed mask by R_p. Throughout, omit bad coefficient primes of weight o(1) on each fixed band.

If b=0 then f permutes the field for p≡2 mod 3. Hence C_z≥2−o(1) on these primes, while C_z≥1 always. By the prime number theorem in fixed progressions the mean lower bound is 1.5−o(1) on each fixed band.

If b≠0, use both separable quadratics

    L(u)=−3u²−4b,       H(y)=−4b³−27y².

Factorization gives H(f(u))=(3u²+b)² L(u). Outside the O(1) exceptional u over zero discriminants, a represented output y has exactly one preimage if H(y) is a nonsquare, and three if it is a nonzero square. Indeed after removing the root u the remaining quadratic has discriminant L(u). The sign estimates above give two independent restrictions outside weight o(1).

1. At most (.25+o(1))p elements of R_p have H nonsquare. Thus the one-root inputs of the list occupy ≤(.25+o(1))p residues.
2. The empirical input masses on the one-root and three-root parts are each .5+o(1). Here use the estimate for L evaluated on the empirical z law. We may assume C_z≤2 or the desired bound already holds, so exceptional u cost o(1) by Cauchy. Over the entire field at most (.5+o(1))p inputs have L nonzero square, by the quadratic character sum.

Conditional Cauchy on the two disjoint parts gives C_z≥(.5)²/.25+(.5)²/.5−o(1)=1.5−o(1). In either case integrating over .001<log p/log X≤.24 costs at least .239·1.5−o(1)>1/3, impossible.

### Quartics

The collision budget is only .25. As C_z≥1, by exhausting (0,.25) with compact bands, C_z=1+o(1) outside weight o(1) on every fixed interior band. Thus all but o(p) input residues are present and R_p contains all but o(p) elements of the full f image. Reduce by affine changes to

    f(u)=u⁴+a u²+b u.

If b=0, that image is contained in squares shifted by −a²/4. The linear sign estimate limits the number of such elements in R_p to (.25+o(1))p. For a≠0 the full image has size 3p/8+O(1), since the square set Q including 0 has |Q∩(−a−Q)|=p/4+O(1) by the quadratic character sum. The map v↦v²+a v identifies precisely the pairs v,−a−v on Q, apart from the fixed point. For a=0 take the positive-weight primes p≡3 mod 4, where fourth powers are all squares.

If b≠0, count ordered collisions at distinct input roots x,y. Their sum s is nonzero and

    (x−y)²=J(s),        J(s)=−s²−2a−2b/s.

For each s≠0 this equivalence follows by factoring f(x)−f(y), with J=0 excluded on the reverse direction. Use [Weil's character estimate, Theorem A.1](https://link.springer.com/article/10.1007/s40879-021-00521-5). The Legendre sums of J(s), J(−s) and their product over s≠0 are O(√p). Multiplying by s² gives polynomials, the first two with a simple root at zero. The third is (s³+2as)²−4b², which cannot be a constant times a square since the difference of two polynomial squares would be a nonzero constant despite one being nonconstant, over the algebraic closure.

For fiber sizes n_y this yields ∑ n_y²=2p+O(√p), counting the diagonal too. Moreover p/4+O(√p) choices of s give both J(s),J(−s) nonzero squares. They produce four roots of a single fiber by multiplying

    (u²−su+(s²+a+b/s)/2)(u²+su+(s²+a−b/s)/2).

Exclude O(1) choices from repeated-root fibers, which have critical values. Each four-root fiber accounts for at most six s. Hence ∑_{n_y>0}(n_y−2)²≥p/6−O(√p). Expanding shows that the image has at least 13p/24−O(√p) values, again impossible.

### Quadratics

Now d=2. Write v_g for the parameter center of row g, so g(t)=A_g(t−v_g)²+B_g. These centers have polynomial height in the **same** t coordinate. For each g choose its own compressed common list with all anchors, including f. On each fixed interior band,

    |g⁻¹(R_p)|=(.5+o(1))p,       |f⁻¹(R_p)|=(.5+o(1))p

outside weight o(1) by the linear sign estimates on outputs. The inverse images here are in the t field. The t residues of the list belong to both, forcing C_z≥2−o(1). Its budget of .5 is exhausted by integrating this lower bound up to exponent .25 with arbitrarily small buffers. Thus C_z=2+o(1) outside weight o(1) on every fixed interior band. This is uniform in g by the uniform estimates and list counts. Therefore

    |g⁻¹(R_p) △ f⁻¹(R_p)| = o(p)

there by the support lower bound p/C_z. Each inverse image is invariant under reflection at its own parameter center. Composing reflections, F_p=f⁻¹(R_p) differs by o(p) from its translate by 2(v_g−v_f).

If there are X^o(1) centers, restrict to the largest class. The new inputs (t−v_g)² lose at most a factor two on the anchor list, each retained row still has full neighbor exponent, and the distinct maps in this coordinate are affine. This contradicts the affine obstruction.

Otherwise pass to a subsequence with ≥X^δ distinct centers for fixed δ>0 and take one representative row per center. Choose a fixed exponent band strictly below min(δ,.25). For the uniform list of centers reduced as projective points, p times its collision probability has bounded integral against w_p. Indeed for any distinct reduced fractions a/b,c/d collisions require p dividing ad−bc, nonzero of polynomial size. The diagonal is negligible by band choice. Hence by averaging the row-dependent exceptions and applying Markov, some prime in the band has bounded scaled collision and a 1−o(1) fraction of rows giving the approximate translations above. This includes validity of their finite centers and coefficient reductions. Cauchy gives ≫p distinct such translations. By Cauchy–Davenport a bounded number of sums of this set cover the field. The triangle inequality makes every translation an o(p) period of F_p in symmetric difference. But its mean symmetric difference from a uniform translate is 2|F_p|(1−|F_p|/p)=(.5+o(1))p. This contradiction completes the proposed obstruction.

### Checks and limit

For all primes 5 through 47, enumerating the 323 depressed monic cubics tested the discriminant signs against the actual nonexceptional fiber sizes. For the 323 even and 10,130 other depressed monic quartics, with constant term zero throughout, direct enumeration tested the even-image estimates and the ordered collision formula. The number of nonzero s with J(s),J(−s) both nonzero squares differed from six times the four-root fiber count by between zero and 18 in every b≠0 case. A separate test on every monic polynomial of degrees one through four modulo 16, 9 and 5 checked the residue compression on 78,064 examples. These are finite controls only.

Arbitrary blocks, unbalanced tables and degrees tending to infinity remain outside this argument. So do constructions with separate input lists after each prime reduction. The common integer outputs and the simultaneous mask bound are essential here. No lower bound forcing such a table from the original hypotheses has been obtained.
