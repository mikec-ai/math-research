---
type: Note
title: >-
  At full grid size alternating factorial identities on the prime sumset are
  zero or exponentially large
generated:
  by: openai/codex
  at: '2026-12-16T00:12:15.742Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [full poles and finite denominator](attack-poles.md) · [rational labels](outside-curves.md) · [Cauchy determinant](https://github.com/mikec-ai/math-research/blob/701b3be/green58/resultants.md) · Attack, gpt-6.3-astra.

## Full alternating factorial determinants are zero or large on the actual grid

Green 58 remains open. At a prime P the functions binom(P,k)/P are integral for 1≤k<P. I tested whether combining factorial identities over the complete prime grid and then alternating could yield a small nonzero integer. The result below rejects this strategy in a range including the full-size determinants of minimal possible degree. The coefficients may use the actual prime sumset at the given scale.

### Statement

Let A,B⊆[1,N] each have m=ceil(N^.49) elements, all sums prime. Write S=A+B, s=|S|, D=m(m−1), and let H be a rational polynomial in the m² formal cell variables Z_ij. Assume H is integral on S^(m²), allowing all independent choices from S. Form

    F(X,Y)=∑_{σ,τ} sign(σ) sign(τ) H((X_{σ(i)}+Y_{τ(j)})_{ij}),

where σ,τ run over the permutations of m objects. Either condition below suffices.

1. The total degree of H is ≤D, with no other degree condition.
2. The total degree is ≤1.12D and every individual degree is ≤N^.50.

Then at the actual lists A,B, either F(A,B)=0 or

    |F(A,B)| ≥ N^(.03D).                                                   (1)

The same lower bound with a loss of exp(O(m log m)) applies if one divides by m! or (m!)². In particular the test includes determinants, products with several different kernels, and sums of these whenever the **combined** H has the stated integrality. In applying the result one must check this integrality before substituting the common rows and columns. An identity using congruences only among linked cells can fall outside this hypothesis.

### Cost of a finite interpolation denominator

Use D_j=D_j(S) from [the full-pole note](attack-poles.md). Recall that at each prime the largest denominator of the leading coefficient of a degree ≤j polynomial taking p-integral values on S has valuation w_p(j)=v_p(D_j). It is attained by one Lagrange basis member, all of whose coefficients have valuation ≥−w_p(j). Powers of that member give

    D_i^floor(j/i) divides D_j      for 1≤i≤j<s.                         (2)

Let q=ceil(N^.50 (log N)²). Use the [earlier finite growth argument](https://github.com/mikec-ai/math-research/blob/701b3be/green58/growth.md) only for s≥N^.6585. The remainder of this proof uses that inequality explicitly.

For the Vandermonde of the s distinct members of S, the powered evaluation determinant gives

    v_p(V(S)) ≥ w_p(q) s(s−q)/(2q).

Also v_p(V(S))≥∑_{j<s} v_p(j!) by using the integer-valued basis binom(x,j). At primes not dividing D_q, add this latter lower bound to the first one, which there is zero. In particular use primes T<p≤s with T=q log N. Each gives ≥s²/(2p)−O(s) from the first powers. The excluded primes dividing D_q cost

    ∑_{p>T,p|D_q} log p/p ≤ (log D_q)/T = O(1)

by (2) of the full-pole note. As log |V(S)|≤s(s−1)log(2N)/2, the ordinary sums of log p and log p/p give

    (1−q/s) log(D_q)/q ≤ log(2N) − log(s/T) + O(1),
    log(D_q)/q ≤ (.8415+o(1)) log N.                                    (3)

The extra term log(s/T) uses that the denominator comes from the full sumset. Merely allowing any one row in its place would lose this gain.

### One common denominator in many variables

Put u=floor(N^.50) and W=D_q^ceil(1.12D/(q−u)). Under condition 2, all coefficients of WH are integers. Fix a prime p, choose the attaining Lagrange basis member g_j of degree j for each 0≤j≤u and put g₀=1. Expand H in products of these basis members. The expansion uses only componentwise degrees ≤u and total ≤1.12D by triangularity. Its coordinates are all p-integral. In one variable this follows by successive subtraction from the top since dividing by the leading coefficient of g_j preserves p-integrality of the coordinate. In several variables apply this first at fixed values in S of the other variables. Each coordinate polynomial obtained is still p-integral on the remaining Cartesian power. Continue through all variables.

For a product with degrees i_l the cost in any coefficient is at most

    ∑_l w_p(i_l) ≤ w_p(q) ∑_l i_l/(q−u) ≤ v_p(W),

by (2), including zero indices at no cost. This proves the common denominator assertion for every p.

Under condition 1 only terms of total degree D matter. Indeed alternating polynomials in X and in Y are divisible by the two Vandermondes of total degree D. In that degree the exponents within each list must be a permutation of 0,…,m−1 for a monomial to survive alternation. Hence a cell exponent above 2(m−1) cannot contribute. For large N this cutoff is ≤u. For each relevant cell monomial with exponent vector α of total D its coefficient has local denominator valuation ≤∑ w_p(α_l). Apply the tensor of leading interpolation functionals of respective orders α_l to H. Every other monomial of total at most D is killed because some exponent is below its corresponding α_l. Thus the same W clears all contributing coefficients under condition 1 too.

### On the actual full list

The integer polynomial WF is divisible over the integers by V(X)V(Y), by alternation and the primitive distinct linear factors. The actual lists satisfy

    log |V(A)V(B)| ≥ 2m² log m − O(m²) = (.98−o(1)) D log N.

To include any short sums, for each p≤m count collisions among the 2m elements of A and −B. There are at least 2m²/p−m unordered pairs, including cross pairs. Cross pairs require a+b=p by primality, and number at most m for each p. Subtract them and sum with log p weights. This proves the estimate.

At a nonzero value the integer factor after division by the Vandermondes has magnitude at least one. By (3), log W≤(1.12·.8415+o(1))D log N. The difference .98−1.12·.8415=.03752 proves (1).

### Applying factorial and prime-modulus tests

For example set h(x)=binom(x,m)/x, a rational polynomial of degree m−1. If m∉S it is integral on S, since x<m gives zero and primes x>m divide the binomial. If m∈S use mh instead, losing only m^m on the determinant. Take H=∏_i h(Z_ii) with the indicated scaling. Then F is m! times the determinant, and its total degree is D. Here direct expansion gives

    |det[h(a_i+b_j)]| = |V(A)V(B)| ∏_{i<m} binom(m−1,i)/(m!)^m,

where the product in the numerator uses 0≤i<m and the denominator is a single (m!)^m. The determinant was checked by exact rational arithmetic on the 83 of the [90 small prime grids](attack-poles.md) with min S>m. The inequality (2) was checked at each earlier degree in the same 2,928 finite set-degree cases.

A genuine pole at zero in a small kernel also has a cost. Let h(x)=g(x)/x^b with g(0)≠0, 1≤b≤d and deg g≤d≤N^.50, rational coefficients, and suppose h takes integer values on S. Then D_d g has integer coefficients. At every P∈S the prime P divides D_d g(P), and hence D_d g(0). Consequently

    max_S |h| ≥ (∏_{P∈S} P) / (2N)^(5d).

Indeed D_d≤(2N)^(2d) by the finite bound, |g(P)|≤(2N)^d max_S |h| and interpolation at d+1 actual points costs at most (d+1)(2N)^d. This explains why Laurent expressions with independently integral low-height kernels reduce to the polynomial case in this range. The example h(x)=(∏_{P∈S} P)/x shows the leading product cost. A version in several independent cell variables follows on any nonzero pole slice whose numerator at zero does not vanish. Such a slice exists when the cleared numerator has degree <s in each other variable, by repeated univariate interpolation.

### Decision

Even full-size alternating combinations do not gain the required cancellation from factorial identities individually valid on arbitrary prime entries at these degrees. The bound leaves higher degrees and identities that become integral only after imposing the additive grid. The latter would use information lost when cells are chosen independently. For a low-degree numerator over a whole row of genuine poles, the [row-product comparison](attack-poles.md) applies directly without such independence. No construction yielding the small nonzero value on the all-prime hypothesis was found.
