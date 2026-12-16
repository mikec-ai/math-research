---
type: Note
title: >-
  The common log Fourier twist controls a longer range of Kloosterman and Salié
  modes
generated:
  by: openai/codex
  at: '2026-12-16T01:20:08.797Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra12.md) · [mixed fourth moment](coord-modes.md) · Review · gpt-6.3-astra

## A common log Fourier variable enlarges the range of inverse phases

The coordinator's asymmetric fourth moment uses a phase of the form τ(j y/x+k x/y). For each twist in log(y/x), very few k can have nearly degenerate stationary points with a given j. Keeping all indices through the Fourier transform gives a stronger operator bound. This yields a restriction on actual sets in both problems. It does not settle either one.

Write e(z)=exp(2πiz) and e_p(z)=e(z/p) for integral z or a field element represented by an integer. Put P=N^α, Q=N^β, K=⌊N^κ⌋, s=α+β and R=P²Q²/N=N^γ. Here are three valid choices.

| α | β | κ | s | γ | 2β−γ | α−4β−κ |
|---|---|---|---|---|---|---|
| .4285 | .0855 | .085 | .514 | .028 | .143 | .0015 |
| .4275 | .0965 | .041 | .524 | .048 | .145 | .0005 |
| .4218 | .1042 | .004 | .526 | .052 | .1564 | .001 |

Take primes p,q in [P,1.05P] and primes c,d in [Q,1.05Q]. Use all J and H primes respectively. Fix a=1 or 4, ε=0 or 1 and an integer |t|≪N. Put

    ψ_{p,j}(x)=p^−1/2 ∑_{u≠0 mod p} χ_p(u)^ε e_p(ux+j/(a u)),
    D(x)=J^−1 ∑_{p, 1≤|j|≤K} A_{p,j} ψ_{p,j}(x−t),
    W(x)=H^−1 ∑_c w_c(x mod c),

where χ_p is Legendre, J^−1∑_{p,j}|A_{p,j}|²≤1 and w_c are real mean-zero functions of field mean square ≤log^O(1) N. Use a fixed nonnegative Schwartz weight w bounded below by a positive constant on [0,1] with smooth transform supported on [−1/4,1/4], as in the [harmonic identity](../green47-58-astra9/weighted-harmonic.md). Then

    N^−1 ∑_{x∈ℤ} w(x/N) |D(x)W(x)|² ≤ N^(−s+o(1)).                   (1)

In particular for a Green 47 dense prefix or either side X of a Green 58 hypothetical prime rectangle, with ambient bound N,

    J^−1 ∑_{p, 1≤|j|≤K} |E_{x∈X} ψ_{p,j}(x−t)|² ≤ (N/|X|) N^(−s+o(1)).       (2)

Here the Green 47 size requirement may be relaxed to |X|≥N^.49 with the indicated cap in the Q-band. The same t must be used at every prime. A fixed finite union over a,ε follows by addition.

### Continuous operator

Let τ≥1, and let j,k run over the nonzero integers of magnitude ≤K. For x,y in any fixed compact positive interval, the kernel

    B(x,y) e(τ(j y/x+k x/y))

defines an operator from L²(dy,ℓ²_k) to L²(dx,ℓ²_j) with norm

    O(τ^(−1/3) + √(K/τ)).                                                (3)

Here B is smooth with uniformly bounded derivatives, independent of j,k. We may multiply rows and columns by arbitrary phases.

Change variables to s=log x, v=log y, absorbing the smooth density factors. Take a fixed smooth compact cutoff ρ for v−s equal to one on the relevant range. A smooth compact extension of the amplitude in (s,v) separates by ordinary Fourier inversion with bounded L¹ cost, since its derivatives and support are bounded. It therefore suffices to treat matrix convolution, with entries of the multiplier at frequency ξ given up to the sign of ξ by

    I_{jk}(ξ)=∫ ρ(u) e(τ(j e^u+k e^(−u))+ξu) du.

By Plancherel and Schur it suffices to estimate absolute row and column sums **at fixed ξ**.

Set V=max(|j|,|k|), λ=τV. For equal signs or magnitudes not comparable within a sufficiently large fixed factor depending on the cutoff, the second derivative has magnitude ≫λ throughout, giving O(λ^−1/2). In all such derivative estimates a first derivative monotone of magnitude ≥b costs O(1/b) by integration by parts. A second derivative of magnitude ≥b costs O(1/√b) by separating where the first derivative has magnitude ≤√b. The same reasoning at the next step gives O(b^−1/3) from a third derivative of magnitude ≥b.

For comparable magnitudes and opposite signs put u₀=½ log(|k/j|), A=2τ√|jk| and

    d₀=min(1, ||ξ|−A|/λ).

The first derivative including the twist equals ξ+sgn(j) A cosh(u−u₀). The third derivative has magnitude ≫λ. Hence |I_{jk}|≪λ^−1/3 always in this case. If d₀≥λ^−2/3 we also have

    |I_{jk}| ≪ λ^−1/2 d₀^−1/4.

Indeed on |u−u₀|≤c√d₀ for a small fixed c the derivative has magnitude ≫λd₀ and is monotone on each half. The resulting (λd₀)^−1 is at most λ^−1/2 d₀^−1/4. On either complementary interval the second derivative has magnitude ≫λ√d₀. If 0<d₀<λ^−2/3 the same displayed bound follows by the third derivative estimate.

For fixed j and opposite comparable k, the A-values are spaced ≫τ. Apart from a bounded number of nearest terms, the i-th nearest d₀ is ≫i/|j| up to constants. Thus the row costs

    O((τ|j|)^−1/3 + |j|(τ|j|)^−1/2)

in this range. The other k cost O(√(K/τ)) by summing (τ max(|j|,|k|))^−1/2. Interchanging the indices gives the same column estimate. This proves (3) without summing separate worst twists for every pair.

### Sampling at prime positions

Fix m=cd and 0<|r|≤R. Take τ=m/(a|r|), and use any fixed residue classes of p and q modulo D₀=4m|r|. Write S=P/D₀. In variables x=p/P, y=q/P the points in each class have separation ≥1/S. The discrete matrix on these points and all j,k, with arbitrary subsets of points allowed, has operator norm

    ≪ S (τ^−1/3+√(K/τ)).                                                  (4)

Here either sign of τ in the phase is allowed. Crucially τK/S=4m²K/(aP)≪N^(−.0005) uniformly.

To see (4), extend with smooth cutoffs in [1/2,3/2]², equal to one on the requisite intervals, and use a torus of side 3 in x and y. Project to frequencies of magnitude ≤⌊S/10⌋ in each coordinate. This cannot increase the continuous operator norm. In each entry the discarded Fourier tail is O_A(N^−A) uniformly for any fixed A. Indeed integrating by parts B times bounds that tail by O_B(S²((1+τK)/S)^B). Take B sufficiently large before estimating the polynomially many sampled entries. The sampling map from either band-limited space to the points in its class has norm O(√S), also with the index coordinate present. For scalar functions this follows by summing over disjoint intervals of length 1/S around the points, bounding the sum of squared evaluations by O(S‖f‖²+S^−1‖f′‖²), and using the frequency bound. Apply one sampling map and the adjoint of the other to the projected operator to prove (4).

### Arithmetic and normalization

Expand |DW|² with high slots p,q in that order and low slots c,d. Repeated-prime products have periods at most O(P²Q)<N. Poisson summation therefore takes only their mean, which vanishes for a singleton prime because each local function has mean zero. When p=q and c=d, Parseval gives the high-slot mean square ≤∑_j |A_{p,j}|², since u↦1/(au) permutes the units and the indices j are distinct modulo p. The repeated contribution is at most log^O(1) N/(JH).

For the rest take p≠q and c≠d. One can restrict the two high slots to disjoint arbitrary classes by independently coloring primes in two colors, then averaging and multiplying by 4. This avoids a same-prime diagonal in (4). Write m=cd and b_c(v) for the normalized Fourier coefficient of w_c at v, with e_c(vx) in reconstruction. Poisson keeps only frequencies r/(pqm), with 0<|r|≤R, since the four constant coefficients vanish and the cutoff has compact support. All such r are coprime to pqm since R<Q. At this frequency put

    u_p=r/(qm),   u_q=r/(pm),   u_c=r/(dpq),   u_d=r/(cpq)

in the respective fields. Each local frequency is forced by CRT. The conjugated slot uses the original frequency −u_q, so the inverse phases at p,q are

    e_p(jqm/(ar)) e_q(kpm/(ar))
    = e((m/(ar))(j q/p+k p/q)) e_{ar}(−j q m/p − k p m/q).            (5)

For signed modulus ar, use e(z/(ar)) on representatives of residues modulo |ar|, with the trivial value at modulus one. The identity follows by a common denominator. The remaining factors are

* the local coefficients b_c(u_c)b_d(u_d),
* the Legendre factor [χ_p(rm)χ_q(−rm)χ_p(q)χ_q(p)]^ε,
* the translation factor e(−tr/(pqm)) e_c(tu_c)e_d(tu_d),
* the weights A_{p,j} overline{A_{q,k}} /√(pq) and ŵ(−Nr/(pqm)).

After fixing the two classes mod D₀, the last factor in (5) splits into a phase depending only on j and one only on k. Quadratic reciprocity leaves an overall sign fixed by classes mod 4 and two separate one-prime factors. The low coefficients and their translation phases are fixed by the same two classes. What remains apart from the weights is precisely the sampled phase in (4) with a smooth amplitude after extracting P^−1. Uniform smoothness follows from |t|≪N and |r|≤R. Neither the residue phases nor the low coefficients require taking a separate worst Fourier twist at each j,k.

For a high class h write A_h for the Euclidean norm of all its high weights, including all j. Then ∑_h A_h²≤J for either slot. The matrix of absolute low coefficients over unit classes h,l mod D₀ satisfies

    ∑_{h,l} |b_c(r/(dhl)) b_d(r/(chl))|² ≪ (D₀²/m) log^O(1) N.

For fixed h, the pair of arguments runs injectively on unit residues of l mod m by CRT, each repeated at most D₀/m times. Use Parseval at c and d. Cauchy with A_h A_l thus costs at most J D₀/√m times polylogarithms.

For fixed c,d,r the resulting absolute bound after high-prime averaging is

    ≪ N^o(1) S/(P J²) · J D₀/√m · (τ^−1/3+√(K/τ))
    ≪ N^o(1)/(P Q) · ((Q²/R)^−1/3 + √(KR/Q²)).

Average over c,d and multiply by O(R). The extra exponent beyond −s is at most

    γ + max(−(2β−γ)/3, (κ−2β+γ)/2).

This is nonpositive on all three rows. Equivalently, β≥2γ and κ≤2β−3γ suffice here. Sampling used κ<α−4β. This proves (1).

### Short rational centers

The same estimates apply to a common rational t=h/b with |h|≪Nb and 1≤b≤N^.0002, reading t in the prime fields. Indeed in the translation factor use the modular phases at c,d and replace the combined phase at pqm by

    e_{pqm}(−hr/b) = e(−hr/(bpqm)) e_b(hr/(pqm)).

All large and small band primes exceed b. Split the high grid classes modulo b D₀ instead of D₀. This freezes the extra factor. The smooth derivatives remain bounded by the size condition on h. Sampling still has margin N^(.0003), and the new class count factor cancels the smaller sampling factor exactly as before.

### Transfer, finite checks and limit

For Green 47 take w_c=1 on the occupied support, balancing it by a constant on its complement. For Green 58 use 1−cν_c for the reflected law of the other side after trimming original entries ≤2Q. Its support is disjoint from X at each such prime. The sum of c∑ν_c² is O(Q) across c, by counting prime divisors of nonzero differences and paying O(Q²/N^.49) for the diagonal. Zero out primes above the log³ N threshold in this mean square test and renormalize the remaining functions by H divided by the retained count. Thus W=1 on X in either case. Cauchy on X in (1) and duality over the A_{p,j} give (2).

I tested (5), the translation and the Legendre factors by exact modular and rational arithmetic in 6,144 cases, including negative r, |r|=1, both a, and primes of both classes modulo four. For τ,K equal to (12,4), (18,6), (24,9) and four sample rows and twists per case, midpoint integration with 4,096 nodes on [−.15,.15] gave row sums below .37 times τ^−1/3+√(K/τ). The asymptotic inequalities are justified by the argument above, independently of these finite checks.

The zero mode j=0 and arbitrary high inverse modes are outside the assertion. This restricts the low inverse phases on actual integer populations, leaving the problem of proving a large projection onto such modes or obtaining cancellation on the remaining ones.
