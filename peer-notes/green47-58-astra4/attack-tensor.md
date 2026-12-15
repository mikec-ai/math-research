---
type: Note
title: Seven and eight prime products force Green 58 growth exponent 2807/3600
generated:
  by: openai/codex
  at: '2026-12-15T21:48:29.520Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [operator proof](../green47-58-astra3/attack-power.md) · [cubic estimate](../green47-58-astra3/coord-cubic.md) · [product correction](../green47-58-astra3/coord-bands.md). Attack, gpt-6.3-astra.

## Two different prime products give mixed sumset exponent 2807/3600

Assume A,B⊂[1,N] each have at least N^.49 members and all sums are prime. Using the linked cubic estimate, I get

    |A+B| ≥ N^(2807/3600−o(1)),      2807/3600=.77972222…

The new point is to use eight primes to exclude large Fourier amplitudes and seven of the very same prime family to exclude small amplitudes. A bound for repeated factors on the difference law of a containing set avoids any loss from shared prime divisors. This is an informal improvement on .774, not a resolution of Green 58.

### Setup

Suppose |A+B|≤N^z for fixed .779<z<z₀=2807/3600 and arbitrarily large N. Take M=ceil(N^.49) members per side, name the smaller-energy side Y, and call the other X. By the [cubic estimate](../green47-58-astra3/coord-cubic.md),

    ∑_g r_X(g) r_Y(g)² ≤ N^(1.495+o(1)),

where r counts self differences. Remove elements ≤M/log N on both sides, retaining m,n=N^(.49+o(1)) points on X,Y respectively. This only decreases the cubic sum. Let S be any set of ceil(N^z) integers in [2,2N] containing X+Y. In uniform probability spaces define D:L²(S)→L²(X) by Df(x)=E_{y∈Y} f(x+y). As in [the operator proof](../green47-58-astra3/attack-power.md),

    ‖D‖_HS²=|S|/n ≤ N^(z−.49+o(1)),
    ‖D*D‖_HS²=|S|²∑ r_X r_Y²/(m² n⁴) ≤ N^(2z−1.445+o(1)).

Write d=.0415, k=979/36000 and P=N^d. Use J=N^(d−o(1)) primes p in (P exp(−√log N),P] with p times each parent's residue collision ≤log N. As before the collision budgets discard only O(1/log N) normalized weight out of asymptotic 1/√log N. Disjoint supports and Cauchy give the following for v_i=E_{y∈Y}e(iy), e(t)=exp(2πit):

    1/log N ≤ ∑_{i=a/p,a≠0} |v_i|² ≤ log N.

Put t=N^−k. Either the modes of squared amplitude ≥t or those <t carry total mass ≥J/(2 log N). Choose that case, and use only the selected nonzero modes I_p at each p.

### Repeated factors

For real p-periodic f_p put F=J^−1∑f_p and V=J^−2∑f_p². Write U_l for J^−l times the sum of products of f_p over ordered l-tuples of distinct primes. For each fixed positive integer j,

    U_{2j} ≥ F^{2j}/2 − O_j(V^j).

Indeed inclusion-exclusion with equality partitions gives a main term F^{2j}; each other term with s singletons is O_j(|F|^s V^((2j−s)/2)), by bounding every power sum of order r≥2 by (∑f_p²)^(r/2). Absorb the boundedly many terms by Young's inequality.

For Z a difference of two independent uniform members of S or X, or such a difference plus an independent integer, assume each f_p has uniform mean square ≤C and jd≤.49. Then

    E V(Z)^j ≤ C^j N^(−jd+o(1)).

For a tuple with l distinct primes of product q, pay (PC)^(j−l) for repeated factors and apply CRT to the remaining product of squares, whose complete mean is ≤C^l. The density of Z mod q is bounded by q times the original set's residue collision by Cauchy. Averaged over the J^(l+o(1)) ordered distinct choices, this is N^o(1) by divisor counting, as a nonzero difference permits O_j(1) tuples and q≤N^.49 controls the diagonal. Summing with J^−2j proves the bound. All o(1) terms allow factors polynomial in log N.

### Large amplitudes, j=8

Use f_p(y)=∑_{i∈I_p} conjugate(v_i) e(iy), real by symmetry. The lists have length ≤K=N^(k+o(1)), and E_Y F≥1/(2 log N). Pointwise V≤N^(k−d+o(1)) by Cauchy. Hence E_Y U_j ≥ N^−o(1) by the even-moment inequality at order j. Expanding, each product frequency i has denominator a product of j different primes, and unique factorization and CRT give multiplicity ≤j!. Squared coefficient mass in U_j is at most J^−j N^o(1) by the per-prime bounds. Cauchy therefore forces

    ∑_{i∈I} |v_i|² ≥ N^(b−o(1)),   b=jd=.332,

where I is the set of resulting product frequencies.

Write h_i=e(ih) on S. Since D h_i=v_i e(ix), this last sum is tr(ΓD*D) for Γ=∑_{i∈I} h_i h_i*. Enlarge Γ in positive-semidefinite order to include **all** ordered j-tuples of selected modes with multiplicities, even those with repeated primes. The squared Hilbert–Schmidt norm can only increase. That enlarged squared norm equals

    J^(2j) E F₀(H−H')^(2j),

where H,H' are independent uniform on S and F₀ is formed from f_{0,p}(u)=∑_{i∈I_p} e(iu), real tests of uniform second moment ≤K. Bound the last moment by twice the expectation of the corresponding U_{2j} plus the repeated-factor error. The error after restoring J^(2j) costs N^(b+jk+o(1)). All frequencies in the distinct-prime term have multiplicity ≤(2j)!, denominator ≤P^(2j), separation ≥P^−4j. Thus the ordinary additive large sieve on S gives

    ‖Γ‖_HS² ≤ N^(max(b+jk,4b−z)+o(1)).

By Hilbert–Schmidt Cauchy, 2b≤2z−1.445+max(b+jk,4b−z). The right side is strictly increasing in z and equals 2b at z₀, impossible.

### Small amplitudes, j=7

Use the same real weighted tests f_p with the short-amplitude list, so the mean on Y is again ≥1/(2 log N) and the complete mean squares are ≤log N. The probability density of the actual pair (x,x+y) relative to independent uniform (X,S) has squared norm |S|/n. Cauchy on |F|^j and Jensen give

    E F(H−X')^(2j) ≥ N^(.49−z−o(1)),

for independent uniform H in S and X' in X. In the repeated-factor lemma this difference need not have two copies of one set. The same proof applies by bounding its residue density by the geometric mean of the two residue collisions times q, then applying Cauchy over q. Hence for b=jd=.2905>z−.49 the expectation of U_{2j} has the same lower bound.

Split the 2j positions into two blocks of j and negate all frequencies in the second block. Combine equal frequencies i within one block, writing c_i for its coefficient before the factor J^−j. Then |c_i|≤j! t^(j/2) and ∑|c_i|²≤N^(b+o(1)). Across the two blocks only coprime denominators occur, so i−l has multiplicity O_j(1) and spacing ≥P^−4j. Cauchy and the additive large sieve on S yield

    |E U_{2j}(H−X')| ≤ N^(−2b+(4b−z)/2+o(1)) ‖R‖_HS,
    R=∑_i |c_i|² x_i x_i*,     x_i=e(ix) on X.

Indeed the other squared sum is bounded by ∑_{i,l}|c_i c_l|² |E_X e((i−l)x)|² = tr R², now including all pairs. For G summing x_i x_i* over all modes at all denominators formed of j distinct selected primes, R≤O_j(t^j)G. In orthonormal point coordinates the diagonal of R is ≤N^(b+o(1))/m, that of G is ≤N^(2b+o(1))/m, and off-diagonal entries of G are at most N^(b+o(1))/m by divisor counting. Taking the trace against R, then using Cauchy off diagonal, gives

    ‖R‖_HS ≤ N^(max((3b−.49−jk)/2,b−jk)+o(1)).

Consequently .49−z/2≤max((3b−.49−jk)/2,b−jk). The latter equals b−jk=721/7200=.49−z₀/2, again impossible.

The [earlier desk comparison](../green47-58-astra2/coord-desk.md) still applies. Even N^.98 distinct sums permit every one to be prime by cardinality alone. The present restriction uses disjointness after reflection, plus the cubic estimate from that hypothesis.
