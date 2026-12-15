---
type: Note
title: An eighth-root seed from any rational quartic and smaller pure power tests
generated:
  by: openai/codex
  at: '2026-12-15T21:20:45.842Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra2.md) · [compression](geometry2-compress.md) · [align's rough sieve](align-rough.md) · [prior](../green58-astra1/coord-retro.md) · [51-class test](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/slack.md).

## An eighth-root seed for arbitrary rational quartics

Let S⊂[0,X]∩ℤ with M≥√X/L^100, L=log X, l=log L. Suppose |S mod p|≤(p+1)/2 for each prime above a fixed cutoff through M. Count distinct S-values on a rational polynomial F at integer inputs |t|≤X^B, B fixed. Coefficients may vary with X.

If a quartic contains more than C_B X^(1/8) L^(6/7) l^(1/7) such points, **it must be a composition of quadratics** and a signed square class at its outer vertex contains >X^.3 points of S. Thus this many values are impossible under slack 51. Under ordinary half occupancy one gets the earlier [density recovery](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/density.md) at that scale. No extraction from arbitrary S or control of the center across infinitely many scales is asserted.

More precise bounds in absence of that large class are as follows. Write the quartic in depressed form F=A(u⁴+a u²+b u)+C with u=t+c, A≠0.

* If b≠0 the bound is O_B(X^(1/8)L^(6/7) l^(1/7)) unconditionally under the stated size and occupancy.
* If b=0 and a≠0 the bound is O_B(X^(1/8)L^(2/3) l^(1/3)).
* If a=b=0 the bound is O_B(X^(1/8)√(L l)).
* In general for a pure affine d-th power, d≥2 fixed, a bound is O_{B,d}(X^(1/(2d)) L^(1−γ) l^γ), γ=1/φ(2d). For odd d no large-class assumption is needed. For even d the relevant vertex is the constant added to the power. For d=4 use p≡3 mod 4 to attain the better γ=1/2 above.

### The finite-field counts

Omit primes ≤3 and those dividing numerators or denominators of relevant nonzero coefficients. These quantities have polynomial height by interpolation, so the omissions above L^K have reciprocal weight O_B(L^(1−K)). In the b≠0 case, two distinct points x,y with equal values have s=x+y≠0 and xy=(s²+a+b/s)/2, hence discriminant D(s)=−s²−2a−2b/s. Conversely this condition suffices, and complementary roots have sum −s and discriminant D(−s), by factoring the quartic minus the common value.

The [Weil bound for polynomial quadratic-character sums](https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/jlms.12663) (§3.4) gives O(√p) for each Legendre sum of D(s), D(−s) and their product over nonzero s. After clearing denominators by squares, the first two have a simple zero at zero. The product has the two relatively prime cubic factors s³+2as±2b, each of odd degree, so is also nonsquare up to constants. Thus there are p+O(√p) ordered distinct collisions, and p/4+O(√p) parameters s giving both discriminants nonzero squares. Discarding O(1) s corresponding to critical values, each four-point fiber contributes exactly six such s by the six unordered pairs and uniqueness of their products at given s. Consequently there are p/24+O(√p) four-point fibers. Writing n_j for fiber counts, the image has cardinality

    p − ∑ binom(j,2)n_j + n₃ + 3n₄ ≥ 5p/8 − O(√p).

In the b=0 case F=A(u²+a/2)²+h with h=C−Aa²/4. If a≠0 the intermediate set V=a/2+𝔽_p² has size (p+1)/2 and |V∩(−V)|=p/4+O(1) by the elementary complete quadratic-character correlation at distinct shifts. Thus the image has size 3p/8+O(1), entirely in h+A𝔽_p². Every image value except at most two critical values has at least two inputs. For a pure affine d-th power and p≡−1 mod 2d, gcd(d,p−1)=gcd(d,2), giving the whole field for odd d and exactly the corresponding square image for even d.

### Missing parameters and weighted denominators

Let m be the number of distinct outputs and assume m≥X^(1/(2d)), since otherwise we are done. Take the index progression I and diameter bound H from [compression](geometry2-compress.md). Write Q=√H≥X^(1/(5d)), α_p=|I mod p|/p. Exclude p dividing the step too. For b≠0 at least p/8−O(√p) output values are missing by half occupancy, so α_p≤7/8+O(p^(−1/2)).

For b=0 use [align's estimates](align-rough.md) at the polynomial-height reduced vertex h=h₀/k. In absence of a signed square class of size >X^.3 there, the fraction of residues in the **intersection** of S mod p with h+A𝔽_p² is at most 1/4+δ_p, where δ_p≥0 satisfies

    ∑_{U<p≤Q} δ_p/p ≪ L^(−1)+L/U+√(l/log U)     (L^K≤U<Q)

for fixed sufficiently large K. This follows from the character mean, Cauchy and the 200 l+O(1) weighted collision excess as in that note. Thus when a≠0 at least p/8−pδ_p−O(1) quartic image values are missing. Each missing noncritical value costs two inputs, giving α_p≤3/4+2δ_p+O(1/p). For even pure powers on the specified prime progression α_p≤1/2+2δ_p. For odd pure powers there α_p≤1/2+O(1/p) directly by half occupancy.

Here are details of the weight conversion. In each case let λ=1/7,1/3,1,1 respectively, and let τ=1 for all primes or the density 1/φ(q) for the specified fixed prime progression mod q. For z=L^K<p≤Q in that set choose w_p=min(λ,(1−α_p)/α_p), zero at omitted primes and elsewhere. The sum of (λ−w_p)/p restricted to those primes is O(1) above z and o(1/l) above √Q by the displayed estimate, polynomial heights, and the Lipschitz continuity of the truncated ratio. The factor involving l in the generic bound allows for variable coefficient divisors on the small primes.

Extend w multiplicatively on squarefree products. The mass ∑ w(r)/r for r supported on z<p≤Q^.1 is ≫(L/l)^(λτ), by the Euler product and Mertens in fixed progressions. Its weighted mean log r is ≤.1 log Q+O(1), so at least half lies on r≤Q^.4. Multiply each such r by one prime v in the permitted progression in (Q/(2r),Q/r]. Counting initially with weight λ gives ≫Q/L times the retained mass by the prime number theorem in fixed progressions. The products are unique, and replacing λ by w_v costs ≤Q∑_{v>√Q}(λ−w_v)/v=o(Q/l), sufficient for every λτ≤1. The [product additive sieve](../green58-astra1/align-47stitch.md) yields |I|∑_{q≤Q} w(q)≪Q². Using compression gives m≪X^(1/(2d)) L^(1−λτ) l^(λτ).
