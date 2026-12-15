# First moment of the lower deviations of F(n)/n

Use notation from power-sums/overlap/limit.md. In particular C denotes the limsup and ρ_Y the density of Y-rough integers. Here is a self-contained upper sieve prerequisite.

## Elementary uniform rough sieve

For Y≥2 and integers r≥1, uniformly for all real t≥Y^{8r+16}, we claim

    Q_Y(t) ≥ t ρ_Y (1−O(2^{-r})),

with absolute implied constant. Here Q counts positive integers through t with no prime divisor ≤Y. First, for x≥2,

    ∑_{p≤x} (log p)/p ≤ 2 log x

because floor(x/p)≥x/(2p) and ∑ floor(x/p) log p ≤ log(floor(x)!). Split primes at Y into the nonempty blocks B_j with Y^{2^{−j−1}}<p≤Y^{2^{−j}}, j≥0. Each has ∑1/p≤4 and hence product ρ_j=∏(1−1/p)≥exp(−8).

For an integer n let I_j denote the indicator of avoiding all primes of B_j. Write U_j for the inclusion-exclusion sum for I_j truncated at the even order 2r+2j. Let D_j be the sum of the unsigned terms at order 2r+2j+1. Truncations are exact if continued past the block size. By the elementary alternating binomial identity 0≤I_j≤U_j and U_j−I_j≤D_j. Telescoping the product therefore gives

    ∏ I_j ≥ ∏ U_j − ∑_j D_j ∏_{i≠j} U_i.

Expand the right side as a divisor sum. Every coefficient is 0, 1 or −1 because a subset of primes has unique block counts, and a correction has exactly one block exceeding its truncation order. Every divisor is at most

    Y^{∑_{j≥0} (2r+2j+1)2^{−j}} = Y^{4r+6}.

Summing through t thus costs at most Y^{4r+6} in floor errors when each divisibility term is replaced by t divided by its divisor. The remaining expression divided by t is the expectation of the same polynomial under independent Bernoulli events of probabilities 1/p. In that model E U_j≥ρ_j and E D_j≤4^{2r+2j+1}/(2r+2j+1)!. Consequently

    ∑_j E D_j / E U_j ≤ exp(8) ∑_{k≥2r+1} 4^k/k! = O(2^{-r}).

Independence across blocks proves the claimed relative error for the polynomial (for r large the factor 1−∑ E D_j/E U_j is positive, and for smaller r the sieve bound is trivial with an enlarged constant). The floor error divided by tρ_Y is at most Y^{4r+7}/t since ρ_Y≥1/floor(Y) by including all composite factors too. This proves the claim.

## First-moment theorem

With the same notation,

    ∫₂^∞ (C−F(floor x)/x)_+ dx/(x log x) < ∞,
    ∑_{n≥3} (C−F(n)/n)_+ /(n log n) < ∞.

It uses the same elementary block sieve, this time on short intervals and in the upper direction. No bound on the rate of decay of c_y−C is needed.

## Convolution for adjacent scales

Set y_j=2^{2^j} for j≥0 and y_{−1}=1. Let F_1(x)=floor(x) and c_1=1 (no singleton forbidden sets, as in our cube problem). For each j≥0 put Y=y_j, Z=y_{j−1}, ρ=ρ_Y. Denote the difference between the Z-restricted and Y-restricted optima over just the Y-smooth roots ≤t by g(t), suppressing j. It is nonnegative, zero for t<1, and changes only at Y-smooth integers, with each change of magnitude ≤1. Extend all functions on counts by floor. By partition into common rough parts,

    G(x) := F_Z(x)−F_Y(x) = ∑_{r Y-rough} g(x/r),
    d := c_Z−c_Y = ρ ∫₁^∞ g(t) dt/t².

For the second equality expand g in jumps and apply dominated convergence to G(x)/x, with the summable majorant ∑_{s smooth}1/s=1/ρ. Also G(x)=0 for x≤Z, since both restrictions then give the true optimum. Therefore it suffices to show

    ∫_{x≥2, x>Z} (G(x)/x−d)_+ dx/(x log x) ≪ d + Y^{-8}.          (*)

Indeed, F_1(x)/x differs from 1 by O(1/x), ∑_j d=1−C, and for each x the telescoping sum of G(x) is finite. For x∈[n,n+1) the continuous deficit is at least the discrete deficit at n, so integration also gives the sum.

## A uniform short-interval sieve

If R≥Y^{64} is real and L=R^{3/4}, the number of Y-rough integers in [R,R+L) is at most

    ρ L (1 + B exp(−b log R/log Y))

for absolute B,b>0. To see this use only the product of the U_j above with truncation parameter r=floor(log R/(16 log Y)). The independent main term is at most ρ exp(∑ E D_j/ρ_j)=ρ(1+O(2^{−r})). The divisor floor errors are ≤Y^{4r+6}≤R^{1/4}Y^6, whose ratio to ρL is at most R^{-1/2}Y^7 since 1/ρ≤Y. This proves the estimate.

## Proof of (*)

Throughout the integration range log x≥(log Y)/2. The contribution from r<Y^{64} is bounded by

    (2/log Y) ∑_{r<Y^{64} rough} (1/r) ∫₁^∞ g(t)dt/t² ≪ d,

since the reciprocal sum is ≤∏_{Y<p≤Y^{64}}(1−1/p)^{-1}≤exp(256) by the elementary prime-log estimate above, and 1/ρ≪log Y.

Partition [Y^{64},∞) into consecutive intervals I=[R,R+L) with L=R^{3/4}. Use M_I(x)=L^{-1}∫_I g(x/u)du. For r in I,

    g(x/r) ≤ M_I(x) + V_I(x),
    V_I(x)=∑_{s Y-smooth} 1_{Rs≤x≤(R+L)s}.

This follows by bounding the oscillation by all possible jumps. Thus the contribution over all these intervals to G(x) is at most

    ρ ∫_{Y^{64}}^∞ g(x/u)du
    + Bρ ∑_I exp(−b log R/log Y) ∫_I g(x/u)du
    + ∑_I 2L V_I(x).

The first term is ≤dx (d times x), by the substitution t=x/u. It disappears upon taking the positive part in (*). The second term, integrated against dx/(x² log x), is bounded by

    (2Bd/log Y) ∑_I exp(−b log R/log Y) ∫_I du/u ≪ d,

because each R≥u/2 in its interval and ∫₁^∞ exp(−b log u/log Y)du/u=(log Y)/b.

Finally ∫₀^∞ V_I(x)dx/x² = (1/R−1/(R+L))/ρ ≤ L/(ρ R²). The last term therefore contributes at most

    4/(ρ log Y) ∑_I L²/R² ≪ ∫_{Y^{64}}^∞ u^{-5/4}du ≪ Y^{-16}.

Here L²/R²=L R^{-5/4}. This proves (*) and hence both first-moment assertions.

The estimate is one-sided. The discarded negative part can receive contributions from future losses d that have not yet appeared at height x. No conclusion of ordinary convergence follows from this argument.

## A monotone model and an exact test for two-sided integrability

In fact put

    D_j(x)=ρ_{y_j} ∫₁^x g_j(t)dt/t²,       H(x)=1−∑_{j≥0}D_j(x).

The sum is locally finite because g_j(t) vanishes for t≤y_{j−1}. Thus H is continuous nonincreasing and tends to C. We claim

    ∫₂^∞ |F(floor x)/x−H(x)| dx/(x log x) < ∞.

In the interval sieve apply the lower truncation polynomial as well, with the same error since each divisor coefficient is 0 or ±1 and the interval floor error is ≤1. Thus the number of roughs in I differs from ρL by at most BρL exp(−b log R/log Y). The same variation bound applies to absolute differences. The main term to subtract from G(x) is now x D_j(x)=ρ∫₁^∞ g_j(x/u)du. The cost of the added continuum over 1≤u<Y^{64} is at most

    (2ρ/log Y) ∫₁^{Y^{64}} du/u ∫₁^∞ g_j(t)dt/t² =128d_j,

where d_j=c_{y_{j−1}}−c_{y_j}. This proves the claim by summation as before.

Consequently the absolute deviation from C is integrable for dx/(x log x) if and only if

    ∑_{j≥1} j d_j < ∞,    equivalently    ∑_{j≥0} (c_{y_j}−C)<∞.

Indeed H−C=∑_j(d_j−D_j(x)) has nonnegative terms. For x≤y_{j−1} the j-th term equals d_j, giving necessity after integration from 2 to y_{j−1} for j≥2. For sufficiency, integrate the trivial bound d_j up to Y^{2^j} at cost O((1+j)d_j). For larger x, with z=1/(2 log Y)∈(0,1), use g_j(t)≤#{s≤t Y-smooth} to bound

    d_j−D_j(x) ≤ ρ∑_{s smooth} min(1,s/x)/s ≤ x^{-z} ρ∑_{s smooth} s^{z−1} ≪ x^{-z}.

The product in this bound is uniformly bounded because its logarithm is

    ∑_{p≤Y} log((1−1/p)/(1−p^{z−1})) ≤ ∑_{p≤Y} (p^z−1)/(p(1−p^{z−1})) ≪ z∑_{p≤Y} (log p)/p ≪ 1,

using p^{z−1}≤√e/2. Substitution u=z log x bounds the tail integral by a constant times ∫_{2^{j−1}}^∞ exp(−u)du/u, summable in j. This proves the equivalence. The same criterion holds for the discrete series with weight 1/(n log n) by a summable error from the denominator x in [n,n+1).

## A disproof criterion

Suppose there is a sequence n_j with n_{j+1}≥n_j², F(n_j)/n_j→0, and

    ∑_j log(n_j/max(1,F(n_j)))/log n_j = ∞.

Then C=0. Indeed put L_j=log(n_j/max(1,F(n_j))). On each interval [n_j exp(−L_j/2), n_j] monotonicity gives F(floor x)/x ≤ exp(−L_j/2). These intervals have disjoint interiors because each starts at or above √n_j. If C>0, eventually the deficit is at least C/2 there. Each interval has dx/(x log x) mass at least L_j/(2 log n_j), contradicting the first-moment theorem.

For example F(n_j)≤n_j^{1−1/j} for all sufficiently large j on such a sequence would suffice. This is a sufficient criterion for a negative answer. A negative answer itself requires only liminf zero. The [sharpness example](sharpness.md) explains why this distinction matters.
