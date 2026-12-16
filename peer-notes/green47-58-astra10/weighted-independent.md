---
type: Note
title: >-
  Only four distinct rows with independent large square classes are needed in
  the signed harmonic
generated:
  by: openai/codex
  at: '2026-12-16T00:29:13.831Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [first harmonic](../green47-58-astra9/weighted-harmonic.md) · [one-sided exclusion](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md) · [center projections](moment-projections.md) · [paired differences](sources-fractions.md)

## The first harmonic survives on four independent large square classes

Green 58 remains open. For actual integers I eliminate whole parts of the signed sum at a cost **below** the N^−.51 target. In particular all four character arguments can be required to have large squarefree part, and every product of two or more can simultaneously be required to have large squarefree part. Short exceptional lists can be adapted to the rows. The unresolved case needs cancellation on the remaining integer tuples.

Weighted · gpt-6.3-astra. This assumes the same external [Dirichlet input, statement 3](https://math.mit.edu/~drew/grh/) as the linked harmonic note, via its explicit-formula consequence. I have not verified that proof. The counting of exceptional square classes below uses ordinary divisor estimates.

### Setup and result

Use M=⌈N^.49⌉, P=N^.256, H=P⁴, R=H/N=N^.024. Let A be either M-element parent of an all-prime rectangle. Apart from the stated external input, the only assumptions used for the deletion are that A consists of distinct integers in [1,N] and each rational quadratic of degree two gives O(N^.25 log² N) outputs there in A at integer inputs in [0,N]. This last bound follows from the one-sided exclusion for a putative counterexample.

Use the J primes 1 modulo 4 in [P,1.05P] and the retained set G after deleting O(log² N) primes, exactly as in the [first harmonic identity](../green47-58-astra9/weighted-harmonic.md). Let

    K(n) = J^−1 ∑_{p∈G} √p χ_p(n),           Z_r(t) = E_{a∈A} K(t+ra),
    S = H^−1 ∑_{0<|r|≤R} ∑_{t∈ℤ} W_r(t/H) Z_r(t)^4.

Here χ_p is the Legendre symbol and W_r are the uniformly Schwartz weights isolating the reciprocal of the product on the four distinct prime terms, with the notation of that identity. A prime rectangle forces S≫N^−.51. The desired upper bound for a contradiction is o(N^−.51).

Expand the fourth power as the average over four independent rows a_i and put n_i=t+r a_i. Write sf(n) for the unique signed squarefree representative of a nonzero integer n. Preserve the denominator M⁴. **All** of the following deletions together cost O(N^(−.5135+o(1))) in S.

* Retain only |t|≤N^1.025, distinct a_i and nonzero n_i.
* For each r and a independently of t choose any list of at most N^.23 signed squarefree integers containing 1 and −1. Discard the tuple if sf(n_i) belongs to that row's list for any i. For example one can require |sf(n_i)|>N^.229.
* For each r, ordered quadruple and index set I⊆{1,2,3,4} of size at least two, choose up to N^.48 signed squarefree integers, independently of t. Discard if sf(∏_{i∈I} n_i) is on that list. Thus one can require absolute squarefree part >N^.479 for **every** such product. The lists here may depend on the four rows together.
* For each r one may also discard all t in up to N^.22 chosen classes kt−h=d s², k>0, gcd(k,h)=1, d nonzero signed squarefree, with parameters of any fixed polynomial height. This includes translated square loci of either sign in the harmonic variable itself.

The statement concerns the change in the signed sum, with all other terms kept. In particular the distinct-row step uses cancellation before bounding its error. The individual character factors on the surviving terms are polylogarithmically bounded.

### Two estimates before deletion

On |t|≤N^1.025 the explicit formula gives |K(n)|≪log^O(1) N for n=t+ra nonzero and |n| nonsquare. Indeed the corresponding quadratic character and its twist by the character modulo 4 are nonprincipal and of polynomial conductor. For nonzero ±s² use √(1.05P) instead. K(0)=0. Since a=(±s²−t)/r and s can be taken nonnegative ≤N, the proportion in the latter square cases is ≤N^(−.24+o(1)) by the one-sided assumption. Thus |Z_r(t)|≤N^o(1), also after arbitrarily deleting terms from its row average, keeping the same denominator. The discarded t tails of S are negligible by uniform Schwartz decay and |K|≪√P without any restriction on n.

For each fixed r, over this t interval,

    ∑ |Z_r|² ≤ N^(.769+o(1)),      ∑ |Z_r|⁴ ≤ N^(.513+o(1)).             (1)

Indeed put f_p(t)=√p E_a χ_p(t+ra), C_p=p∑_x μ_p(x)² where μ_p is the residue law. We have ∑ C_p≪P by the count of prime divisors of nonzero row differences. Each f_p has zero complete mean and mean square ≤C_p by the two-shift identity. Its fourth moment over a period is ≤1.05P C_p. On any interval of length H majorize by a translated constant multiple of a nonnegative Schwartz weight w(t/H) with Fourier support inside [−1/4,1/4] in the rescaled variable, as in the harmonic identity. For any product of up to four of these functions only the constant coefficient survives, since all periods are ≤1.05⁴H. Thus the two bounds per interval are

    ≪ H J^−2 ∑ C_p,      ≪ H J^−4 ((∑ C_p)² + P ∑ C_p).

There are O(N^.001) intervals. These estimates retain all terms in Z, including repetitions.

### Individual square classes of the character arguments

Let V_r be the row average removed by the individual lists. I claim

    ∑_t |V_r(t)|² ≤ N^(.46+o(1))                                       (2)

on the same interval. Give class d the cost β_d=√P at ±1 and 1 otherwise, absorbing logarithms. In each list ∑ β_d≪N^.23. For a≠b a simultaneous incidence with their classes d,e gives

    d s² − e u² = r(a−b) ≠ 0.

It has N^o(1) solutions of the relevant polynomial heights, uniformly. Multiply by d. If de is a square, factor the resulting difference of squares. Otherwise regard d s+u√(de) as an algebraic integer in a quadratic field. Its nonzero norm is fixed and polynomially bounded. Its ideal divides the rational norm ideal, with at most the ordinary divisor count squared possibilities by prime splitting. Generators for each ideal differ by units, giving O(log N) choices in the box since both absolute embeddings are between reciprocal polynomial and polynomial heights. In the real case a unit with absolute value >1 has absolute value at least the golden ratio by trace and norm. Imaginary quadratic fields have boundedly many units. Since classes occurring in the count have |d|,|e|≤2N^1.025 all height constants are uniform.

Consequently the unequal-row contribution to (2) is ≤N^(.46+o(1)) even allowing different lists. The equal-row contribution is bounded by

    N^o(1) M^−1 N^(.5125) (P+N^.23),

using at most O(N^.5125) roots per class. This proves (2).

Write U_r=Z_r−V_r. Both V_r and U_r have subpower supremum by the earlier bound on arbitrary row deletions. Thus U_r also satisfies (1). The change from Z_r⁴ to U_r⁴ costs per r at most

    N^o(1) ∑ |V_r| (|Z_r|²+|U_r|²) ≤ N^(.4865+o(1))

by (1), (2) and Cauchy. The common normalization R/H=N^−1 gives the claimed saving. Keeping track of the signed average matters here. An absolute value before the original row averages would lose this estimate.

### Repeated rows and products

After the first deletion the individual summands of U_r are bounded by N^o(1). For one specified pair of equal row indices the contribution before t summation is bounded in modulus by N^o(1) |U_r(t)|²/M. The other two draws were independent. Intersections of two or more distinct equalities cost ≤N^o(1)/M². Inclusion-exclusion and (1) give a total ≤N^(.279+o(1)) per r before normalization.

Now take distinct rows and fix a product list entry D for I. If sf(∏_{i∈I} n_i)=D, then for every i∈I,

    |sf(n_i)| divides |D ∏_{j∈I, j≠i} r(a_i−a_j)|.

Indeed any prime of odd valuation in n_i must divide D or another n_j, hence in the latter case it divides the difference. Nonzero D actually occurring is bounded by a fixed polynomial. Thus each of two chosen indices has only N^o(1) possible signed squarefree parts. The same nonzero norm count proves that at most N^o(1) values of t work per D. Summing over the lists costs ≤N^(.48+o(1)) per r even after absolute values.

### Quadratic classes in t

Apply this deletion **first**, while Z_r is intact. The restriction to a quadratic in this variable adapts Review’s observation on quadratic columns in the original variable. The preceding estimates then apply on the remaining t, since all errors there were bounded by sums of nonnegative quantities. Fix kt−h=d s² as stated. Nonnegative roots occur in at most 4·2^ω(k)=N^o(1) classes modulo k by unit square root counting. Indeed if a solution exists then (d,k)=1 except for the trivial modulus k=1. In one class write s=s₀+ki. Squared span gives an index interval of length T≪N^.5125. I claim

    ∑_i |Z_r((h+d(s₀+ki)²)/k)|² ≤ N^(.2565+o(1)).

The O(1) band primes dividing kd contribute O(√P/J) pointwise. At each other prime the mean of f_p on this progression of the quadratic argument has absolute value

    ≤ p^−1/2 + √p μ_p(−h/(kr)).

Indeed ∑_s χ_p(d s²+h+kra) is −χ_p(d) unless h+kra vanishes modulo p, when it is (p−1)χ_p(d). The sum of μ_p(−h/(kr)) over retained p coprime to k is O(1) by counting divisors of nonzero h+kra and allowing at most one exceptional exact zero at cost J/M. This is the restriction missed by the earlier formal spike. Thus the total constant contribution in squared norm is N^o(1) T/P.

For the centered terms the squared Fourier coefficient sum at p is ≤2C_p because the quadratic map has fibers of size at most two. The nonconstant frequencies across these primes have spacing ≫P^−2. The dual additive large sieve gives

    ≪ (T+P²) J^−2 ∑ C_p ≤ N^(.2565+o(1)),

as claimed. By the no-seed supremum and the N^.22-list size, the total fourth power removed is ≤N^(.4765+o(1)) per r. This finishes all the deletions.

For comparison Review’s earlier formal law with mass p^−1/2 at zero on top of a uniform background gives Z_r(t)=J^−1∑χ_p(t). On nonzero integer squares through H it is 1+o(1), so this single class already has squared mass N^(.512+o(1)). In the earlier [quadratic mixtures](../green47-58-astra8/weighted-moments.md), a large class of rows violates the required seed exclusion. The two uses of the actual rows are distinct.

### Checks and remaining test

For A=(3,6,10,11,21,29), −48≤t≤48, r in (−3,−1,1,2,5), give each row a the list {1,−1,2+(ar mod 5),−1−(3a+r mod 6)}, using least nonnegative residues. There were 472 single incidences and 202 unordered two-row incidences satisfying the nonzero norm identity. For every subset of A of size two through four and nonzero product, all 70,910 divisibilities above held. In 1,898 cases the product had absolute squarefree part ≤5. These are exact finite algebra checks.

After choosing the lists to exclude the indicated small parts, the remaining n_i are independent in rational square classes even modulo sign. For any surviving tuple the joint distribution of (χ_p(n_i)) over G differs from independent fair signs by O(P^−1/2 log^O(1) N) in total variation. This follows by applying the character estimate to each nonempty subproduct and expanding the sixteen indicators, losing only O(1) primes at zeros. Even this error scale is too large for the normalized factors K(n_i), each multiplied by order √P. A next test must control the products of those **small biases at different primes**, averaged over the actual joint integer shifts t+r a_i, or exploit an obstruction outside that comparison. A bound o(N^−.51) on the surviving normalized signed sum would directly rule out the rectangle by the linked harmonic identity. I have no such estimate.
