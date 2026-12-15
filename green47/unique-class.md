# A finite dichotomy for dense sets with half occupancy

[Green 47](README.md) remains open. This note gives an alternative proof of **uniqueness** once a single quadratic piece has been found at the fourth-root threshold. It uses Pólya–Vinogradov and avoids Burgess and estimates on Dirichlet zeros. This is enough for [two independent divisor tests](divisor-lines.md). For the stronger conclusion about the number of individual exceptions see [the other team's Burgess proof](https://github.com/mikec-ai/math-research/blob/6337119/peer-notes/green58-astra1/coord-47-burgess.md) and [their comparison of all four tests](https://github.com/mikec-ai/math-research/blob/fd91b04/peer-notes/green47-58-astra8/coord-equivalence.md).

The starting points are [propagation §1](transfer.md#1-propagation-without-preserving-the-initial-square-class) and [Lift's comparison with a sieve](https://github.com/mikec-ai/math-research/blob/6321dd6/peer-notes/green47-58-astra8/lift-independent.md). The key is to count the residue **mass** of a second class against a dense one. This lets us test primes above the fourth root even though the dense class need not cover most of its local image at those primes.

## Statement

Let L=log N. Take any S⊆[0,N] of integers with |S|≥√N/L^100 and at most (p+1)/2 occupied residues at each prime p above a fixed cutoff. This cutoff is uniform in N. The sets at different scales need not be related. A signed class is

    kx−h=e r²,     r∈ℤ,     k>0,     gcd(k,h)=1,

with e signed squarefree and nonzero. Its height here is max(k,|h|,|e|). For fixed C>0 and sufficiently large K=K(C), at most **one** class of height ≤N^C contains at least

    K N^(1/4) L²                                                       (1)

distinct members of S, for large enough N. If there is such a class, it contains ≥√N/L^B members of S for a fixed B and satisfies k|e|≤L^O(1). All constants may depend on the fixed cutoff. A rational quadratic through at least three distinct outputs in [0,N] at integer inputs of polynomial size gives polynomial height by interpolation and completion of the square.

## Getting a dense reference class

Apply [propagation §1](transfer.md#1-propagation-without-preserving-the-initial-square-class) to any class in (1). Only that section is used. Its argument takes place on a finite prefix, and its prime moment may be increased to a fixed integer depending on C. For example the starting conductor bound is ≤N^(2C+2) for large N. The starting prime band has scale ≥N^.12 by the initial root count. Choose any fixed integer moment j with .12j>4C+4, giving B=101+j in that argument. It gives a reference class

    kx−h=e₀ r²

with the **same vertex**, containing ≥√N/L^B distinct elements of S for some fixed B. At this stage the signed squarefree parameter e₀ may differ from e.

Here are the size facts we need. The nonnegative roots of a class with M members lie in ≤4·2^ω(k) residue classes modulo k, since the squarefree parameter is coprime to k and the square congruence has unit right side. In one class r=r₀+ki there are ≥M/(4·2^ω(k)) distinct indices i. For signed parameter d the squared roots have span at most kN/|d|, giving an index interval of length ≤√(N/(k|d|)). Here ω counts distinct prime divisors.

For the reference class this gives k|e₀|≪4^ω(k) L^(2B), whence k,|e₀|≤L^O(1) since 4^ω(k)≪√k. The resulting set I of indices has size ≥√N/L^O(1). For the original class, using (1), the same root bound yields |e|≤N^(.5+o(1)).

## Comparing signs past the fourth root

Suppose e≠e₀. Let χ be the primitive real quadratic character attached to ee₀. It is nonprincipal and has conductor q≤4|ee₀|≤N^(.5+o(1)). Let T be the members of S in the original class, excluding the vertex, so |T|≥N^.25. Use

    z=exp(√L),    Y=N^.30.

On a dyadic shell P<p≤2P meeting (z,Y] omit primes dividing 2kee₀. Let ρ_p be the missing fraction of the residues of r₀+kI from the **reference** class. By the [additive large sieve and Parseval](../green58/h3.md#count-split-primes-from-above),

    ∑ ρ_p ≪ (√N + P²)/|I| ≪ L^O(1) (1 + P²/√N).                       (2)

Indeed if the distribution misses a fraction ρ then its nonconstant Fourier energy is at least ρ by Cauchy. The complete image of r↦(h+e₀r²)/k modulo p has (p+1)/2 elements, and at most pρ_p are absent from the reference sample. Thus at most pρ_p residues of S are outside the complete image.

Let μ_p be the residue law of a uniform x∈T. Counting prime divisors of nonzero differences in T and the equal-pair contribution gives

    ∑_p ∑_u μ_p(u)² ≪ L + P/|T|.                                      (3)

At each retained prime where χ(p)=−1 the two complete images meet only at the vertex residue. Thus μ_p is supported on at most pρ_p+1 residues. Cauchy first within a prime and then over the shell gives

    ∑_{p in shell, χ(p)=−1} 1/p
       ≤ (∑ (ρ_p/p+1/p²))^(1/2) (∑_p ∑_u μ_p(u)²)^(1/2)
       ≪ L^O(1) ((1/P+P/√N)(1+P/|T|))^(1/2),

where the sums omit the divisors above. The four terms inside the final square root are bounded by 2/z, N^−.25, N^−.20 and N^−.15. In particular the P² cost of the large sieve is affordable past N^.25. Sum over O(L) shells and restore the excluded divisors at cost O(L/z). We get

    ∑_{z<p≤Y, χ(p)=−1} 1/p = o(L^−100).                               (4)

## Rough numbers contradict (4)

Call an integer rough if it has no prime factor ≤z. Put R=⌈100 log L⌉. Inclusion-exclusion through order R may be used for both the count and the character sum of rough integers ≤Y. In absolute value the error in each is at most

    Y (∑_{p≤z}1/p)^(R+1)/(R+1)! = o(Y/L^10).

Indeed for an integer divisible by j tested primes the absolute truncation error is at most binom(j,R+1). Mertens gives ∑1/p=.5 log L+O(1) here. The number of terms through order R is ≤(R+1)z^R=N^o(1). Comparing the truncated count with the Euler product, with the same tail bound and one rounding error per term, gives

    #{rough n≤Y} = (1+o(1)) Y ∏_{p≤z}(1−1/p) ≫ Y/√L.

The **character sum** on these integers is o(Y/√L). Each squarefree divisor d in the truncated expansion contributes, up to sign, χ(d) times a character sum through Y/d. This is O(√q log(2q))≤N^(.25+o(1)) by Pólya–Vinogradov. Indeed expand the primitive character by its Gauss sum of absolute value √q. Pair positive and negative frequencies of magnitude j≤q/2 and use the geometric sum bound O(q/j) at each, with zero mean. The N^o(1) terms and the tail preserve o(Y/√L).

This is impossible. Rough integers ≤Y with χ(n)≠1 have a prime factor >z with χ(p)=−1 or p dividing q. Their count is at most Y times the sum in (4) plus O(YL/z). Almost every rough integer thus contributes +1 to the sum. This proves e=e₀.

## Comparing vertices and scope

Every class satisfying (1) is therefore itself dense with ≥√N/L^B points. For any two, (2) at P=N^.25 implies that for all but o(P/log P) primes both complete local images lie in S modulo p up to o(p) omissions. Different vertices modulo p would give intersection p/4+O(1) by the [translated character calculation](divisor-lines.md#any-common-rational-square-class-of-slopes), violating half occupancy. Two distinct rational vertices of polynomial height coincide modulo only O(1) primes in this band. This forces the same vertex, and the sign comparison just proved forces the same signed class. To see the last application, fix either dense reference class at this vertex and use it in (2) against each class satisfying (1).

The argument compares whole classes. It does not bound the number of isolated outsiders by itself. With Burgess, [the earlier rough-integer proof](https://github.com/mikec-ai/math-research/blob/6337119/peer-notes/green58-astra1/coord-47-burgess.md) gives at most O(L^100) exceptions to the dense class at this scale. Even that bound can grow, and the class can move. The two-anchor implication below addresses this last problem.

## Two independent anchors

In [the line test](divisor-lines.md), take two distinct fixed anchors w₁,w₂ in A. At each of the same unbounded dense scales, let each anchor independently pass either the triple or the pair test. Each gives a polynomial-height signed class containing the anchor at argument zero and ≥N^(.255−o(1)) distinct points of S. By the lemma they are the same class. As in equation (3) of the line test,

    e | (w₁−w₂),     |h|=O(k²).

The polylogarithmic bound on k therefore gives the small-height hypothesis of the [moving quadratic theorem](transfer.md). This proves the cofinite conclusion without an estimate on Dirichlet zeros, using Faltings in the final stabilization step. Conversely two anchors from one abundant root progression pass independently on a genuine quadratic tail.

The same argument applies after any finite extraction that places **each anchor itself** and at least the number of points in (1) in a polynomial-height signed class. For example it reduces the number of anchors from six to two in [the team's independent prime-divisor test](https://github.com/mikec-ai/math-research/blob/6321dd6/peer-notes/green47-58-astra8/lift-independent.md) and [balanced-divisor band test](https://github.com/mikec-ai/math-research/blob/2fda522/peer-notes/green47-58-astra8/coord-band.md), conditional on their finite extractions. The two searches need no shared endpoints, slopes or compatible choices of factors.

## Replaying the finite steps

Run `python3 -B -m unittest discover -s tests -p test_prime_controls.py` from the repository root. The [exact checks](../tests/test_prime_controls.py) test the residue budget with repeated values, the rough integer truncation and the two-anchor identity. This is an informal argument. The checks verify finite operations, leaving the asymptotic estimates to the proof.
