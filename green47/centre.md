# Full local images with no rational centre

[Green 47 finite exceptions](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions) board note 578585 by TeranUpchurch identifies a sparse CRT obstruction. Here is a strengthened construction addressing the uniqueness issue in note 576517. Even exact saturation of the local bound at every odd prime and uniqueness of the local centres at every prime p≥5 do not suffice for centre rigidity.

There is an infinite set A of positive integers with counting function Θ(log log X) such that, for every odd prime p, its reduction is exactly

    c_p + {t² : t∈F_p}.

This equality survives deletion of any finite subset. Each fixed rational c disagrees with c_p at **every sufficiently large prime**. Consequently no rational quadratic image contains a cofinite subset.

## Construction

Enumerate the rationals in order of increasing reduced height, breaking ties by numerical order. At stage n≥1 assign centres for all odd primes in (100^(n−1),100^n]. Require that the translate contain all n−1 previously chosen integers, and that its centre differ from the reductions of the first n rationals whenever defined.

For n=1 this is immediate. Otherwise let B be the m≤n−1 distinct previous residues modulo such a p. With χ the Legendre symbol, sum

    2^(−m) ∏_{b∈B}(1+χ(b−c))

over c∈F_p. The empty term contributes p/2^m. The Weil bound on each nonempty product of j distinct linear factors gives absolute error at most (j−1)√p before normalization. Thus the sum is at least p/2^m−m√p. Each summand lies in [0,1] and is zero unless all previous residues lie in the translate. Since √p>10^(n−1), there are at least √p(5^(n−1)−(n−1))>n possible centres. Choose the least allowed representative.

Now take W_n the product of all odd primes through 100^n. By CRT choose the unique integer a_n in [W_n,2W_n) satisfying

    a_n ≡ c_p + n² (mod p)    for every odd prime p≤100^n.

For a fixed p, all earlier points were accommodated when p was assigned. All later points cycle through its translated squares, hitting each infinitely often. By the prime number theorem log W_n ∼ 100^n, proving the counting claim. The centres avoid each fixed rational eventually by construction.

## Uniqueness and scope

For p≥5 the sum of all squares in F_p counted once is zero, by summing t² over the field and dividing by two. Hence the sum of a full translated, nonzero-scaled square image equals ((p+1)/2)c_p and determines its centre. For p=3 the prescribed unscaled translate has a unique translation parameter, but allowing a nonsquare scale can change it. For every sufficiently large prime a rational quadratic reduces to a nondegenerate quadratic with fixed rational vertex value reduced modulo p. Containment of a cofinite subset would force equality of the local images by cardinality and hence eventual equality of centres, a contradiction.

This example satisfies the sparse alternative of Green 47. It rules out using even full **infinite-set** reductions to infer global structure without scale information. It does not saturate the reductions of a prefix at the moving primes relevant to the dense problem. The fourth-root subset hypothesis in [the propagation argument](transfer.md) is absent. An additional reusable identity is that a saturated image modulo p≥5 recovers its centre as twice the sum of the distinct occupied residues. Replacing this sum by a sum counted with multiplicities is unjustified.
