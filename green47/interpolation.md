# What univariate interpolation sees in Green 47

[Green 47 with finite exceptions](README.md) remains open. The determinant normalization below loses all residue labels, even when the polynomials can use the labels. The estimates also test uniform smallness on actual integer points.

## Exact denominators

For each prime p fix a nonempty mask Ωₚ in the field of p elements, of size rₚ. Let L_d consist of rational polynomials of degree at most d taking p-integral values on **every** lift Ωₚ + pℤₚ for every p. Assume rₚ>d for almost all p. Define

    vₚ(D_i) = ∑_{j≥0} floor(i/(rₚ pʲ)),    0≤i≤d.

The coefficients of Xⁱ attained by L_i form exactly D_i⁻¹ℤ. Here is the elementary p-ordering argument. List distinct representatives a₀,…,a_{rₚ−1} and take

    x_n = a_{n mod rₚ} + p floor(n/rₚ).

Modulo p^{j+1} this cycles through the rₚ pʲ allowed classes. In the first i+1 points each point has at most floor(i/(rₚ pʲ)) other points in its class. Thus each leading-coefficient denominator in Lagrange interpolation has valuation at most vₚ(D_i). Conversely the monic product over the first i points of X−x_n takes values of valuation at least vₚ(D_i), by counting the same classes. Choose a single monic integral polynomial congruent coefficientwise to these products modulo p^{vₚ(D_i)} by the Chinese remainder theorem, then divide by D_i. This proves attainment and gives a triangular ℤ-basis by successive leading-term subtraction.

Consequently any d+1 independent members of L_d evaluated by any fixed d+1 linear functionals have determinant

    det(functionals applied to 1,X,…,Xᵈ) · u / ∏_{i=0}^d D_i,     0≠u∈ℤ.

Both signs with |u|=1 occur. This applies to arbitrary point and derivative rows, including after deleting points and resetting d. For orders 0 through m_x−1 at each x, derivatives divided by their order factorial, the monomial determinant is up to sign

    ∏_{x<y} (y−x)^{m_x m_y}.

Indeed take the ordinary Vandermonde at clusters x+ht, t=0,…,m_x−1, divide by the within-cluster Vandermondes and let h tend to zero using Taylor expansion. Its prime valuations count precisely weighted pair coincidences modulo prime powers. Skipped derivative orders can change the monomial determinant.

## Half masks and the real interval

Pad each constrained odd prime to (p+1)/2 classes and let exceptional primes have full masks, including 2. Then D_i divides (2i)! by termwise comparison with its prime valuations. For a degree d>0 member f of L_d,

    max_[0,N] |f| ≥ 2(N/4)^d / D_d ≥ 2(N/4)^d / (2d)!.

Indeed the monic rescaling of cos(d arccos t) from [−1,1] has that first numerator as its alternating extreme value. Subtracting a strictly smaller monic competitor gives d sign changes in degree at most d−1. Thus a uniform bound below one cannot work at degrees up to √N/(log N)^100 for large N.

## Even on a discrete grid

Let S={s₁<⋯<s_m} satisfy s_j−s_i≥c(j−i)². This holds for integer sets obeying the Green 47 occupancy condition, with c depending only on the exceptional primes. For q points in an interval of length H, sum log differences over ordered distinct pairs. Counting coincidences modulo each good prime p≤q gives

    log H ≥ ∑_{good p≤q} (2/(p+1)−1/q) log p ≥ 2 log q − O(1).

Here q≥2. The elementary estimates used are ∑_{p≤q} log p=O(q), by dyadic summation of the prime divisors in (n,2n] of binom(2n,n), and ∑_{p≤q} log p/p=log q+O(1), by expanding log(q!) and bounding higher powers by q∑_p log p/(p(p−1)).

For any rational polynomial P integral on each Cartesian power of the padded lifts, let (d₁,…,d_k) be its lexicographic leading exponent with every d_i<m. Successive local interpolation gives absolute leading coefficient at least ∏ᵢ 1/D_{d_i}. At each step multiply the extracted leading coefficient by D_{d_i} to preserve integrality in the remaining variables. On the real side interpolate degree d>0 on d+1 nodes spaced floor((m−1)/d) indices apart. The leading-coefficient functional has norm at most

    (4d²/(cm²))^d ∑_{j=0}^d 1/(j!(d−j)!)² ≤ (16d²/(cm²))^d / (d!)².

Apply these functionals successively in lexicographic order. Using binom(2d,d)≤4ᵈ gives

    max_{S^k} |P| ≥ ∏_{i:d_i>0} (cm²/(64d_i²))^{d_i}.

In particular the grid need not match the chosen masks at all. For alternating P repeated points contribute zero. This rules out uniform smallness in low separate degrees even for combinations of determinants.

## Without padding

Assume again that S⊆[0,N] satisfies Green 47 half occupancy outside a fixed finite set of exceptional primes. Even if every mask is the exact support of S, there is a discrete obstruction for m≥√N/(log N)^100 and 1≤d≤m^{1/2−ε}, with fixed ε>0. Put

    B_d = ∑_{p prime, j≥0 : h=rₚ pʲ≤d} (log p)/h.

For q>d points of S in an interval of length H, the same ordered-pair count, now including prime powers, gives log H≥(1−d/q) B_d. Indeed the terms with h≤d contribute at least (1−d/q)(log p)/h each. Taking q=m gives B_d=O(log N).

Put T=d log N. For q≥m/(2d) add the first-power terms for good primes T<p≤q with rₚ>d. The excluded primes with rₚ≤d in this range contribute at most 2d B_d/T=O(1) to the comparison sum ∑ 2(log p)/p. Thus

    log H ≥ (1−d/q) B_d + 2 log(q/T) − O(1) ≥ B_d + 2 log(q/T) − O(1),

since (d/q) log N=o(1). For the d+1 spaced nodes above every pair spans at least m/(2d) points. Hence their minimum separation is at least

    C D_d^{1/d} (m/(2d² log N))²

for some C>0. Lagrange interpolation on these nodes bounds the maximum of a degree d member of L_d on S below by

    (C m²/(4d⁴ log² N))^d / (d+1),

which tends to infinity uniformly. Successive interpolation again multiplies these bounds for the positive lexicographic exponents in range.

The exact lattice formula allows arbitrary mask sizes. The factorial estimate uses padding. These arguments do not control normalized units, restricted tuples, higher degrees, or lattices adapted to more than full residue lifts. No inverse-sieve theorem of Green and Harper or other external structural result is assumed.

[Finite checks](../tests/test_inverse_determinants.py) cover interpolation denominators and confluent Vandermondes. Run `python3 -B -m unittest discover -s tests -p 'test_inverse_determinants.py'` from the repository root.
