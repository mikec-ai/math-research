# Audit and extension of the prime product argument

This extends the [Astra product argument](https://github.com/mikec-ai/math-research/blob/0c31df33e988370dd1def3f5328ed7117139536b/peer-notes/green47-58-astra4/attack-tensor.md) by varying both product orders and conditioning on a level. It also imposes a narrow power window on the spectrum in the limiting growth case.

The parallel [endpoint calculation](https://github.com/mikec-ai/math-research/blob/2ec728eee61e5051f5ca4816176e4329a49a1f0c/peer-notes/green47-58-astra4/attack-endpoint.md) gives the same exponents via a different cubic proof. This refines the earlier [fixed orders](products.md).

## Claims and scope

Use threshold parents A,B⊆[1,N] of size M=⌈N^.49⌉ with all sums prime. Orient B as the squared side of the [sharper cubic bound](sharp-grid.md), so ∑ r_A r_B²≤N^(1.470+o(1)). With r(h) counting sum representations, the following conclusions are conditional on that bound and the [preliminary level restrictions](level-energy.md).

* Put e₀ equal to the smaller root of .5e²−1.96e+.36015=0, approximately .19327987502. Then |A+B|≥N^(.98−e₀−o(1)), of exponent approximately .78672012498, and ∑ r(h)²≤N^(.98+e₀+o(1)).
* At growth exponent .98−e₀, the nonconstant squared Fourier mass on B at small fixed prime exponents must concentrate near p^−σ, where σ=1−(3e₀−.49)/(.49−e₀). Precise quantifiers are given below. This does not exclude such spectra or prove Green 58.

## A product test on a level

Write X,Y for independent uniform members of A,B and H=X+Y. Let G be a dyadic level with r(h) between m and 2m, m=N^(t+o(1)), Pr(H∈G)=ρ=N^(−δ+o(1)). Set e=t−δ. Use W for an independent random variable with law H conditional on G, and Z for the law of Y conditional on G. The level case needed below has e≥.193, t≤.25, so δ≤.057. In particular W and Z have largest atom at most 2m/(ρ M²) and 1/(ρ M) respectively.

Fix d>0 small, P=N^d and choose J=N^(d+o(1)) primes in (P exp(−√log N),P] as in [the level proof](level.md), with the residue squared norms of Z and of X trimmed through P at most (log N)². Every such prime has

    (log N)^−2 ≤ ∑_{a≠0 mod p} |v(a/p)|² ≤ (log N)²,     v(i)=E e(i Z).

Here e(x) in Fourier expressions denotes exp(2πix). The lower bound uses only that every Y avoids the negatives of the trimmed X residues. For a number 0<λ<1 split these nonzero modes according to whether |v(i)|²≥P^(−1+λ) (large) or smaller. Either list carrying total squared mass J N^−o(1) suffices for its corresponding implication.

Let L be a positive even integer and S a positive integer, both fixed before passing to the limit. Put b=Ld, c=Sd. We only use .25≤b,c<.40. The resulting tests are

    Large mass forces    Ld λ ≤ .49−2e    or    b ≥ .245+e/2−δ.
    Small mass forces    e/2 ≤ max(c λ,(2c−.49+c λ)/2), provided c>.49−t.       (1)

Here is a derivation with all conditioning factors retained.

For X and W use their probability Hilbert spaces. Define D by

    Df(x)=ρ^−1 E_Y [1_G(x+Y) f(x+Y)].

Then ⟨e(iX), D e(iW)⟩=v(i), and in orthonormal coordinates (DD*)_{x,x'}≤r_B(x−x')/(ρ M m). Consequently

    ‖D*D‖_HS² ≤ N^(.49−2e+o(1)).

The joint conditional law of (X,H) given G has squared density norm relative to independent X,W equal to M|G|/(ρ M²)≤M/m. Indeed on a valid incidence the density is M/r(h), so this follows also by integrating that density against the conditional law.

For any symmetric selected list I_p put f_p(y)=∑_{i∈I_p} conjugate(v(i)) e(iy). Write F=J^−1∑ f_p, V=J^−2∑ f_p², and U_l for the contribution to F^l of ordered tuples of distinct primes. As in the source, for fixed j one has

    U_{2j}≥F^{2j}/2−O_j(V^j).

To see it, separate the equality patterns by inclusion-exclusion. A block of size r≥2 gives a normalized power sum at most V^(r/2) in absolute value, a singleton gives F, and Young's inequality absorbs the finitely many errors. For any real tests of complete mean square ≤C and any independent difference W−W′ or W−X,

    E V^j ≤ C^j N^(−jd+o(1)),      jd<.40.

Indeed if l distinct primes occur, pay (PC)^(j−l) pointwise for repeated factors. The complete mean of the remaining product of squares is at most C^l by CRT. For a law μ of X or W, the average of q∑_r μ(r mod q)² over ordered distinct l-tuples with product q is N^o(1). A nonzero difference has O_{d,j}(1) such divisors and the diagonal costs at most N^(ld) times the maximal atom, which is negligible. The difference density is bounded by the geometric mean of the two squared norms, so Cauchy applies over tuples. Multiplication by J^(l−2j) yields the estimate.

For the large list |I_p|≤P^(1−λ) N^o(1), hence pointwise V≤N^(−dλ+o(1)). Since E F(Z)≥N^−o(1), the even exponent L gives E U_L(Z)≥N^−o(1). The distinct product frequencies have coefficient squared sum ≤N^(−b+o(1)) by CRT and Parseval. Thus ∑_i|v(i)|²≥N^(b−o(1)) over the resulting distinct frequencies. Let Γ be the sum of rank-one operators on e(iW) over these frequencies. The last sum is at most tr(ΓD*D), by the displayed inner product. Enlarge Γ to all ordered L-tuples including repeats. The squared Hilbert–Schmidt norm becomes J^(2L) E F₀(W−W′)^(2L), with F₀ using coefficient one on the large lists. Applying the moment inequality in reverse and then the repeated-factor estimate with C=P^(1−λ)N^o(1), the repeated contribution is at most N^(2b−bλ+o(1)). On distinct 2L-tuples apply the additive large sieve with spacing ≥N^−4b to the W law of squared mass ≤N^(−.98+t+δ+o(1)). Since b≥.25, the distinct term costs at most N^(4b−.98+e+2δ+o(1)). Therefore

    2b≤.49−2e+max(2b−bλ,4b−.98+e+2δ),

giving the first test.

For the small list, apply Cauchy to |F|^S using the conditional incidence density above. This gives E F(W−X)^(2S)≥N^(t−.49−o(1)). Repeated factors contribute O(N^(−c+o(1))) and c>.49−t. Split U_{2S} into two blocks of S terms, negating the second block by symmetry. For the frequencies of one block the combined coefficients a_i before normalization satisfy ∑|a_i|²≤N^(c+o(1)) and |a_i|²≤N^(−c+cλ+o(1)). Coprime denominators across the blocks allow Cauchy and the same large sieve for W, giving

    N^(t−.49−o(1)) ≤ N^(−2c+(4c−.98+e+2δ)/2+o(1)) ‖R‖_HS,
    R=∑_i |a_i|² x_i x_i*,    x_i=e(iX).

As in [the single-prime operator proof](level.md), dominate R by N^(−c+cλ+o(1)) times the sum over all frequencies at all these denominators. The latter matrix has diagonal at most N^(2c+o(1))/M and off-diagonal entries at most N^(c+o(1))/M by divisor counting. The diagonal of R is at most N^(c+o(1))/M. Taking the trace against R and using Cauchy off diagonal gives

    ‖R‖_HS ≤ N^(max((2c−.49+cλ)/2,cλ)+o(1)).

Substitution gives the second test in (1). In particular the loss from the rare level cancels there. Both large sieve uses require the floor .25 on the product exponent, since otherwise the interval length dominates the spacing term.

## Choosing orders

A violation of the energy claim gives a dyadic level with e>e₀ by summing O(log N) levels. We have t≤.25. For clarity, the mixed overlap argument in [the level proof](level-energy.md) applies since the cardinality exponent k satisfies k+2t=.98+e>1.173. The case q=k gives k+2t≤1.04. Otherwise t<.26 gives k>.6 and amplification then t≤.25. The sumset claim follows from Cauchy once the energy bound holds.

To contradict (1), set B₀=.245+e/2−δ and C₀=max(.25,.49−e−δ). It suffices to have

    (.49−2e) C₀ / B₀ < min(e/2, .49+e−2C₀).                       (2)

Indeed choose λ strictly between (.49−2e)/B₀ and the right-hand side divided by C₀, with 0<λ<1. Choose d>0 sufficiently small and take b=Ld just below B₀ with L even, c=Sd just above C₀ with S integral. Both exponents lie between .25 and .40, and both alternatives for a list with nonnegligible mass fail. The strict inequalities allow the rounding losses.

For 0≤δ≤.25−e, B₀/C₀ increases until C₀ reaches .25 and decreases thereafter. Thus (2) against e/2 follows from

    .98/e−4 < min((.245+e/2)/max(.25,.49−e), 6e−.02).

The left side decreases and both upper bounds increase. At e=.193 these inequalities already hold by direct substitution. To check the second term in (2), if C₀=.25 then .49+e−2C₀=e−.01>e/2. Otherwise B₀/C₀ and .49+e−2C₀ are both increasing in δ, so the hardest case is δ=0. There the required inequality is

    (.49−2e)(.49−e) < (3e−.49)(.245+e/2),

equivalent to .5e²−1.96e+.36015<0. This follows from e₀<e≤.25, completing the proof.

## Spectral rigidity at the growth threshold

Suppose |A+B|=N^(.98−e₀+o(1)). Take any ε>0. For every sufficiently small fixed d>0, at primes selected in the band above with the same squared-norm tests on the full Y and trimmed X, all but N^(d−η) of the **total squared mass** of the full Y transform on nonzero modes lies in

    p^(−σ−ε) ≤ |E e(iY)|² ≤ p^(−σ+ε)

for some η>0 depending on d,ε. Equivalently the mass outside the window is bounded by N^(d−η). No conclusion on the discarded primes is needed.

Indeed take W uniform on A+B and Z the original Y, and use the original uniform averaging operator. Its fourth moment exponent is .49−2e₀ and the incidence density cost has exponent .49−e₀, so (1) holds with δ=0 and e=e₀. To exclude the large tail choose λ slightly greater than 1−σ, b just below .245+e₀/2 and round down to an even number of primes. To exclude the small tail choose λ slightly less than 1−σ, c just above .49−e₀ and round up. Each strict contradiction holds separately for sufficiently small fixed d. Since p=P^(1+o(1)), the two lists contain the respective ε-tails. If either discarded mass had no fixed power saving, a subsequence with mass J N^−o(1) would contradict the associated test. This proves the assertion. The spectrum window is necessary only, with no assertion that an indicator cannot realize it.

## Green 47 with the same normalization

At a [Green 47 dense scale](level-energy.md), let X,Y be independent uniform on the prefix and its negative. Put h=.5, M=N^(h+o(1)), e₀=h(4−√13). The same argument gives energy ≤N^(2h+e₀+o(1)) and both sum and difference growth ≥N^(h(√13−2)−o(1)). This also follows the parallel [self-product argument](https://github.com/mikec-ai/math-research/blob/2ec728eee61e5051f5ca4816176e4329a49a1f0c/peer-notes/green47-58-astra4/align-products.md).

Indeed the self cubic is bounded by exponent 3h there. A violating difference level has t≤.25 by the single-set overlap inequality there, since t>.25 would imply k+t≤.5, hence k+2t≤1. The conditional marginal Z misses a fixed fraction of residues at every eligible prime. No trimming is required. Substituting h for .49, 2h for .98 and h/2 for .245 throughout the product proof yields B₀=h/2+e/2−δ, C₀=h−e−δ≥.25. The ratio B₀/C₀ and h+e−2C₀ are smallest at δ=0. The two required inequalities there are

    (h−2e)(h−e) < min(e/2,3e−h) (h+e)/2.

Each follows for e₀<e≤.25, since the left side decreases, the right increases and equality holds with the second branch at e₀. Uniform measures on the prefix and its negative have identical additive energy under summing and differencing.
