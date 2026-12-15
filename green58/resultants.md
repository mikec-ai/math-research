# What a Cauchy determinant detects in Green 58

[Green 58](scope.md) remains open. Two natural ways of extracting extra divisibility from an all-prime sum grid fail. Repeated prime sums give no saving in the common denominator of the determinant expansion. For fixed reciprocal powers, the extra divisor forced by local avoidance alone has logarithm at most O(m log m) on an m by m grid. **Exact occupied residue sets can force additional divisibility**, even on a genuine prime grid. The distinction matters for any attempt to use the [joint sieve](scope.md#joint-energy-and-large-prime-factors).

## The denominator and the two Vandermondes

Let A and B each be lists of m distinct positive integers. Write

    x_ij = a_i + b_j,    R = ∏_{i,j} x_ij,
    V_A = ∏_{i<j} (a_j − a_i),    V_B = ∏_{i<j} (b_j − b_i).

The resultant of the monic polynomials with roots A and −B is R. For an integer k≥1 put

    Q_k = R^k det[x_ij^(−k)] / (V_A V_B).

This is an integer polynomial in the two lists. Clearing the denominators gives an alternating polynomial in each list, divisible by every corresponding difference. The distinct linear factors are pairwise nonassociate primes in the polynomial ring. The quotient is homogeneous of degree (k−1)m(m−1).

If all x_ij are prime, the least common multiple of the denominators of the individual permutation terms is **exactly R^k**. For each prime q the cells with value q form a matching, since a row or column cannot repeat a value. Extend this matching to a permutation. Its denominator includes the entire q-part of R^k. Different primes may use different permutations.

Cancellation after summing is a separate question. For k=1 we have Q₁=1 by the computation below. If all sums are prime and exceed both list diameters, even the reduced denominator of the determinant is R. No prime in R divides either Vandermonde.

## A local divisor bound

For each prime p in a finite list, fix any two nonempty allowed sets U_p,W_p modulo p with U_p disjoint from −W_p. Suppose p^e(p) divides Q_k for **every** choice of distinct positive integers within each list with a_i mod p in U_p and b_j mod p in W_p. There is no height bound. Each list may use just one allowed residue. Then

    ∏_p p^e(p) divides H_k(m) = ∏_{j=0}^{m−1} binom(k+j−1,j).

For fixed k this gives log H_k(m)=O_k(m log(2m)). The same bound applies if the allowed sets are imposed simultaneously at all listed primes, by the Chinese remainder theorem. In particular it applies to a rule requiring only that every sum be a unit at the tested primes.

**Proof of the specialization.** Set a_i=u+z_i and b_j=v+w_j with t=u+v nonzero. The value of Q_k when all z_i,w_j vanish is

    t^(k m²) det [ [z^i w^j] (t+z+w)^(−k) ]_{0≤i,j<m}.

Indeed, expand the determinant as a power series. It is alternating in both variable lists, so its lowest possible degrees are m(m−1)/2 in each. The coefficient of the monomial with successive exponents 0,1,…,m−1 in both lists is the determinant of the displayed coefficients, by the permutation expansion. This monomial has coefficient one in the product of Vandermondes. Only the constant term of R^k contributes at these degrees.

Extracting signs and powers of t from rows and columns gives t^((k−1)m(m−1)) times the determinant of the coefficient matrix of (1−z−w)^(−k), truncated to indices 0 through m−1. To evaluate the latter, transform the generating function by

    F(z,w) ↦ (1+z)^(−k)(1+w)^(−k) F(z/(1+z), w/(1+w)).

In each variable this replaces a monomial of degree j by itself plus higher degrees. On the truncated matrix it acts on the two sides by triangular matrices with diagonal one, preserving the determinant. The transformed function is (1−zw)^(−k). Its diagonal coefficients give exactly H_k(m). This also proves Q₁=1, since its degree is zero.

For each p choose u,v representing one allowed residue on each side. Then p does not divide t. Take distinct positive lifts congruent to u and v respectively modulo p^e(p). Evaluating the integer polynomial on the lifts gives the same residue as on the two constant lists. The specialization forces p^e(p) to divide H_k(m), as claimed.

## What the actual masks add

For k=2 and m=2 one has Q₂=x₁₁x₂₂+x₁₂x₂₁. Take A={1,9}, B={22,28}. The sums are 23,29,31,37. Modulo 5 the occupied sets are {±1} and {±2}. Requiring both lists to occupy these sets exactly forces Q₂≡0 modulo 5 by substitution, independently of the ordering or lifts. Here Q₂=1750, whereas H₂(2)=2.

In [the trimmed Green 58 setting](scope.md#joint-energy-and-large-prime-factors), the masks are actual supports with multiplicities coming from the same bounded integers at every prime. One may fix even those very masks as *allowed* sets in the local divisor bound. The collapsed lists used in the proof lose their occupancy and multiplicity information. The example shows why the conclusion need not survive these additional requirements.

For scale, trim to equal sizes m comparable to N^.49 with all sums exceeding m, as is possible by first discarding values ≤⌊N^.49/2⌋ and then taking m=⌊N^.49/2⌋ on each side. For p≤m the 2m entries of A and −B have at least ((2m)²/p−2m)/2 unordered equal-residue pairs by Cauchy. All are within lists. Summing with log p weights gives

    2m² log m − O(m²) ≤ log |V_A V_B| ≤ m(m−1) log N.

Here the lower bound uses Mertens' estimate and the upper bound uses the integer range. The gap between these estimates is (.02+o(1))m² log N. The local divisor above is negligible even on that scale. For k>1 the numerator also contains Q_k, so its own archimedean size must be controlled before extra divisibility could give a contradiction.

## Fixed linear combinations with complex coefficients

The local test using only unit sums also fails for any fixed nonzero kernel

    f(x)=∑_{l=1}^k c_l x^(−l),    c_l in ℤ[i],    c_k ≠ 0.

Use R^k det[f(x_ij)]/(V_A V_B), a polynomial over the Gaussian integers. Here divisibility by a rational prime power means divisibility of both integer components. Assume the divisibility holds for every pair of lists with all sums nonzero modulo that prime, without prescribing masks. The product of all such prime powers again has logarithm O_f(m log(2m)).

Indeed the same specialization is t^((k−1)m(m−1)) times a polynomial P(t). Its determinant uses the first m coefficients in each variable of

    ∑_l c_l t^(k−l) (1−z−w)^(−l).

Thus deg P≤(k−1)m and P(0)=c_k^m H_k(m)≠0. The preceding triangular transformation replaces each kernel by

    (1+z)^(l−k) (1+w)^(l−k) (1−zw)^(−l).

For 1≤t≤2(k−1)m+2 every truncated coefficient is polynomially bounded in m for fixed f. This follows by expanding the three factors by the binomial formula, with at most m terms contributing to a coefficient. The determinant expansion therefore gives |P(t)|≤exp(O_f(m log(2m))).

Among these integers there are two consecutive values t₁,t₂ at which P is nonzero. Otherwise each disjoint consecutive pair supplies a distinct root, exceeding the degree bound. At each p at least one of t₁,t₂ is a unit. Choose u=0 and v equal to that value in the lift argument. Every forced prime power therefore divides P(t₁)P(t₂), proving the bound by its nonzero complex magnitude.

This argument allows cancellation at a particular specialization. It does not cover arbitrary complex exponents, changing poles, or estimates using the real size of the determinant on the original grid. A useful next test would require a quantitative gain from the actual joint residue counts and a matching upper bound on the same integer polynomial.

[Finite checks](../tests/test_inverse_determinants.py) cover denominators, coefficient determinants and exact occupied sets. Run `python3 -B -m unittest discover -s tests -p 'test_inverse_determinants.py'` from the repository root.
