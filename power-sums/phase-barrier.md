# A limitation of polynomial filters for Sidon cubes

**Research draft, Erdős 1206(i).** Fix δ>0 and bounds on the number and degrees of ordinary real polynomials, and the number and degrees of polynomial sign tests. Form a set S in [1,N] by applying a Boolean combination of these tests to

    (n/N, {P₁(n)}, …, {Pₛ(n)}),

where braces mean fractional part. All coefficients and the Boolean rule may depend on N. If |S| ≥ δN, then for all sufficiently large N, S contains at least cN **vertex-disjoint** quadruples of distinct roots with equal pair sums of cubes. The positive constant and threshold depend only on δ and the complexity bounds.

Thus even sublinear deletions cannot repair such a filter. The result leaves arbitrary dense subsets, unbounded complexity and nested fractional parts open. It does not resolve [the full question](https://www.erdosproblems.com/1206). No priority claim is intended.

## A reusable criterion

The same conclusion holds for any family of ordered tuples of fixed length b with distinct positive integer entries, closed under common positive integer dilations, if for every Q one can find tuples with all entries 1 modulo Q and max/min arbitrarily close to 1. The constants here may also depend on the family. Conversely, for some positive density and some bounded complexity the conclusion fails if this condition fails. Choose a narrow fixed proportional interval with max/min below the forbidden ratio and restrict to 1 modulo Q. This is a positive-density filter of the indicated type containing no tuple.

## Clustered cube collisions

Choose k tending to infinity through 1 modulo Q. Put e=Q/k, h=1+6e² and

    P=(h⁶−1)/(12e)=3e+45e³+360e⁵+1620e⁷+3888e⁹+3888e¹¹,
    X=P+e,   Y=(P−e)/h.

Then X²−h²Y²=4Pe=(h⁶−1)/3. Expanding the cubes gives

    (1+X)³+(1−X)³=(h²+Y)³+(h²−Y)³.

Multiply all roots by D=k¹¹(k²+6Q²). This clears denominators, since D/h=k¹³ and Dh²=k⁷(k²+6Q²)³. Each integer is 1 modulo Q by the expansion above. The four unscaled roots are 1±4e+O(e³) and 1±2e+O(e²), hence positive, distinct and arbitrarily clustered. See [exact checks](phase_check.py).

## Proof of the criterion

Suppose a sequence of filters has density at least δ but maximum disjoint packing o(N). Pass to subsequences throughout, padding to fixed dimensions. Write aⱼ,N for the vector of degree-j coefficients of the P's, for j≥1. For every j, integer row h and positive integer q, arrange by diagonal extraction that

    Nʲ ‖q h·aⱼ,N‖

has a limit in [0,∞], with distance to the nearest integer. For each degree, the h with a finite limit for some q form a saturated subgroup of the integer lattice. Addition uses a common multiple, and any integer multiplier can be absorbed into q. By Smith normal form choose a fixed unimodular matrix with its first rows a basis for this subgroup.

After this change of coordinates at each degree, the first coefficients modulo 1 are of the form u/Q + b_N/Nʲ with fixed integers u, a common fixed Q, and bounded real b_N. This follows by fixing the nearest numerators modulo their denominators on a subsequence. Call the remaining rows free. Write zⱼ(n) for the vector of fractional parts of the free coefficients times nʲ.

**Distribution.** On every fixed residue class modulo Q, the points (n/N, (zⱼ(n))ⱼ) converge in distribution to uniform measure on the unit box. Indeed, test nonzero integer frequencies in the free variables on any fixed time interval of positive length. Expand the residue indicator in its finite Fourier series and subtract prefix sums. A sum of order N would give a polynomial exponential sum on a prefix of length comparable to N with nonvanishing normalized magnitude. By [Green and Tao, Proposition 4.3](https://arxiv.org/pdf/0709.3562#page=20), some bounded positive integer multiple of every nonconstant coefficient is within O(N⁻ʲ) of an integer in degree j. Here a large first Fourier coefficient violates equidistribution, and multiplying by the degree factorial converts the binomial basis to monomials. Multiply also by Q to remove the rational linear twist and pass to a fixed multiplier. At a degree with nonzero frequency this contradicts the free basis choice. The zero frequency gives the interval length by direct counting.

**A stable box.** Fix a residue r with conditional density at least δ on a subsequence. On it, every original phase is exactly the fractional part of a bounded polynomial in t=n/N plus a fixed integer linear combination of the free z coordinates. Indeed invert each unimodular matrix, use u rʲ/Q for the rational term, and reduce the constant term modulo 1. Split the finitely many possible floors by inequalities. Membership is now a bounded list of polynomial sign tests on the unit box in (t,z), with a fixed Boolean rule after extraction.

Pass to a subsequence fixing which tests vanish identically. Normalize every other polynomial by its positive coefficient norm and take coefficient limits. Each limit is nonzero, so its zero set has measure zero. Off the union of these zero sets and the box boundary, signs stabilize locally uniformly. The limiting accepted region has measure at least δ by the distribution just proved. In detail, discard small closed neighborhoods of the exceptional set, whose upper limiting mass is bounded by their measure. On the remaining compact set signs stabilize uniformly. Hence some open box about an interior point (t₀,z₀) is accepted for all sufficiently large members of the subsequence. This step allows even moving windows with mass near their original boundaries.

**Dilation.** Choose one fixed tuple Lᵢ as in the criterion, with A=min Lᵢ and ratios Lᵢ/A sufficiently close to one. Aim for m≡r modulo Q with

    m/N near t₀/A,    zⱼ(m) near z₀,ⱼ/Aʲ.

At the center, multiplication by Lᵢ sends these coordinates to (Lᵢ/A)t₀ and (Lᵢ/A)ʲ z₀,ⱼ, inside the accepted box. The same holds on a fixed open neighborhood by continuity, with no wrap at its image. The residue is unchanged and zⱼ(Lᵢm) equals Lᵢʲ zⱼ(m) modulo 1. Distribution gives Ω(N) such m. Every root belongs to at most b of the resulting tuples, so greedy selection loses at most b² candidates per tuple. This contradicts the assumed packing bound.

## Provenance

The construction investigator supplied the clustered identity and the normalization argument for moving tests. The coordinator developed the varying-coefficient lattice split and the general criterion. The analytic input is the cited quantitative Weyl theorem. The computational checks exercise the identity only. The argument is not Lean-verified.

## An explicit range for growing moduli

A shorter construction gives a bound even for a single residue class of a varying modulus Q. Fix 0<α<β≤1. For Q=o(N^(1/6)), every class in [αN,βN] needs Ω_{α,β}(N/Q⁶) deletions. This estimate has no uniform density consequence for Q tending to infinity.

Choose v=CQ+1 and u=v+12Q with C a sufficiently large fixed integer. Write

    F=(u⁴+u²v²+v⁴)/3,   G=Q²(u²−v²)/4,
    A=u(F+G),             B=v(F−G),
    x=Quv³,               y=Qvu³.

The four roots A±x and B±y are integers congruent to 1 modulo Q. For F, substitute u=v+12Q before dividing by 3. Directly,

    3(A²v²−B²u²)=12u²v²FG=Q²u²v²(u⁶−v⁶),

so (A+x)³+(B−y)³=(A−x)³+(B+y)³ by subtraction. With e=Q/v the roots divided by v⁵ expand as 1+(36±1)e+O(e²) and 1+(24±1)e+O(e²). They are positive and distinct, with max/min bounded strictly below β/α uniformly for C large. Their maximum H is O_C(Q⁵). If L is the minimum, dilate by every m congruent to the target residue in [αN/L,βN/H]. The length is at least a fixed multiple of N/Q⁵. This gives Ω(N/Q⁶) multipliers, and deleting any one root hits at most four of them.

## Stronger obstruction to linear pair covers

For the cube filters of the first paragraph, even after deleting o(N) roots, **any collection of two-element subsets of roots meeting every surviving collision has size ω(N)**. Here meeting means both elements of a chosen pair belong to the four roots. Thus the linear pair-cover strategy requires more general pools. The proof uses the same subsequence and stable box as above. Assume toward contradiction that along a subsequence a cover of size at most KN exists after the deletions.

**Many shapes with one ratio.** Choose the explicit quintic seed above for the fixed modulus Q of the stable box, with C large enough for the dilation argument and a strict margin inside the box. Keep u,v fixed. Write R=Av+Bu, S=Av−Bu, T=Quv. For coprime positive integers i,j near each other, both 1 modulo M=2uvQ, set

    A'=(R i²+S j²)/(2v),   B'=(R i²−S j²)/(2u),   T'=Tij.

The tuple A'±v²T', B'±u²T' is integral and congruent to the seed modulo Q. The difference of squares in the displayed identity for A,B scales by i²j², as does T², so this is again a collision. For i/j sufficiently near 1 it has the same strict ordering and clustering as the seed by continuity. Different reduced i/j give different shapes up to common scaling, since (A'v+B'u)/(A'v−B'u)=(R/S)(i/j)² and S is nonzero.

In each large dyadic shell D≤i,j<(1+η)D for a sufficiently small fixed η>0, there are Ω(D²) such coprime pairs. Indeed Möbius inversion gives main term (ηD/M)² times the product of (1−1/p²) over primes not dividing M, and error O_M(D log D) by counting each admissible multiple up to error one. Each tuple has maximum H=O(D²). Consequently the sum of 1/H over distinct shapes diverges.

**Uniform mass for each fixed shape.** Denote its entries by L₁,…,L₄. The allowed time coordinate m/N contains an interval of length at least c₁/H about t₀/min Lᵢ by the common strict margin. For the free variables consider the torus homomorphism

    (zⱼ)ⱼ ↦ (Lᵢʲ zⱼ)ᵢ,ⱼ  modulo 1.

Its image contains a point uniformly inside the four target boxes, by taking zⱼ=z₀,ⱼ/(min Lᵢ)ʲ as before. The pushforward of uniform measure gives at least c₂>0 to the boxes, uniformly in the shape. Indeed partition the ambient torus into a fixed number of cells of diameter smaller than the margin. One cell has mass at least the reciprocal of their number. Translate an image point in that cell to the chosen point by an element of the image. This preserves the pushforward measure and takes the cell's image points inside the boxes. With no free coordinates the mass is one.

Thus for each fixed shape the limiting lower count divided by N is at least c₃/H by equidistribution on m≡r modulo Q and openness. All constants are independent of the shape. Only a fixed finite list of shapes is used at a time, so no quantitative convergence rate in H is needed. Deleting o(N) roots kills o(N) dilations of that list. Distinct shapes and multipliers give distinct supports by the common strict ordering.

**Bounded pair multiplicity.** In every dilated support the two designated differences are in ratio v²/u². Write the roots in roles a,b,c,d with a³+b³=c³+d³ and a−c=(v²/u²)(d−b). Fix two distinct roots and their roles. If they form one designated difference, the other difference is fixed and nonzero, so the cubic equation determines the remaining positive pair uniquely by strict monotonicity of (s+h)³−s³ for fixed h>0. Otherwise substitute the linear relation into the cubic. The two unknowns have affine slope of absolute value u²/v² or v²/u², different from 1, so the leading cubic coefficient cannot cancel. There are at most three possibilities per role assignment and at most 36 supports per pair. Choose a finite list with c₃ times its reciprocal-height sum greater than 36K. This contradicts the cover bound.

This argument supplies no fixed rate of divergence for varying filters. For the full interval without phases, direct counting of multipliers through shells D≤c√N gives Ω(N log N) collisions. The pair obstruction alone gives no superlinear lower bound for **vertex** deletions.
