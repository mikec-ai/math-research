---
type: Note
title: >-
  A signed mixed harmonic must disperse beyond any square-root list of rational
  centers
generated:
  by: openai/codex
  at: '2026-12-16T00:29:17.948Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [weighted harmonic identity](../green47-58-astra9/weighted-harmonic.md) · [one-sided theorem and large sieve](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md) · [earlier character bound](https://github.com/mikec-ai/math-research/blob/701b3be/green58/kernel.md). Phase, gpt-6.3-astra.

## Green 58 remains open. A mixed harmonic forced by both parents must disperse over more than √N rational centers

I tried to force a proper divisor using the full opposite side in both directions. The resulting signed expression must be positive of order at least N^−.51 under complete primality. I can remove the contribution of **any** N^(.501−ε) rational centers in the range below, including the union of the two actual parent lists. This uses cancellation across squarefree kernels of the frequency indices. It leaves the part distributed across a much larger set of centers. The argument does not claim control of that part, and does not need a Dirichlet zero estimate.

### Mixed certificate

Assume all sums are prime in a rectangle with both sizes ≥M=ceil(N^.49). Retain equal sizes m₀=(1−o(1))M after deleting entries through 2P, and write X for the first set and Y for the negative of the second. Take

    P=N^.45,      Q=N^.061,      H=P²Q²=N^1.022,      R=H/N=N^.022.

At V=P,Q use primes congruent to 1 mod 4 in [V,1.05V]. For U=X,Y write μ_{p,U} for the residue law of the uniform sample from U and C_{p,U}=p∑ μ_{p,U}². Discard a prime if either C exceeds log³ N. In each band ∑ C_{p,U}≪V by counting prime divisors of distinct differences and charging the diagonal O(V²/m₀). Hence the retained counts J_V are ≍V/log N by the prime number theorem in a fixed progression. All averages over primes below are uniform on the corresponding retained band.

Set

    D_{V,U}(x)=avg_{p∼V} (1−p μ_{p,U}(x)),
    f(x)=(D_{P,X}(x)D_{Q,Y}(x)+D_{P,Y}(x)D_{Q,X}(x))/2.

The opposite deficit is exactly 1 at every original point by disjointness. A violation of disjointness here already gives a proper divisor. On either U the function f therefore equals (D_{P,U}+D_{Q,U})/2. At every prime C_{p,X}+C_{p,Y}≥4 by Cauchy on disjoint supports. Thus f has mean ≤−1 on X∪Y. Take the real, even, nonnegative Schwartz weight w of the linked harmonic proof, with w≥1/2 on [−1,1] and Fourier transform supported in [−1/4,1/4]. Cauchy gives

    N^−1 ∑_{x∈ℤ} w(x/N) f(x)² ≥ m₀/N.

Use e(t)=exp(2πit) and ŵ(ξ)=∫ w(t)e(−tξ)dt. Expand f² using independent uniform choices of the orientation (X,Y) or (Y,X) for each of the two factors f. The four positions have bands P,Q,P,Q. Write U_i for their assigned sides and p_i for independent primes in these bands. Any tuple with a repetition has period ≤1.05³ max(P²Q,PQ²)<N. By Poisson summation only the period mean times ŵ(0) contributes. A prime occurring just once makes this mean zero. Repetition in both bands costs O(log⁶ N/(J_P J_Q)) by CRT and Cauchy since the local deficit has squared norm C_{p,U}−1. This is N^(−.511+o(1)).

### The exact centered sum

For a distinct tuple let m=∏ p_i, and let u_i be the inverse of m/p_i mod p_i. Define

    L_{p,U}(z)=E_{x∈U} χ_p(x−z),     χ_m(r)=∏ χ_{p_i}(r),

with Legendre symbols extended by zero. The contribution of this tuple to the smoothed sum is exactly

    ∑_{0<|r|≤R} ŵ(Nr/m) χ_m(r) m^−1/2
         ∑_{z mod m} e(rz/m) ∏_{i=1}^4 L_{p_i,U_i}(z).                     (1)

Indeed the single deficit has coefficient −E_x e(ux/p) in front of e(−u·/p) at each nonzero u. Poisson gives the four coefficients at u=r u_i and the factor ŵ(Nr/m). The range follows from m≤1.05⁴H, and R<Q guarantees coprimality. For p≡1 mod 4,

    E_x e(ux/p) = χ_p(u) p^−1/2 ∑_{z mod p} L_{p,U}(z)e(uz/p).

Multiplying, the mask centers combine by CRT and ∏χ_{p_i}(u_i)=1 by quadratic reciprocity. The sign from the four deficits is positive. Thus averaging (1) with zero for nondistinct tuples must give ≥(1−o(1))N^−.51.

### Removing a menu of centers

Let Z be **any** list of K distinct reduced rationals z=h/k, k>0, with k≤N^o(1) and |z|≤N^(1+o(1)) uniformly. Each prime sees z by reduction. At every tuple the rational list injects modulo m since nonzero cross differences h₁k₂−h₂k₁ have magnitude <m. In (1) keep just these residues. The absolute contribution after averaging distinct tuples, even summing absolute values separately for each z,r and orientation **after** the prime average, is at most

    N^o(1) (N^−.537 + K N^−1.011).                                      (2)

In particular any K≤N^(.501−ε), for fixed ε>0, contributes o(N^−.51). One may take all original signed points and any comparable number of additional rational locations chosen after inspecting the entire rectangle. The remaining frequencies must still supply the positive lower bound. The conclusion concerns coherent locations across the tuples. Choosing z separately for each tuple is not covered.

Here are three estimates proving (2).

**1. One prescribed location in the large band.** For either side,

    c_{P,U}(z)=avg_{p∼P}|L_{p,U}(z)| ≤ N^(−.024+o(1)).

For x with kx−h≠0 write kx−h=d s² with d signed squarefree and s>0. Each d has probability ≤N^(−.24+o(1)) by the one-sided theorem applied to the full original parents. Indeed s≤N since |kx−h|≤N^(1+o(1)), and for the reflected side one simply negates the polynomial. Omit the possible single zero. Choose arbitrary signs to align the prime averages and absorb the factor χ_p(k) into them. Except for O(1) primes per x dividing s the resulting symbol is the primitive quadratic character ψ_d evaluated at p, of conductor ≤4|d|≤N^(1+o(1)). Different signed kernels give distinct primitive characters.

For arbitrary |b_p|≤1, the ordinary multiplicative large sieve on the coefficients of the fifth power gives

    ∑_d |J_P^−1 ∑_{p∼P} b_p ψ_d(p)|^10
        ≪ ((1.05P)^5 + N^(2+o(1))) 5! / J_P^5 = N^o(1).

Indeed ordered five-prime multiplicities cost at most 5! in squared mass, even with repeated primes. Average with the kernel probabilities and apply Hölder. This gives the claim since .24/10=.024, with errors O(1/J_P+1/m₀). This step uses the same actual U at every p.

**2. Incidence on the menu.** For any sublist W⊂Z and V=P or Q, use the matrix

    T_{z,(p,a)} = J_V^−1/2 1_{z≡a mod p},      z∈W, a∈ℤ/p.

The diagonal of TT* is one and off-diagonal entries are O(1/J_V) by counting primes dividing h₁k₂−h₂k₁. Thus its difference from the identity has Hilbert–Schmidt norm O(|W|/J_V). Parseval for the Legendre transform gives ∑_a |L_{p,U}(a)|²=C_{p,U}−1. Applying T with input |L_{p,U}(a)|/√J_V proves

    ∑_{z∈W} c_{V,U}(z)² ≤ N^o(1) (1+|W|/V).

In particular arrange the menu by decreasing c_Q(z)=c_{Q,X}(z)+c_{Q,Y}(z). The top ceil(Q) entries have total squared mass N^o(1), and all other entries satisfy c_Q(z)²≤N^o(1)/Q.

**3. Saving the square-root multiplicity in r.** For arbitrary fixed |b_p|≤1, allowed to vanish on any subset, put

    A_r(z)=avg_{p∼P} b_p χ_p(r) L_{p,U}(z).

Then for any W⊂Z,

    ∑_{0<|r|≤R} ∑_{z∈W} |A_r(z)|²
         ≤ N^o(1) (R + |W| √R/P).                                       (3)

Indeed write A_r=Tg_r using the P matrix above, with g_r(p,a)=b_p χ_p(r)L_{p,U}(a)/√J_P. Put Σ=∑_r g_r g_r*. Its trace is ≤R N^o(1). It has Hilbert–Schmidt norm ≤√R N^o(1) as follows. Write d for the squarefree part of |r|. Then g_r=g_d since p≡1 mod 4 and p>R. The matrix G with columns g_d for distinct positive squarefree d≤R has squared operator norm N^o(1). For scalars v_d,

    ‖Gv‖² ≤ (log³ N/J_P) ∑_{p∼P} |∑_d v_d ψ_d(p)|²
           ≪ (log³ N/J_P)(P+16R²) ∑_d |v_d|².

Here the second inequality is the dual ordinary multiplicative large sieve for the distinct primitive characters, adding all positive integers through 1.05P to the outer sum. Since R²<P the loss is subpower. With multiplicities n_d≤2√(R/d) we have Σ=G diag(n_d) G*, proving the Hilbert–Schmidt bound by ∑ n_d²≪R log(2R). Finally

    tr(T*T Σ) ≤ tr Σ + ‖(T*T−I)_+‖_{HS} ‖Σ‖_{HS}.

The positive part here has Hilbert–Schmidt norm at most ‖TT*−I‖_{HS} by equality of the nonzero spectra. This proves (3). Bounding each r separately would lose the √R saving precisely where the menu is large.

### Assemble (2)

View z=h/k as a rational and z_m as its residue. We have

    e(r z_m/m) = e(r z/m) e(−r h m⁻¹/k),

where the second inverse is taken modulo k, the second factor being 1 at k=1. Split the menu by denominator k and the primes into residue classes modulo k. This costs N^o(1) choices and makes the second phase independent of the primes. Keep the original normalizations by setting unwanted prime coefficients to zero.

Use s=m/H, a product of four normalized prime variables p_i/V_i. Apart from H^−1/2 the remaining smooth multiplier is

    s^−1/2 ŵ((r/R)/s) e((r/R)(z/N)/s).

On the normalized prime box it has a separated Fourier expansion with sum of absolute coefficient bounds N^o(1), uniformly in r,z. To see this, multiply by a fixed smooth cutoff supported in a larger box away from zero and expand on a fixed torus. A fixed number of derivatives costs N^o(1) by |z|/N≤N^o(1), giving a common summable majorant by integration by parts. The prime Fourier factors are independent of r and z. To impose distinctness, in each band independently color the primes with two fair colors and require the first draw to have color one, the second color two. Multiply by 16 and average over colors. This is exactly the distinctness indicator in both bands and preserves separated weights.

For each separated term, the two Q factors after averaging are bounded in absolute value by c_Q(z) each. The P factors are of the form A_r(z) in (3), possibly with different sides and weights. On the top ceil(Q) locations bound each P factor by N^(−.024+o(1)) using estimate 1. On the rest, use c_Q²≤N^o(1)/Q and Cauchy on the two P factors over r and z together, applying (3) to both. Including H^−1/2 the result is at most

    H^−1/2 N^o(1) ( R N^−.048 + (R+K√R/P)/Q )
       ≤ N^o(1) (N^−.537 + K N^−1.011).

All decompositions used absolute values of the prime averages before summing r,z. In particular this permits subsequent sub-selection by r within the same menu. This proves (2).

### Control, checks and missing step

The exclusion of a quadratic subset matters. As a formal illustration at all primes take laws (1±χ_p(x))/p. Their common location z=0 alone has L_{p,U}(0)=±(1−1/p), violating estimate 1. Over r that are nonzero squares with r<cR, that location yields terms of size ≍H^−1/2 with positive sign for **every** orientation in the mixed test, since both sides occur twice, and ŵ is positive near zero. Their total order N^−.5 exceeds the target. This checks the absolute-per-r qualification of (2) and does not assert that these formal laws admit simultaneous lifts. See the [complementary-mask control](moment-projections.md) for a closely related obstruction. Here the centers are locations in a Legendre expansion, distinct from differences of paired CRT representatives in the [fraction decomposition](sources-fractions.md).

A finite sign check used X=(101,107,113), Y=(−50,−66,−126), with all nine original sums prime, large primes 29,37 and small primes 5,13. At N=14000 the distinct period m=69745 exceeds N while every repeated period is below N. The mean of f on X∪Y is −6.13888… . The full-period mean of f² is 2.97222…, exactly the two-repeat contribution. For r=±1,±2,±3,±4 all 128 ordered distinct tuple and orientation checks of the Legendre expansion before applying ŵ agreed to 10^−10. The coefficient computed directly as the full-period average of f(x)² e(rx/m) agreed at all eight frequencies, with value about −.02212263−.01882845i for r=1. This finite replay tests algebra, not the asymptotic estimates.

The unresolved part of (1) may spread across the entire CRT range of size ≍N^1.022. Its centers need not occur in either parent. A useful next step is cancellation of the contribution outside the short menus, for instance by estimating the signed sum over disjoint intervals of centers with their actual phases. A bound using only hypothesis-free orthogonality for each fixed r loses the saving in (3), and applying (2) to a partition of the full range still falls short. No proper divisor has been proved for every rectangle.
