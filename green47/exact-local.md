# Exact local affine square containment at dense scales

This argument combines the amplified one-sided part of [OpenAI, The additive indecomposability of the primes, §3, equations (3.2)–(3.30)](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=8) with the Green 47 phase investigator's exact local globalization argument. We invoke the indicated intermediate estimates of the preprint, **not** its statement about prime coverage. This is an informal reduction using that external proof.

**Claim.** Suppose A is a set of nonnegative integers and, for every sufficiently large prime p, there exist t_p and u_p≠0 modulo p with

    A mod p ⊆ t_p + u_p F_p².

If M=|A∩[0,X]|≥c√X/(log X)^100 for some c>0 and unbounded X, then A lies in a single rational quadratic image on integer inputs. Applying this to a fixed cofinite subset gives the version with finitely many exceptions. The affine-square hypothesis is stronger than [the general half-occupancy target](front.md).

## Extracting a large class

Write S=A∩[0,X]. Set T=(log X)^(5/8), so X=exp(T^(1+ρ)) for the paper's ρ=3/5. In the band [Z,2Z] with Z=exp(T), there are ≫Z/log Z primes for which

    E_{x∈S} ε_p χ_p(x−t_p) ≥ 1/2,    ε_p=χ_p(u_p).

Indeed the left side equals one minus the fraction reducing to t_p. For independent uniform x,y∈S, summing their probabilities of coincidence modulo each prime in this band costs at most π(2Z)/M+log X/log Z, by counting prime divisors of x−y off the diagonal. A prime carrying more than half at the centre costs ≥1/4. Discard it. This is a measured-frequency assertion.

More generally extraction alone works under half occupancy and any family of ≫Z/log Z primes in such a band with constant absolute translated Legendre bias, for log Z comparable to T. We spell out the transfer because the two-set hypotheses of the cited proposition are absent here.

* Use only the positive first inequality of (3.2), with S in place of A_X. There is no lower cutoff on S because the test ψ in the paper is positive on [0,1]. Use the same γ=10^−7, μ₀=10^−6 and z=exp(T^γ). For amplifier primes ℓ∈[z,2z] complete the occupied residues arbitrarily to size (ℓ+1)/2. The resulting σ_ℓ is in [1/3,2/3]. There are more than enough such primes by the prime number theorem. This supplies precisely the bounded mean-zero functions f_ℓ=1_{completion}−σ_ℓ with f_ℓ≥1/3 on S.
* Take K=floor(.02 log Z/log(2z)), the product L of K such primes, and k the smallest even integer ≥log X/log Z+10. Thus L≤Z^.02, k≍T^.6, K≍T^(1−γ). The paper's W=∏(1+f_ℓ/16) and H=J^−1∑_{p} ε_p χ_p(n−t_p), with J the number of retained primes, give by Jensen

      I=∑_n ψ(n/X) W(n) H(n)^k ≫ M (1+1/48)^K 2^(−k)
        ≥ √X exp(.016K).

  For any fixed positive bias use its k-th power in place of 2^(−k). The replacement of the paper's logarithmic loss 3 by 100 is harmless since k+log log X=o(K). This is exactly (3.4). Mean one and period L give (3.5).
* Use the argument of (3.6)–(3.27) unchanged. Its inputs after (3.4) are W,H, the scales, the lower bound for I, and J≫Z/log Z. In particular the repeated-index relative error is bounded by a geometric sum with ratio O(k^C log Z exp(−.032K/k))=o(1). The Poisson expansion (3.7)–(3.12) uses only the tuple of signed translates and bounded amplifier functions. The uniform sign-moment estimate (3.13), discretization and small-kernel conclusion (3.15) allow arbitrary translations. The quadratic sum and lift steps through (3.24) and the tuple count (3.25)–(3.27) then supply reduced h/m with

      1≤m≤Z^.13,    |h|≤XZ^.15,    t_p=h/m mod p

  on a set of J₀≥J Z^(−O(1/k)) selected primes. No second endpoint occurs in these steps. This use of the small-kernel argument is why the subpower prime scale matters.
* Finish extraction with the first endpoint only in (3.28)–(3.30). The oriented mean over these primes is still ≥1/2 on average over S. Thus a positive fraction of x have oriented mean ≥1/4. For each, write mx−h=d r² with d signed squarefree and r>0. Removing O(k) primes dividing r changes the signed mean by o(1). For clarity, one may avoid the quadratic large sieve here. Raise the signed average on d to the power j=4k. Group its coefficients by the product of the j primes, allowing repetitions. Their squared norm is at most j!/J₀^j by unique factorization. Distinct d have distinct primitive quadratic characters of conductor ≤4|d|≤X^(1+o(1)). The ordinary multiplicative large sieve therefore bounds their number by

      O(5^(2j) ((2Z)^j + X^(2+o(1))) j!/J₀^j) = X^o(1),

  since j log(Z/J₀)=O(log Z + k log log Z)=o(log X). Here the base 5 can be increased for a smaller fixed bias. Consequently one class mx−h=d r² contains X^(.5−o(1)) points of S. This proves the desired extraction.

## Exact local fits make this a global conclusion

The remaining argument uses exact local containment. We include it to make explicit how the scales can be arbitrarily far apart. Put B=log X.

The roots of the extracted class lie in at most 4·2^ω(m)=X^o(1) residue classes modulo m because (d,m)=1 and the square congruence is a unit congruence. In a largest class write r=r₀+mi. The index set has X^(.5−o(1)) elements in an interval of span ≤√(X/(m|d|))≤√X, by bounding the span of r². For primes P<p≤2P not dividing 2md the sum of the fractions of missing index residues is

    ≪ (√X+P²)/#{indices}

by the additive large sieve and Parseval. A prime where the prescribed signed affine image differs from the class image costs a fixed positive fraction, since two distinct images of nonzero-scaled squares intersect in at most p/4+O(1) values by quadratic autocorrelation and any value has at most two preimages. At P=X^.25 it follows that ≫P/log P primes have the same prescribed image as the class.

For every x∈S with mx≠h the primitive real character of d(mx−h) has value 1 at these matching primes except the O(1) divisors of d(mx−h). The same multiplicative large sieve argument with a sufficiently large **fixed** j now leaves only B^O(1) signed square classes of mx−h. Choose a new class mx−h=e r² with ≥√X/B^C members for some fixed C. As above,

    √X/B^C ≪ 2^ω(m)(1+√(X/(m|e|))).

Using 2^ω(m)≪m^.25 and m=X^o(1) yields m|e|≤B^O(1). The extreme nonnegative roots differ by ≥√X/B^O(1) and their squares differ by ≤mX/|e|, whence |h|≤XB^O(1).

For this new class the same missing-residue argument bounds the number of mismatching primes per dyadic band [P,2P] by O(B^D(1+P²/√X)) apart from divisors of 2me, for some fixed D. Fix sufficiently large H, let z₁=B^H, Y=√X/B^H, and Z₁=√X exp(√B). For any noncentral x∈S let χ be the primitive quadratic character of e(mx−h). Its conductor is ≤XB^O(1). Summing the band estimate after division by P, and allowing O(B) prime divisors of 2me(mx−h), gives

    ∑_{z₁<p≤Y, χ(p)≠1} 1/p ≪ B^(−3).

The sum of 1/p on Y<p≤Z₁ is O(B^(−1/2)) by partial summation and Chebyshev. Hence all but O(Z₁/√B) positive integers n≤Z₁ free of prime factors ≤z₁ have χ(n)=1.

There are ≫ Z₁/log z₁ such rough integers, whereas for nonprincipal χ their signed sum is o(Z₁/log z₁). Indeed truncate inclusion-exclusion over primes through z₁ at order R=ceil(log B). The total absolute error for either count is bounded by Z₁(∑_{p≤z₁}1/p)^{R+1}/(R+1)!=o(Z₁/log z₁), by counting (R+1)-subsets of small prime divisors. The same tail estimate permits replacing the unsigned main term by the Mertens product. There are exp(O_H((log B)²)) retained divisors, each costing O(1) rounding error for counts and O(√X B^O(1)) for character sums by Pólya–Vinogradov. Both aggregate errors are negligible at Z₁. This contradicts the positive signs for a nonprincipal character. Thus e(mx−h) is a square for every x∈S, including zero, giving mx−h=e r² by squarefreeness.

Finally choose six distinct fixed elements a_i∈A. At every sufficiently large chosen scale t=h/m satisfies

    y²=∏_{i=1}^6(a_i−t)

for some rational y. The smooth projective model has genus two because the six branch points are distinct. [Faltings' theorem](https://link.springer.com/article/10.1007/BF01388432) gives finitely many rational possibilities for t. One recurs on an unbounded subsequence. Reduced h,m are now fixed and the signed squarefree class e is determined by any noncentral anchor. Hence every member of A belongs to (h+e r²)/m for integer r.

The remaining gap in the original Green 47 problem is obtaining sufficient local information from half occupancy. No inference from cardinality alone to affine-square containment was used.

## Formal target conventions

For [R3.H2](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions.R3.H2) a zero scale in the local affine-square condition means a singleton support, which can simply be covered with scale one. Failure of the big-O branch gives the required unbounded scales and forces A infinite. The final fixed e must be positive since m>0 and mx−h is positive for large members of A. Use b=−h, C={e}, and nonnegative roots in the target statement. The finite exceptional set may be taken empty.
