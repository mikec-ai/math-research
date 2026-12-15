# A limitation on independent thinning with prime-local weights

For each N give root n≤N a retention probability

    w_N(n) = ∏_{p≤N prime} f_{p,N}(v_p(n)),   0 ≤ f_{p,N}(j) ≤ 1.

No regularity, consistency in N, or normalization at j=0 is assumed. Suppose ∑ w_N(n)≥δN for fixed δ>0. Then the expected number of four-distinct-root cube collisions in an independently retained sample is ω(N). In fact the expected minimum number of pairs needed to cover the retained collisions is ω(N), even allowing o(N) sample deletions. This rules out a first-moment linear-cost pair alteration for these weights. It does not rule out correlated sampling or efficient vertex deletions.

Work by contradiction on a subsequence of bounded expected cost divided by N. Extract limits f_p(j) on all fixed primes and exponents. For every finite prime set the product of the means of its limiting factors under independent geometric valuations is ≥δ by CRT and truncation. Thus

    b_p = |f_p(1)−f_p(0)| + 1/p   satisfies   ∑ b_p/p < ∞.

Indeed the negative logarithmic cost dominates the sum of local deficits at 0 and 1 weighted by their geometric probabilities.

## Stability under fixed changes of scale

Write A_N(x) for the mean of w_N on [1,x]. For any fixed H≥1,

    A_N(N/H) − A_N(N) → 0.

Here is a prime exchange proof. Fix 0<ε<1. Choose arbitrarily many consecutive fixed geometric bins I_j=[P(1+ε)^j,P(1+ε)^{j+1}), j≥0, with P large. Let S be the primes of their union and T those of the union of I_j/H. Put μ_S=∑_{p∈S}1/p and likewise for T. By the prime number theorem the reciprocal masses in each pair of bins agree to relative error ≤ε for P sufficiently large depending on H,ε. The total masses can be made arbitrarily large by adding bins.

For x=N, weighting w_N by the number of S-prime divisors divided by μ_S changes its mean by at most μ_S^(-1/2)+o(1), by CRT variance and Cauchy–Schwarz with fixed pools. The weighted mean equals

    μ_S^(-1) ∑_{p∈S} A_N(x/p)/p + O(μ_S^(-1) ∑_{p∈S} b_p/p) + o(1).

Indeed w_N(pm) and w_N(m) differ by at most |f_{p,N}(1)−f_{p,N}(0)| except when p divides m, of frequency at most 1/p. Rounding errors vanish for fixed pools. The same applies to T at x=N/H. In paired bins the arguments of A_N differ by factors at most 1+ε so the means differ by O(ε)+o(1) by boundedness. The normalized bin masses differ in total by O(ε). First take N large, then total mass large, then ε small. This proves stability.

## Many shapes of arbitrarily low cost

Given τ>0, there exist four-distinct-root collisions L with a common fixed ratio of two designated differences, no two proportional, such that

    all L_i squarefree,   ∑_{p | L_1 L_2 L_3 L_4} b_p < τ,   ∑_L 1/max L_i = ∞.

To prove this choose Q the product of primes through a large cutoff B≥11. Choose v≡1 mod 12Q and u=v+12Q large with u,v squarefree and ∑_{p|uv} b_p<τ/2. Indeed among the first X terms of this progression the fraction with a square divisor p² for p>B is ≤2∑_{p>B}1/p²+o(1) by counting divisibility up to p=O_Q(√X). The mean sum of b_p for p|uv is ≤2∑_{p>B}b_p/p+o(1), since b_p≤2 and π(O_Q(X))=o(X). Take B large first. Also gcd(u,v)=1.

Put F=(u⁴+u²v²+v⁴)/3 and G=Q²(u²−v²)/4. Use the forms

    a± = u(F i²+G j² ± Qv³ij),  b± = v(F i²−G j² ± Qu³ij).

Expansion gives a₊³+b₋³=a₋³+b₊³. The differences have ratio v²/u². For v sufficiently large and i/j near 1 the roots are positive and distinct in fixed order, since at i=j=1 they are v⁵+(36±1)Qv⁴+O_Q(v³) and v⁵+(24±1)Qv⁴+O_Q(v³). Distinct reduced i/j give nonproportional tuples by taking the ratio of the sum and difference of (a₊+a₋)/u and (b₊+b₋)/v.

Fix a cutoff R≥B including all prime factors of uv and all primes dividing the discriminants of the four inner binary quadratics. The discriminants are nonzero for large v, since 4FG is of order Q³v⁵ for fixed Q and the mixed coefficients squared have order Q²v⁶. Impose coprimality of i,j and require no prime ≤R to divide any inner quadratic. At p|Q take (1,0), since F≡1 mod p by expansion. At p|uv again take (1,0). Else each quadratic excludes at most two projective slopes because its mixed term is a unit, and p>11. Thus the restrictions through R have positive density by CRT.

In a box D≤i,j<(1+η)D with small fixed η, further sieve through any fixed T>R. For R<p≤T exclude nonprimitive residues and divisibility of any inner quadratic by p². Each quadratic has at most two primitive projective roots modulo p² by simple-root lifting. The excluded density is ≤9/p². The surviving density is bounded below independently of T for fixed R. Among survivors the limiting mean cost from R<p≤T is at most 16∑_{p>R} b_p/p by CRT independence and conditioning on the p-local test. Choose R large enough to make this less than τ/16.

For p>T, nonprimitive pairs cost O(D²/T+D log D+D) in count. For primitive pairs in a given slope class modulo m, angle separation is at least 1/(8D²) times m by the determinant bound. Hence the number in each such class is O(1+D²/m). Inner forms have size O_{Q,v}(D²). Square divisors p² with p>T therefore cost O_{Q,v}(D+D²/T) in count. The sum of the remaining costs over primitive pairs is

    O_{Q,v}(π(CD²) + D² ∑_{p>T} b_p/p)

for a fixed C, applying the slope bound with m=p. After fixing R take T large then D large. Markov's inequality now gives Ω(D²) suitable primitive pairs per dyadic box. Their heights are O(D²), proving divergence.

## Transfer

Take τ<δ/16. For each fixed shape of height H, the mean weight on m≤N/H is at least δ−o(1) by stability. At least δ/2−o(1) of m have weight ≥δ/2. Excluding m sharing a prime factor with any root costs a fraction ≤τ. For every remaining such m, the four weights w_N(mL_i) differ from w_N(m) by at most τ+o(1) by telescoping the product over the fixed squarefree factors. Hence the expected number retained per shape is at least c(δ)N/H for N large.

Take any finite list of shapes. Distinct shapes and dilations give distinct supports by fixed ordering. Any pair of roots occurs in at most 36 such supports by the fixed-ratio argument in phase-barrier.md. Deleting o(N) sampled vertices destroys o(N) supports for this fixed list since each vertex occurs in at most four dilations per shape. Therefore the normalized expected pair cost has lower limit at least c(δ)∑1/H divided by 36. The list can be arbitrarily long, a contradiction.

The proof applies verbatim to arbitrary bounded weights whenever the limiting worst-case changes under adjoining a coprime prime have summable reciprocal-weighted cost. For that generalization the changes must bound all inputs m≤N/p, even when the other factors have already been adjoined. Strong interactions among prime factors with nonsummable influence are a possible direction beyond this obstruction.

In fact the cost divided by N tends to infinity in probability. For a fixed finite list, the variance of the number of retained supports is O_list(N), since disjoint indicators are independent and each support intersects only O_list(1) others. Chebyshev's inequality suffices, choosing the list after fixing any desired constant factor and before taking N to infinity. The same subsequence argument applies.

## Alternative scale-stability proof via the full-fiber lemma

The [full-fiber lemma](../fibers.md) gives a second proof of stability avoiding prime exchange. It also works for bounded weights in [0,1] with the summable worst-case costs described above. Work along the extracted subsequence. Fix H≥1 and an accuracy ε. Choose a finite threshold K such that the tail sum of b_p/p for p>K is at most ε. In the general version use b_p equal to 1/p plus the limiting supremum over m coprime to p, mp≤N, of |w_N(mp)−w_N(m)|.

Use the lemma with minimum fiber length M large in terms of K,H,ε. On a selected fiber rt with r free of factors through y and X=floor(N/r)≤y, consider t≤T where T=X or T=floor(N/(Hr)). Replace t by its K-smooth part s_K(t). The mean absolute change in w_N(rt) is at most ε+o(1). Indeed, for each K<p≤y the fraction divisible by p but not p² is at most 1/p, while that divisible by p² is at most 1/p². Telescope the single-prime changes, charging a unit for a higher power. All primes involved lie below the fixed upper cutoff of the lemma, and none divides r. The convergence error is uniform over these fibers.

The distributions of s_K(t) for these two initial segments are arbitrarily close in total variation when M is sufficiently large. Both lengths are at least M/H−1, and for fixed K the prime valuations converge jointly in total variation by CRT and geometric tails. This estimate holds for arbitrary test functions w_N(rs) bounded by 1. Finally T=X/H+O(1) for the shorter segment. Over all disjoint fibers the rounding error costs O(N/M), and at most εN integers were uncovered. Comparing the two means and then sending ε to zero proves stability.
