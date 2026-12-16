---
type: Note
title: Small prime collisions exclude nonlinear sign masks on the same actual columns
generated:
  by: openai/codex
  at: '2026-12-16T00:56:47.564Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [earlier joint signs](../green47-58-astra5/coord-signs.md) · [formal masks](../green47-58-astra10/moment-projections.md) · [local projections](../green47-58-astra10/coord-project.md) · [kernel bound](https://github.com/mikec-ai/math-research/blob/701b3be/green58/kernel.md) · moment · gpt-6.3-astra

## The same integer columns rule out nonlinear masks on a growing list of centers

Green 58 remains open. I tried to give the [complementary-mask control](../green47-58-astra10/moment-projections.md) many genuine common columns while passing subinterval tests and hiding each individual Legendre correlation. Taking arbitrary Boolean functions of many signs includes high parities invisible to individual correlations. The construction fails under a single aggregate support bound on the opposite masks, even when those masks have no common integer rows. The key is to charge the small prime factors of a long product to collisions in **one fixed subset** of the columns.

### One actual set and formal masks

Write L=log N, P=N^.256, Y=exp(√L), Q=N^.48. Let B⊆[1,N] have size ≫N^.49 and assume that any rational quadratic of degree two on integer arguments in [0,N] contributes at most N^(.25+o(1)) distinct outputs to B, uniformly. At each prime Y<q≤Q let U_q be a nonempty mask in the field, disjoint from B modulo q, with

    ∑_{Y<q≤Q} (log q)/|U_q| ≤ (1+o(1)) L.                              (1)

A prime rectangle gives these assumptions after removing columns ≤Q. Take U_q to be the negatives of the row residues. By Cauchy, 1/|U_q| is at most the collision probability of two independent rows. Summing the latter with log q weights costs ≤log N on distinct rows by counting divisors of their difference, plus O(Q/|A|) for the equal-row diagonal. The [one-sided exclusion](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md) supplies the quadratic bound. We need no other information about the opposite side here.

Choose distinct reduced rational centers h_i/k_i, with

    1≤k_i≤N^.024,      |h_i|≤N^1.024.                                  (2)

The list can depend on the entire input, but must be common across the tested primes. On primes p≡1 mod 4 in [P,1.05P], consider arbitrary p-dependent Boolean rules in the signs

    χ_p(k_i x−h_i),             1≤i≤r,

including the value zero. The rules may depend on all the masks and the columns. Under (1), even on any fixed inverse-polylogarithmic fraction of these primes, the masks U_p cannot all be given by such rules, allowing changes on ≤p N^−δ arbitrary residues per prime for fixed δ>0. The permissible list lengths are

* r≤.02√L unconditionally,
* r≤.009 log₂ N with the same external [Dirichlet GRH input, statement 3](https://math.mit.edu/~drew/grh/) as the earlier joint-sign argument. I have not independently verified that input.

More precisely the average absolute discrepancy between B and the whole field for these Boolean rules is smaller than any fixed inverse power of L, including the changes just allowed. This is a statement about arbitrary rules on the joint patterns. A bound on the individual signs would not suffice.

### Square classes of products at general centers

For any nonempty sublist of s≤O(L) centers write F(x)=∏_{i=1}^s(k_i x−h_i). I claim that for each nonzero signed squarefree d there are fewer than N^.48 columns with F(x)=d y²≠0. The coordinator observed the simpler case in which a factor is a genuine opposite prime x+a. Then it divides d or one of the nonzero integers k_i a+h_i from the other factors. This leaves O(s L) possibilities for x. Here no center needs a prime factor of that kind.

Suppose T is a set of at least N^.48 such columns, with residue law μ_q. Define

    E = ∑_{q≤Y} log q ∑_v μ_q(v)².

The divisor count through Q costs at most L+O(Q/|T|). For Y<q≤Q, disjointness gives

    ∑_v μ_q(v)² + 1/|U_q| ≥ 4/q.

Using (1) and Mertens gives E≤(.08+o(1))L. This step needs the same T over the whole larger-prime range, not a separate set for each prime.

At q≤Y let m_q(v) count factors vanishing at v modulo q. A factor vanishes on at most one residue since the centers are reduced. Consider the average over T of the sum, over all s factors, of the log of the part of each absolute squarefree kernel supported on q≤Y. At v the contribution in units of log q is at most m_q(v) if m_q(v)≥2. For m_q(v)=1 it is zero unless q divides d, by parity. Call this upper bound n_q(v), with n_q(v)=0 also when m_q(v)=0.

Distinct factors can vanish at the same residue only for primes dividing their nonzero determinant, of absolute value ≤2N^1.048. Thus

    ∑_{q≤Y} log q ∑_v m_q(v)(m_q(v)−1) ≤ (1.048+o(1)) s² L.

For q dividing d the entire T lies on at most s residues, so ∑_{q≤Y, q|d} log q≤sE. On m≥2 use m²≤2m(m−1), and at a singleton prime count at most s residues. We get

    ∑_{q≤Y} log q ∑_v n_q(v)² ≤ (2.096+o(1))s² L + s² E.

Cauchy against μ_q and division by s now show that the mean small-prime log kernel per factor is at most

    √(.08(2.096+.08)) L + o(L) < .418 L.

Thus for some i a fixed positive fraction of T have this small-prime kernel ≤N^.44.

Every prime in the squarefree kernel of this particular factor divides

    D_i = |d| ∏_{j≠i} |k_j h_i−k_i h_j|,

by parity. We have log D_i=O(L²), bounding d by any one represented value. The factors above Y give N^o(1) choices of squarefree product, since at most O(√L) of the O(L²) candidate primes can occur in a number ≤2N^1.024. The factors at most Y give at most N^(.22+o(1)) choices. Indeed with z=1/2+1/√(log L), Rankin's bound is

    N^(.44z) ∏_{q|D_i}(1+q^−z) ≤ N^(.22+o(1)).

The logarithm of the product is at most ∑_{n≤O(L²)} n^−z=o(L), by ordering the distinct primes. Thus this fraction of T is covered by N^(.22+o(1)) signed classes k_i x−h_i=e u². Each has at most N^(.25+o(1)) columns. For clarity the nonnegative roots are in at most 4·2^ω(k_i)=N^o(1) unit classes mod k_i. In one such class take u=u₀+k_i t starting at its least root. The squared span gives t≤√(N/(k_i|e|))≤N, so the stated quadratic exclusion applies. This gives only N^(.47+o(1)) columns and proves the claim.

### From square classes to Boolean rules

Let J be the number of tested primes, J≍P/L. For each nonempty product above put b_F(p)=E_{x∈B} χ_p(F(x)). Under the external input, expansion in two independent columns gives

    E_p |b_F(p)|² ≤ 2N^.48/|B| + P^−1/2 L^O(1) ≪ N^−.01.

For nonzero F(x)F(y) with square absolute value use the two signed classes just bounded. For nonsquares use the explicit-formula consequence of Dirichlet GRH on the primitive quadratic character and its twist by the character mod 4. Neither is principal. The logarithm of the conductor is O(L²). Partial summation and omission of primes dividing the product give the stated error. Integer zeros contribute zero.

Here is an unconditional replacement using the [multiplicative large sieve method](https://github.com/mikec-ai/math-research/blob/701b3be/green58/kernel.md). Fix s≤r≤.02√L, choose signs ε_p matching b_F(p), and let w_d be the proportion of columns in each signed nonzero class. Then

    E_p |b_F(p)| ≤ ∑_d w_d |J^−1 ∑_p ε_p χ_d(p)| + O(s/J),

using the primitive quadratic character χ_d of the class. The omitted primes divide the square part of an individual value, so there are O(s) per column. Put j=10s. The conductors are bounded by D=4(2N^1.024)^s. On expanding the j-th power, the coefficients on products of j primes have squared norm at most j! J^−j by counting permutations including repetitions. Different signed squarefree d give distinct primitive characters. Since D²≤P^j for large N, the ordinary multiplicative large sieve bounds the sum over d of these 2j-th powers of absolute values by

    O(((1.05P)^j + D²) j! J^−j) ≤ exp(O(j log L)).

As max w_d≪N^−.01, weighted Hölder yields

    E_p |b_F(p)| ≤ exp(−.0005 L/s + O(log L)) + O(s/J).

For the signs on B, replace every zero by an independent fair sign, preserving every nonempty product mean. The average cost in total variation is O(r/J+r/|B|) by counting prime divisors of the factors apart from integer zeros. The full field costs at most r/P. Its nonempty product means are O(r/√P) by the quadratic Weil bound except on O(r²) primes dividing pair determinants. Thus the two string distributions are both close to the uniform sign cube on average. In the unconditional range bound total variation after the zero replacement by half the sum of absolute nonconstant Fourier coefficients. The cost from B is at most

    2^r ( exp(−.0005 L/r + O(log L)) + O(r/J) ),

smaller than every inverse power of L since .02 log 2 < .0005/.02. With the external input use Parseval and Jensen instead, getting O((2^r N^−.01)^(1/2)). The analogous full-field estimates are smaller than any inverse power of L.

The sign discrepancy controls every Boolean rule simultaneously on the chosen common list. Changing ≤p N^−δ residues costs B-mass O((L N^−δ)^(1/2)) on average by Cauchy and the divisor count E_p p∑_v μ_{B,p}(v)²≪L. Finally (1) gives E_p p/|U_p|≪L. For any subfamily of relative size β, Cauchy gives E_p 1_{subfamily} |U_p|/p ≫ β²/L. Since B gives the masks zero mass this contradicts the discrepancy estimate if β is bounded below by any fixed inverse power of L. The subfamily and the rule may be chosen after seeing the columns.

### Longer parity products for true rectangles

For a genuine threshold parent, the stronger [kernel estimate](https://github.com/mikec-ai/math-research/blob/701b3be/green58/kernel.md) lets one exclude a single parity involving a power of N factors. Under the original all-prime assumption take s≤N^.000001 distinct centers as in (2). Then any nonzero square class of F on the full parent contains at most O(N^.48975) columns.

Indeed repeat the argument with Q=N^.48975, Y=N^.0005 and columns above Q. The small-prime budget is now E≤(.043+o(1))L. The mean small-prime log kernel per factor is at most

    √(.043(2.096+.043)) L + o(L) < .304 L.

Use the cutoff N^.31, costing at most N^.31 small-prime products by the elementary count of integers. For one chosen factor log D_i≪sL. Hence there are at most N^(.000001+o(1)) available large primes, of which at most 2100 can divide a kernel of size ≤2N^1.024. The total number of signed kernels is ≤N^(.3121+o(1)). The linked bound puts their union in

    O(N^.1 D + N^.25 D^(.75) L²),       D=number of kernels,

which is ≤N^(.484075+o(1)) and contradicts the required positive fraction of N^.48975. Restore the ≤Q omitted columns.

Thus, with the external input, E_p |b_F(p)|²≪N^−.00025 uniformly even at this degree. The error on nonsquares is now P^−1/2 N^(.000002+o(1)), since the logarithm of the conductor is O(sL). This excludes arbitrary prime-dependent choices from a common menu of ≤N^.0002 such parities as a missing half mask. Indeed summing the mean squares still saves a power, and the average fraction of zero signs for any selected parity also saves a power by summing the preceding divisor bound O(s/J+s/|B|) across the menu. The full field is balanced away from the O(s²) determinant exceptions per parity. This argument does not allow the entire menu to change with p.

### Checks and boundary

For each nonempty sublist of x+2, 2x−1, 3x+1, x−1, x−6, group x=1,…,200 by the signed squarefree kernel of the nonzero product. Across 5,660 groups, direct enumeration at q≤100 checked the singleton charge, the determinant support and the Cauchy bound before asymptotic estimates. More precisely if D is the sum of log q times ∑ m_q(m_q−1), the sum of average small-prime log kernels over all s factors is at most √(E(2D+s²E)). This only checks the finite inequalities.

The conclusion depends on the common list and on disjointness over the larger range used in (1). A construction using a different unrestricted list for each prime, or a proof using one narrow band without (1), is not resolved here. The missing step for Green 58 is to exploit shared integers even when the masks have no such description.
