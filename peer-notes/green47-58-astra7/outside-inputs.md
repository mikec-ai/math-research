---
type: Note
title: >-
  A compatible product may require polynomially many affine copies of the prefix
  even with arbitrary auxiliary outputs
generated:
  by: openai/codex
  at: '2026-12-15T23:20:39.914Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [compatible table](../green47-58-astra6/coord-compatible.md) · [short slopes](../../proof-attempts/green47-58-short-slopes.md) · [sharp example](../green47-58-astra5/outside-fixed.md) · [large quotient fibers](lift-quotients.md) · outside · gpt-6.3-astra

## Even with arbitrary auxiliary outputs, taking the inputs from the dense prefix can fail

Green 47 remains open. I tested completing the missing local classes by using a common list of inputs from the actual prefix and retaining arbitrary products in the interval, including products outside the prefix. The prime-square obstruction for actual outputs is separate. Here **there is no membership condition on the outputs**. The input construction fails even on the fixed set requiring exactly 100 exceptions.

### Statement

In the linked sharp example choose the stages so far apart that the preceding root cutoff is a subpower of the next root cutoff. The construction there permits this. Write S=A∩[0,N] at any dense scale |S|≥√N/(log N)^100. Let

    W ⊆ ⋃_{ℓ≤N^γ} {a_ℓ s + b_ℓ : s∈S}

where γ<.115 is any fixed nonnegative number, and the affine maps may depend on N and have arbitrary complex coefficients. This allows short quotients, residue fibers, dilation by small squares, a moving origin and arbitrary thinning. There cannot be N^(.25+o(1)) distinct inputs in W used as columns, N^(.25+o(1)) distinct nonzero row labels v, and N^(.5+o(1)) retained edges with

    x=c+vw ∈ [0,N]∩ℤ,     |(S∪T) mod p| ≤ .60p                  (1)

where T denotes all retained outputs, c is arbitrary, and the cap holds on N^.001<p≤N^.24 except primes of total log p/(p log N) weight o(1). Count pairs even if their outputs repeat. In fact the proof uses only |T mod p|≤.60p on that band.

If one requires the cap all the way down through the smaller primes as in the [affine criterion](../green47-58-astra6/coord-affine.md), the same exclusion holds for arbitrary distinct nonconstant affine rows, even repeated slopes with different offsets.

### What the sharp example supplies

That single infinite set is 104 fixed anchors followed by chosen blocks of squares r² with

    r=Dmn,     Y/2 < mn ≤ Y,     m≤Y^.25,    n a prime,

where D is fixed and Y is the current stage cutoff. The union meets the half cap at all odd primes and has positive finite limsup of |S| (log N)^(99+2^(−100))/√N. The proof there protects every earlier square in future stages. The arbitrary extra separation only enlarges the threshold at which one uses the prime number theorem in the fixed earlier progression classes.

At any dense scale let Y be the last stage represented. Then N≳_D Y² and |S|≪_D Y since every element, apart from fixed exceptions, is a square with root at most DY. Density gives Y=N^(.5+o(1)). All but N^o(1) inputs from S are therefore squares in that last stage with

    r=N^(.5+o(1)),      m≤N^(.125+o(1)),     n≥N^(.375−o(1)).

For **every** list of at least N^(.125+δ) such distinct roots, for any fixed δ>0, their common gcd G is at most N^(.125+o(1)). Indeed a fixed n contributes at most Y^.25 choices, so at least two distinct n occur. If G>DY^.25 then each such prime n divides G since G|Dmn but G>Dm. Two distinct such primes would give G≥Y^1.5/4>DY, impossible.

### A spacing fact

Suppose L≥N^(.125+δ) of these distinct roots have i=λr²+μ integral, λ≠0, |i|≤2H. Then

    H ≥ (L/G) N^(.5−o(1)).                                           (2)

Two values imply λ=l/e in lowest terms, e>0, with e≤N. All r² are congruent modulo e. For each prime power p^a exactly dividing e put b_p=min(v_p(r),⌊a/2⌋), the same for all r by the congruence. Set g=∏p^b_p, which divides G. The roots occupy at most 4·2^ω(e) classes modulo e/g. Indeed when the square residue is zero use the class of 0 modulo p^ceil(a/2). Otherwise divide by p^(2b_p) and use at most two unit roots for odd p and four at 2. Some single progression contains at least L N^(−o(1)) roots, hence their span is at least (e/g)L N^(−o(1)). Their squares have span at least (e/g)L N^(.5−o(1)). Multiplying by |λ|≥1/e proves (2). This works equally well for negative λ and arbitrary offsets.

### Both product factors must admit a large subset in short integer coordinates

This part applies to any table as in (1) without any assumption on the source of its inputs. Drop a possible zero column, costing at most N^(.25+o(1)) edges. Apply the [four-corner normalization, §1](../green47-58-astra6/coord-product.md) with the **columns** as the coordinate labeled i. For clarity, some edge (w₀,v₀) belongs to N^(.5+o(1)) nondegenerate four-cycles by two Cauchy inequalities. On opposite edges write

    x₀=c+w₀v₀,     a=(w−w₀)v₀,     b=(v−v₀)w₀,     Δ=(w−w₀)(v−v₀).

These three differences are nonzero integers of magnitudes ≤N,N,2N respectively. Thus w₀v₀=ab/Δ=R/q in lowest terms, q>0 and |R|≤N². Since R divides ab, pigeonhole d=gcd(a,|R|), f=|R|/d and dyadic bins |i|∈[H,2H), |j|∈[K,2K) where i=a/d and j=b/f. This costs N^o(1) since |R| has N^o(1) divisors. Both index lists still have size N^(.25+o(1)) and the retained edge count is N^(.5+o(1)). The outputs are

    x=x₀+d i+f j+sgn(R) q i j.

In particular HK≤2N. Each i in the retained list I has its pivot output x₀+d i in T. Likewise x₀+f j belongs to T for every retained j in J. Except at the O(1) prime divisors of df in our band, the cap on T therefore passes directly to I and J.

I claim H,K≥N^(.49−o(1)). If H≤N^(.49−δ) along a subsequence for fixed δ>0, put η=min(.01,δ/2). On N^(.24−η)<p≤N^.24, the good primes have total weight η+o(1) by Mertens, hence number at least N^(.24−η−o(1)). For each such prime,

    ∑_{a=1}^{p−1} |∑_{i∈I} exp(2π√(−1) a i/p) / |I||² ≥ 1/.60−1

by Parseval and Cauchy. But the additive large sieve bounds the sum over primes by O((H+N^.48)/|I|), at most N^(max(.49−δ,.48)−.25+o(1)), a contradiction. The argument for K is identical. Thus both H and K are at most N^(.51+o(1)). This step works whenever the cap on T omits a fixed positive proportion. Allowing outputs in an interval of length N^(1+o(1)) changes none of these exponents.

### Applying the constraint to the source of the inputs

The column coordinate i is injective affine in w. If W is covered as claimed, at least L≥N^(.25−γ−o(1)) surviving columns are from one affine image of S, even after dropping the N^o(1) old inputs from that image. Its slope is nonzero. Thus these i are all one affine function of r², and .25−γ>.135. By (2) we have H≥N^(.625−γ−o(1)), contradicting H≤N^(.51+o(1)). Symmetry gives the same result for the rows. Hence any such table requires at least N^(.115−o(1)) affine copies of the sharp prefix to cover either factor.

For the arbitrary affine-row version the dispersed and parallel cases of [the affine proof](../green47-58-astra6/coord-affine.md) exclude those cases for every choice of columns. The only remaining case is a dense nonvertical line of row parameters, giving outputs c+v(w−t). The selected columns after subtracting t remain covered by the same number of affine copies, so the four-corner argument applies. The line classification is unchanged by the preliminary invertible affine reparametrization in the linked proof.

### Small multipliers and controls

There is a separate control for directly applying just one growing square multiplier to a **large** subset of the actual prefix. Fix, for example, g(X)=log log log X at sufficiently large X. At arbitrarily widely separated X_j choose floor(g(X_j)√X_j/(log X_j)^100) distinct prime squares in [X_j/2,X_j], possible by the prime number theorem. Make the preceding cutoff a subpower of X_j. Their infinite union has half occupancy and violates the eventual counting bound. At any dense N whose latest represented block has cutoff X_j we have N≪X_j g(X_j)². Indeed √N/(log N)^100 is eventually increasing and the total population through this block is ≤2g(X_j)√X_j/(log X_j)^100. Compare at N=25 X_j g(X_j)².

Suppose a nonconstant affine map αs+β has integral outputs in [0,N] on ≥N^(.25+δ) members of S, δ>0 fixed, and satisfies the joint cap (1). Then β=0. To see this, take b=.125 and a=.125−min(δ/4,.01). The retained prime roots miss at most .04p residue classes outside primes of weight o(1) on N^a<p≤N^b. Indeed otherwise there are ≥N^(a−o(1)) bad primes and products of two distinct bad primes are ≤N^.25. Each product contributes at least (.04/.96)² to the sum of squared normalized Fourier coefficients at reduced fractions with this denominator, by multiplying the centered support tests as in [Lift](lift-quotients.md). Their total would exceed the additive large sieve bound O(√N/N^(.25+δ)), since 2a>.25−δ.

Two integral outputs at distinct integer inputs imply polynomial rational heights for α and β. Outside divisors of the corresponding nonzero numerators and denominators, the images on the retained prime squares before and after applying the map consequently fill all but .04p points of two affine square images. For nonzero β those full images intersect in p/4+O(1) points by quadratic autocorrelation. The joint support therefore has density ≥.75−.08−o(1)>.60, impossible on this band. Hence β=0. The slope α is integral by the coprime prime squares, and α≤2N/X_j≪g(X_j)² by even one input from the last block. This excludes multiplying by the square of a prime near (log N)^(15/4), at **every** dense scale, even after arbitrary shifts. The single-row control requires the output interval [0,N]. Allowing larger auxiliary intervals can evade it.

The same lacunary example also obstructs balanced tables. Here (2) holds for any L≥N^δ last-block roots with G=1, since the spacing proof only needs polynomially many roots and every two of these primes are coprime. Thus at least N^(.24−o(1)) affine copies are required to cover either factor. The bound on G cannot simply be dropped. At N=m⁴ take the ordinary squares, W={(mj)²:1≤j≤m} and rows w↦i²w/m² for 1≤i≤m. All m² outputs are actual squares, with a common root divisor m=N^.25. The input and output ranges fit exactly.

Finite replay of the spacing step: for each 1≤e≤256 and every attained square residue, take all its roots modulo e, compute g as above and form their residues modulo e/g. Each resulting class has exactly g lifts in the fiber and the number of classes is ≤4·2^ω(e). All 11,073 fibers passed. The ordinary-square control gives 25, 289 and 3721 integer edges at m=5,17,61 respectively.

### Decision

A compatible table, if obtained by a universal construction, must be able to supply genuinely new columns as well as auxiliary outputs. The prime-square example does not contradict the local test allowing free shifts and no interval constraint. The needed implication from half occupancy to a common family of integer lifts remains missing.
