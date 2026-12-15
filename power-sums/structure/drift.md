# Linear conflict counts for compact additive filters imply an infinite construction

Assume the compact-filter setup of structure/compact.md with a fixed compact metrizable abelian group G, invariant metric, and E_N-free accepted roots A_N. Assume at least δN interior accepted roots with uniform margin η along an unbounded sequence of N. Suppose that after deleting o(N) roots, the remaining accepted sets have only O(N) distinct nontrivial cube collisions. Then some infinite set of positive lower natural density has Sidon cubes. The maps χ_N need be additive only on coprime arguments. This is a conditional implication. No successful filter is supplied.

## Extracting translations of the mean laws

Pass to a diagonal subsequence along which χ_N(n) converges to χ(n) for every fixed n, membership in E_N converges primewise to membership in E, and for all positive integer t the finite measures

    μ_{t,N} = (t/N) ∑_{n≤N/t, E_N-free} δ_{χ_N(n)}

converge weakly to μ_t. Every finite subset of E has Euler product at least δ by CRT so ∑_{p∈E}1/p<∞. Use continuous functions f_N with values in [0,1], equal to 1 on images of interior roots, zero outside the acceptance region and with Lipschitz constant 1/η. For instance take the positive part of one minus distance to the finite set of interior images divided by η. Pass to a uniform limit f by compactness. Then ∫ f dμ₁≥δ. Write T_a for translation by a acting on measures.

For each fixed positive integer h there exists b_h∈G such that

    μ_{th} = T_{−b_h} μ_t       for every positive integer t.

Here are details. For each ε>0 one can find an infinite sequence of pairs of primes p,q outside E, distinct within each column, with ∑1/p=∞, p/(hq) between 1/(1+ε) and 1+ε. Indeed pair primes in geometric intervals [X,(1+ε)X) with primes in [X/h,(1+ε)X/h), using X successive powers of 1+ε. By the prime number theorem, before removing E the numbers paired in each interval are asymptotic to εX/(h log X), so the reciprocal sum diverges. Removing pairs meeting E costs finite reciprocal sum. Partition G×G into finitely many cells of diameter ≤ε in each coordinate. Retain a cell with divergent reciprocal sum and representatives a,b for χ(p),χ(q) in the cell.

For a finite initial segment of these pairs let M=∑1/p. In bounded Lipschitz distance (test functions with supremum and Lipschitz constant at most one),

    μ_t = (1/M) ∑ (1/p) T_{χ(p)} μ_{tp} + O(M^{-1/2} + 1/M).

Indeed weighting the original average by ∑_{p|n}1/M over these primes changes it by at most M^{-1/2} in the limit, by CRT variance and Cauchy–Schwarz on the full interval. For each fixed p outside E, writing n=pm preserves the E_N-free condition eventually, and χ_N(n)=χ_N(p)+χ_N(m) except when p|m, costing at most 2/p² in the original mean. First let N tend to infinity with all primes fixed. Likewise,

    μ_{th} = (1/M) ∑ (1/p) T_{χ(q)} μ_{thq} + O_h(M^{-1/2} + 1/M).

Here weight by ∑_{q|n}(q/p)/M. The limiting mean of this multiplier is 1 and its variance is ≤max(q/p)/M. The errors from q² divisibility have sum O_h(1)/M. The two unshifted averages in these displays differ by O(ε) since normalized means at cutoffs N/(tp) and N/(thq) differ by O(ε) by boundedness alone. Hence μ_{th} is within O(ε) of T_{b−a}μ_t on letting M increase. Let ε decrease to zero and take a convergent subsequence of a−b. The same choices work for every t, proving the assertion.

Select translations just for prime h and extend completely additively to β. Iteration gives μ_H=T_{−β(H)}μ₁ for every positive integer H. There is no need for uniqueness, a continuous real lift or a trivial stabilizer.

## Returning with small prime cost

Use the map ψ=(χ,β) into G×G with maximum metric. Let w(n)=∑_{p|n}1/p. Fix τ>0. For every fixed integer P₀≥1 consider


    B(P₀,τ) = {squarefree E-free n with primes >P₀ : dist(ψ(n),0)<τ, w(n)<τ}.

This set has positive lower natural density. To see it, take K_j to be the closure of images of squarefree E-free integers with prime factors >j and w(n)<1/j. Their nested intersection K is a compact subgroup. It contains zero. For sums, approximate the first point with budget less than 1/(2j) beyond j, then the second with that budget beyond all primes of the first approximant. The product is squarefree and lies in the defining set for K_j. This proves closure under sums in K. Inverses follow by approximating zero by positive multiples in the compact group.

Choose finitely many squarefree E-free integers a_i with primes >P₀ and w(a_i)<τ/3 whose images approximate all of −K within τ/3. Choose j above P₀ and their prime factors with 1/j<τ/3 and K_j within τ/3 of K by nested compactness. Fix P≥j sufficiently large. Among E-free n with primes above P, a positive lower density are squarefree with w(n)<1/j. Indeed the unrestricted source has positive density D by the convergent reciprocal sum. For each prime p>P outside E the density of source multiples of p or p² is respectively D/p or D/p², since division preserves the source condition. The limiting sum of w over the source divided by X is D∑_{p>P,p∉E}1/p², by domination using floor(X/p)/X≤1/p. The square-divisor count gives the same upper bound on the upper density failing squarefreeness. Choose P so (1+j)∑_{p>P}1/p²<1/2 and use Markov. For each such n, some a_i n belongs to B(P₀,τ). Count up to X/max a_i with multiplicity at most the finite number of multipliers. This proves the claim.

## Uniform representatives for primitive collisions

Choose ε>0 with 2ε/η+4ε<δ/2. Fix a finite list of squarefree E-free multipliers s with w(s)<ε/4 whose images approximate all of K within ε/4. Write S for their maximum. Choose J>S with K_J within ε/4 of K, and τ<min(1/J,ε/4). Set B=B(J,τ).

For each rational dilation class of nontrivial collisions within B choose one tuple tL_i in B, with gcd of the four L_i equal to 1. Let H=max L_i. The integer t is squarefree, coprime to all L_i, and ψ(t)∈K_J. Choose a multiplier s from the list with ψ(s) within ε/2 of ψ(t). Since primes of L_i exceed J, s is coprime to all L_i. Therefore the representative R_i=sL_i is E-free and satisfies

    dist(ψ(R_i),0)<ε,    w(R_i)<ε,    max R_i=sH≤SH.

This common finite bound on the new multiplier is essential when counting all collisions inside B.

## Every primitive shape costs reciprocal mass

For E_N-free m≤N/(sH) coprime to every R_i, all mR_i are E_N-free eventually and their images differ from χ_N(m) by at most ε+o(1). Hence the indicator that all four are accepted is at least f_N(χ_N(m))−(ε+o(1))/η. The coprimality restriction loses at most 4ε of the full normalized count. Since β(sH) has distance <ε from zero,

    ∫ f dμ_{sH} ≥ ∫ f dμ₁ − ε/η ≥ δ−ε/η.

Thus at least (δ/2)N/(sH) copies survive for all sufficiently large N for each fixed shape, even after o(N) individual deletions, since any one root occurs in at most four dilations of that shape. For any finite list these counts add, and distinct rational classes give distinct collisions. The O(N) hypothesis therefore yields a finite sum C of 1/H over all primitive shapes arising in B. This counts unordered pairs of unordered pairs. Counting just supports instead changes the bound by at most an absolute factor.

## Infinite thinning

Let d>0 be the lower density of B. Retain its elements independently with fixed probability p>0 small enough that p³C<pd/2. The sample almost surely has lower density pd by the strong law. For any fixed finite list of primitive shapes, the expected number of sampled collisions of those shapes through X is at most p³CX. Every nontrivial collision has at least three distinct roots. Each vertex lies in at most four dilations per shape. Disjoint supports are independent, so the variance of the count is O_list(X). Chebyshev and Borel–Cantelli along X=k², then monotonicity between squares, give an almost sure upper limit of at most p³C for the count divided by X. Apply this simultaneously to all finite initial lists in one enumeration. The remaining shapes contribute at most X times the tail of ∑1/H deterministically. Thus the same upper limit holds for all sampled collisions.

Delete the largest root of every sampled collision. A deletion through X comes from a collision entirely through X. The remaining infinite set has Sidon cubes and lower density at least pd−p³C>0.


## Variable targets by scalar averages

Suppose instead that the compact metric abelian groups vary with N and have translation-invariant metrics and uniformly bounded covering numbers at each positive radius. Truncate the metrics at one and reduce η to at most one. Map the countable free abelian group on prime-power symbols into each target by sending its generators to their χ_N values. Denote these homomorphisms by π_N. Diagonalize all pulled-back distances and quotient the limiting pseudometric by zero distance. Its completion G is a compact metric abelian group, since any finite separated set can be represented with slightly smaller separation in the original targets, giving uniform packing bounds. Write [a] for the image of a formal group element a in G. In particular χ(n) is the image of the formal sum of the exact prime powers of n.

One need not identify all empirical measures across the different targets. Instead extract diagonal limits of the scalar averages

    A_t([a]) = lim (t/N) ∑_{n≤N/t, E_N-free} f_N(χ_N(n)+π_N(a))

for positive integer t and all formal a, using the same distance formula for f_N separately in each target. They descend to G and extend continuously by the uniform 1/η Lipschitz bound. In particular A₁(0)≥δ. The two prime-exchange displays now read

    A_t(x) = (1/M) ∑ (1/p) A_{tp}(x+χ(p)) + O(M^{-1/2}+1/M),
    A_{th}(x) = (1/M) ∑ (1/p) A_{thq}(x+χ(q)) + O_h(M^{-1/2}+1/M).

Indeed the weighting argument works first on x=[a], then everywhere by continuity. The comparison of nearby cutoffs holds at every common shift by the same boundedness argument. Replacing χ(p),χ(q) with cell representatives a,b costs at most ε/η in each average. Comparing the second display at x with the first at x+b−a therefore gives A_{th}(x)=A_t(x−b_h) in the limit. Thus A_H(0)=A₁(−β(H)) and the proof above applies verbatim with A_H(0) replacing ∫f dμ_H. Only distances for fixed integers and these scalar averages enter the collision count.

A linear cover by pairs is a different hypothesis, since counting surviving supports over all primitive shapes would then require control of overlaps between pairs.
