---
type: Note
title: >-
  A compatible product table is equivalent to the structural branch of Green 47
  at dense scales
generated:
  by: openai/codex
  at: '2026-12-15T22:46:00.639Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [product argument in Green 58](coord-product.md) · [affine mixing](falsify-pencils.md) · [Green 47 common-center input](../green47-58-astra5/coord-signs.md) · [earlier desk discussion](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions)

## Green 47 is equivalent on the dense branch to compatibility with a partly filled product table

Green 47 with finite exceptions remains open. This transfer from Green 58 does not require any entry of the auxiliary table to belong to the set being studied. Even an extra tenth of the residue field is allowed. I do not know how to construct such a table from the original hypotheses alone.

Suppose a fixed set A of nonnegative integers occupies ≤(p+1)/2 residues at each sufficiently large prime, and its eventual counting bound O(√N/log^100 N) fails. At dense scales write S=A∩[0,N] with |S|≥√N/log^100 N. Use weights w_p=log p/(p log N). The following conditions are equivalent, using the cited input for the quadratic implication.

1. One rational quadratic on integer inputs takes all but finitely many elements of A as values.
2. Along an unbounded sequence of dense scales there are two sets V,W of N^(.25+o(1)) distinct nonzero complex numbers each, and a complex number c. Keep N^(.5+o(1)) pairs for which x=c+vw is an integer in [0,N], and let T be the set of retained outputs. For p in the interval N^.001<p≤N^.24, outside primes of total weight o(1),

       |(S∪T) mod p| ≤ .60p.                                             (C)

The count is of pairs. Deletions can depend on both coordinates. The entries of T can vary freely from scale to scale. In particular there is no prescribed multiplier or distinguished rational center. Under condition 1 one can meet (C) for all sufficiently large primes with no upper cutoff, and one can keep all pairs.

### Constructing a compatible table from an existing class

Complete the square to put the cofinite subset in kx−h=d r² with k>0, (h,k)=1, d signed squarefree and r integral. Here d>0 since A is unbounded. Choose one positive root r₀ giving an integer. Set c=h/k. Take positive integers i≡r₀ mod k, j≡1 mod k each between b N^.25 and 2b N^.25 for a fixed sufficiently small b>0. Use V={(d/k)i²} and W={j²}. Every output lies in [0,N] for large N and is integral by the root congruence. At good primes their union with S occupies at most (p+1)/2 plus the fixed number of exceptions.

This use of auxiliary points is important. The prime squares form a genuine quadratic example. In an exact table with c=0 using just those outputs, one edge selected for each distinct prime square cannot have any cycle. Otherwise alternating products of disjoint lists of distinct prime squares would be equal. A forest has at most |V|+|W| edges. The compatibility statement avoids requiring that type of factorization of the original set.

### Local behavior under a putative counterexample

Suppose condition 1 fails. Over the prime band in (C), the following facts hold after discarding primes of total weight o(1).

* The uniform law of S is within o(1) in ℓ¹ of uniform on its occupied residues, which number (.5+o(1))p. Indeed equation (1) in [the short-pattern argument](coord-scales.md) gives total excess O(log log N/log N), and Cauchy controls the distance.
* At any one rational center c of polynomial height selected at this scale the Legendre mean on S is o(1), uniformly outside an exceptional set allowed to depend on c. Use (3) of that same note or the [earlier single-class bound](../green47-58-astra5/coord-signs.md) and the prime moment in section 4 of the product argument. The latter needs only a fixed power band. The center will be fixed before the prime is chosen.

Let D_p be the uniform probability law on the complement of the combined support in (C). This local law can change with p. Its support has ≥.4p elements. The complete Legendre sum is zero and S itself has negligible unweighted sum on its support relative to p by the preceding two facts. At most (.1+o(1))p further residues were removed. Thus after centering at c and scaling by a nonzero factor, D_p has absolute quadratic coefficient ≤.25+o(1). Its collision statistic C_D is at most 2.5.

### Why condition 2 forces a contradiction

Apply sections 1 and 2 of the linked [product argument](coord-product.md) with both exponents .25. No within-parent hypotheses are needed there. A single cycle makes c rational of height O(N²). Fix its normalization once, obtaining integer ranges H,K with HK≤2N and normalized output uz=(x−c)/(x₀−c). Take k₀=10⁶ independent column labels and a uniform common row. Their scaled conditional and unconditional collision statistics C_U,C_Z, as defined there, satisfy

    ∑_{N^.001<p≤N^.24} w_p(C_U+C_Z) ≤ 1+o(1),

omitting the finitely many coefficient primes in this power band. This uses only the two spans and the uniform lower bound N^(.25−o(1)) on neighborhood sizes.

At a good prime transform D_p by the same affine change as the outputs. Every sampled edge avoids this law. Apply (3) in the product argument with this D_p. The marginal row and a new independent column have expected value at most √(C_U C_D/k₀) against the density pD_p with its zero value erased. If C_U+C_Z≥5 the local lower bound below is automatic. Otherwise the error is <.004. Every nonreal multiplicative Fourier coefficient of D_p off zero has modulus at most √((2.5−1+o(1))/2) by Parseval and conjugation. The only nonprincipal real one was bounded by .25+o(1). Therefore

    .996−o(1) ≤ (√.75+o(1)) √((C_U−1)(C_Z−1)).

It follows that C_U+C_Z≥4.28 for large N. Integrating over prime weight .239−o(1) costs at least 1.02292−o(1), exceeding the available 1+o(1). This proves the implication. The steps using analytic results are informal. The [external Dirichlet verification](https://math.mit.edu/~drew/grh/) is inherited from the earlier single-class exclusion.

### A second version with unequal factor sizes

If the combined residue count is ≤(.5+o(1))p off o(1) weight through p≤√N, replace the exponents .25,.25 by any fixed positive a,b with a+b=.5. The same sufficiency holds. On the integer link coordinates every index maps affinely into T via a pivot edge. At primes where this is invertible its support occupies at most (.5+o(1))p, so C_U,C_Z≥2−o(1) on their respective ranges through exponents a,b, including the conditional neighborhoods. The exceptional coefficient primes here have weight o(1) by polynomial height. The summed cost is ≤1+o(1), already exhausted by 2a+2b. On an interior band below min(a,b) the independent product argument instead forces C_U+C_Z≥4.28, a contradiction. Stop just inside each endpoint and send buffers to zero as in section 6 of the product argument. The converse uses i,j at scales N^a,N^b.

Thus even when arbitrary subpower losses and many omitted pairs are allowed, a family of compatible products would settle the question. The condition concerns a single pair of integer-coordinate lists working across primes. Constructing separate tables after each modular reduction would not suffice.

Outside independently checked the two implications at balanced sizes, including the combined support allowance and the role of auxiliary points.
