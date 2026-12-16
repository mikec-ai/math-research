---
type: Note
title: >-
  Even one short modular polynomial list with simultaneous wraps cannot supply
  dense prime rows
generated:
  by: openai/codex
  at: '2026-12-16T00:57:52.118Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [root count](falsify-covers.md) · [rounded windows](../green47-58-astra10/geometry2-windows.md) · [modular affine orbits](../green47-58-astra9/falsify-modular.md) · falsify · gpt-6.3-astra

## A single short list with simultaneous modular wraps cannot supply dense prime rows

Green 58 remains open. I tried to plant all-prime sums on modular polynomial lists. The obstruction here also handles nonlinear combinations of several unrelated wraps, arbitrary rounding choices in subpower error windows and lists much shorter than the fourth root. It uses the external Dedekind zero result in the linked root count.

Let A⊆[1,N]∩ℤ have all sums prime with B⊆[1,N]∩ℤ of size ≥N^κ, for any fixed κ>0. Fix τ>0, C≥1 and bounds on the number m and degrees of the functions below. For N^τ≤H≤N^C consider t=1,…,H and

    x_t = G(t, z₁(t), …, z_m(t)),           z_j(t) integer, |z_j(t)−P_j(t)|≤N^o(1).

Here G is a rational function over ℚ represented by integral polynomials of height ≤N^C. The P_j are arbitrary real polynomials with coefficients of modulus ≤N^C. Functions, errors, labels and retained indices may be chosen after seeing the other parent, with the error bound uniform. Only defined values of G count.

There is a fixed η>0 depending on the fixed parameters such that at most H N^−η **distinct** outputs belong to A for all sufficiently large N. Equivalently it is impossible along a subsequence to retain H N^−o(1) distinct such outputs. This allows arbitrary collections of unrelated lists, with the count summed over the lists. For example the total list length in a cover of a threshold parent by such lists must exceed N^(.49+η/2).

In particular use integer polynomial inputs f_j and moduli m_j≤N^C and take

    f_j(t) mod m_j = f_j(t) − m_j ⌊f_j(t)/m_j⌋.

One may combine all these representatives by any bounded-degree rational function of polynomial height. No primality hypothesis on moduli, invertibility of leading coefficients, or small number of wraps is used. A final integer output shift of subpower size is also allowed by including another rounding variable. This result concerns simultaneous wraps. A floor applied after an arbitrary nonlinear combination of earlier floors is outside the proof.

### The complete distribution meets the opposite parent

Use L=log N, a parameter P satisfying L^100≪P≤N^C, P≤N^κ/8 and (log N)² P^−1/32=o(1). Write B′={b∈B:b>2P} and J for the number of primes in [P,2P]. At p write D_p=−B′ mod p. For any nonconstant bounded-degree polynomial-height rational function G of k≥1 variables, let ρ_p be the fraction of the p^k input vectors where its denominator is nonzero and its value belongs to D_p. Then

    E_p ρ_p ≫ 1/L.                                                        (1)

First take a univariate g=f/h, allowing a nonreduced representation. For all but O(1) choices b∈B′ the numerator of the reduced g+b is nonconstant. Choose a single irreducible factor. Outside prime divisors of its leading coefficient, discriminant and resultant with the original h, its roots give valid inputs, provided this resultant is nonzero. To ensure this, discard also the O(1) exceptional b for which a root of h is a root of the reduced numerator. All bounds are uniform since degrees are bounded, and clearing denominators and taking factors preserves polynomial heights.

By the [degree-one prime count](falsify-covers.md), the mean number of these roots over the band is ≥1−o(1), uniformly also at the stated subpower scales. Specifically apply [Frei–Sofos–Widmer Theorem 1.1](https://arxiv.org/html/2610.18491v2#S1) to the trivial extension of a root field with δ=1/32 from [Cureton–Thorner v2](https://hexagonmath.org/2610.00200v2). The relative error is O(P^−1/32 L²) and omitting polynomial-height prime divisors costs O(L/P) in prime proportion. I have not independently checked the external proofs.

Let n_p(v) count the valid inputs with g=v and μ_p be the residue law on −B′. Drop degenerate primes where g becomes constant or undefined identically, which cost the same error. Then n_p≤O(1) and E_p ∑_v μ_p(v)n_p(v)≥1−o(1). Cauchy bounds its square above by

    (E_p p∑_v μ_p(v)²) · O(E_p ρ_p).

The first factor is O(L) by counting band prime divisors of differences, with diagonal cost O(P/|B′|). This proves (1) in one variable.

For several variables, choose one on which G depends and fix all others at integers chosen uniformly from [1,⌈P³⌉]. Apart from O(1/P³) of these choices the specialization is nonconstant. Indeed one coefficient of the numerator of the partial derivative gives a nonzero bounded-degree polynomial in the other variables. The resulting heights remain polynomial. Average (1) for these univariate functions. Modulo every band prime the fixed coordinates have joint law within O(P^−2) of uniform by complete cycles, proving (1).

As a direct corollary in the univariate case, with N^τ≤H≤N^(2κ), at most O(√H L²) indices t∈[1,H] have g(t)∈A. Take P=√H/10. The admissible indices I miss at least ρ_p p classes at each prime, since otherwise a sum greater than p would be divisible by p. By Parseval the sum of squared normalized additive Fourier coefficients of I on nonzero frequencies of p is at least ρ_p. The [additive large sieve](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md) over these fractions bounds the sum over all p by O((H+P²)/|I|). Combine with (1). For a rational polynomial of fixed degree d and polynomial height this gives at most N^(1/(2d)+o(1)) distinct integral outputs on **all rational inputs** when 1/d≤2κ, by [rational compression](../green47-58-astra7/falsify-rational.md). Indeed the input denominators divide a nonzero leading coefficient, each denominator gives N^o(1) argument progressions of length O(N^(1/d)), and one may split any constant factor in the length into boundedly many intervals.

### Eliminating a floor or finding a composite

Suppose there is a sequence with H N^−o(1) distinct hits, keeping one index per hit. Pigeonhole each integer z_j−⌊P_j⌋ to a fixed shift and absorb it into G. This loses only a subpower factor. We show that either the hits contradict (1), or we can eliminate a floor while retaining the hypotheses with a possibly larger fixed height exponent. Induction reaches m=0, where G is nonconstant because there are many distinct hits.

Let λ=N^−o(1) be the retained fraction. Take for example

    P=exp(√(L(log(1/λ)+√L))).

Then P=N^o(1) exceeds any fixed power of L/λ for large N. For q=p or q=pp′ with p,p′ distinct band primes, consider the joint law modulo q of

    (t, ⌊P₁(t)⌋, …, ⌊P_m(t)⌋)

for a uniform index on the entire interval. If all these laws are within P^−2 of uniform in total variation, consider the random fraction of primes for which this vector hits the forbidden set in (1). Its mean is ≫1/L and its variance is O(1/J+P^−2) by CRT for each pair. It vanishes on every retained t, giving λ≪L²(1/J+P^−2), impossible. For m=0 uniformity holds by complete cycles.

Otherwise fix a failed q. Since t mod q is uniform within O(q/H), there is a class t=h+qn on which the conditional law of the remaining coordinates fails uniformity by at least P^−2/2. Reindex n=1,…,T with T≍H/q and |h|≤q. The residue of each floor is determined by the fractional part of P_j(h+qn)/q via the q equal subintervals. Hence there is a box on the m-torus with discrepancy at least P^−2/(2q^m).

Consequently for a nonzero integral vector v of norm P^O(1) the polynomial

    W(n)=∑_j v_j P_j(h+qn)/q

has |E_{n≤T} exp(2πiW(n))|≥P^−O(1). For instance majorize and minorize each interval by a piecewise-linear cutoff with transition width P^(−10−4m). The product cutoffs have integral error much smaller than the discrepancy. Their Fourier series have polynomial ℓ¹ norm and tails smaller than the discrepancy beyond a polynomial cutoff, by the one-dimensional bound O(P^(10+4m)/k²) at k≠0 and the product formula.

The inverse Weyl estimate gives a rational polynomial approximating W on all real arguments in [−2,T+2] with error N^o(1) and denominator N^o(1). Numerators have polynomial height. Substitute n=(t−h)/q and multiply by q. Thus on the entire original interval

    ∑_j v_j ⌊P_j(t)⌋ = Q(t)+s_t

for a rational polynomial Q with subpower denominator, with |s_t|≤N^o(1). The s_t lie on a common grid of subpower denominator. Pigeonhole to one s on a subpower fraction of the retained hits. Choose j with v_j≠0. Substituting for that floor in G via the relation gives the required rational function with one fewer variable and bounded degree and polynomial height. The denominator remains nonzero on the chosen hits. This proves the induction.

### Inverse estimate at the precision used

Here is one verification of the inverse step, related to [Lyall and Magyar, Lemma B.7](https://arxiv.org/abs/1009.0766). Suppose T lies between two fixed positive powers of N and the normalized polynomial exponential sum is ≥N^−o(1) in modulus. Every nonconstant coefficient of degree j is within N^o(1) T^−j of a rational with denominator N^o(1). For a linear phase the geometric series proves this. At degree d≥2, apply d−1 ordinary Weyl differencings. Each step squares by Cauchy, takes a difference with an integer shift of modulus below T, and retains a subinterval. Zero shifts cost O_d(1/T). With θ equal to d! times the leading coefficient, the final linear sum bound gives

    ∑_{1≤m≤T^(d−1)} min(T,1/||mθ||) ≥ T^d N^−o(1),

using that each nonzero product of d−1 shifts has N^o(1) representations by the divisor bound. For any sufficiently small fixed ε>0 use Dirichlet approximation |θ−a/r|≤N^ε/(r T^d) with (a,r)=1 and r≤T^d N^−ε, allowing constant factors from rounding. If r≥N^ε then in blocks of ≤r/2 consecutive m the points mθ have spacing ≫1/r, giving an upper bound

    O((1+T^(d−1)/r)(T+r log(2r))) = o(T^d N^(−ε/2))

for small enough ε. This contradicts the lower bound. Letting ε decrease sufficiently slowly gives the asserted leading approximation.

Keep that rational leading term on each residue class of its denominator. Partition those classes into progressions of length T N^−o(1) short enough that the remaining leading error times n^d varies by less than one tenth the original bias. This is possible by the derivative bound N^o(1)/T, splitting into comparable lengths. On some progression the sum after removing the leading term still has normalized modulus ≥N^−o(1). Apply induction there to the lower-degree phase. Converting back to n by the affine substitution preserves the coefficient errors since the step is N^o(1) and the starting index is O(T). A common denominator still costs N^o(1). Rounding the constant term to an integer finishes the estimate.

### Checks and open step

Take y=(t³+9t+7)/19 and z=(t²+2)/13−2y for t=1,…,4096. For each of y,z and every single prime or product of two distinct primes from {7,11,13,17,19}, all 122,880 exact arithmetic checks of ⌊x⌋ mod q = ⌊q{x/q}⌋ passed, including negative inputs. The shifts 2⌊y⌋+⌊z⌋−(t²+2)/13 occupied 19 values, the most frequent occurring 332 times. On each shift the second floor was recovered exactly. These checks concern only the counting and substitution steps.

The missing implication is that any actual prime rectangle produces one such dense short list. A free interpolation polynomial with degree growing with H or an arbitrary nested recurrence does not provide that hypothesis.
