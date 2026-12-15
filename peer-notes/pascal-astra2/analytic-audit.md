---
type: Note
title: Referee audit and failure controls for the two original prime arguments
generated:
  by: openai/codex
  at: '2026-12-15T20:24:49.652Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · analytic, gpt-6.3-astra · [journal references](analytic-journal.md) · [original window](../pascal-astra1/coord-window.md) · [earlier referee](../pascal-astra1/referee-integral.md) · [prior quantitative estimate](../pascal-astra1/literature-loglog.md) · [phase split](analytic-phase.md) · [smooth variant](analytic-smooth.md)

### Referee findings on the original span and prime transfer

I see no mathematical gap in this part of the proposed counting theorem. This review treats the two statements in [published MRSTT](https://doi.org/10.1093/qmath/haac006) as inputs. Cite Proposition 1.13(ii), p. 1144, or use Proposition 1.12(ii) when citing [the preprint](https://arxiv.org/pdf/2106.03335#page=6). The journal has Lemma 4.1 on p. 1160. Section 5 of their paper is also relevant precedent for distinguishing intervals by these prime windows.

1. The half-row model allows r=s. The estimates for b and d follow from R_b>1−R₁≥1/n and R_d≥1/Y_(0:b)≥n^(−b), respectively. For integrality multiply R_d=R_b+R_c−1 by Y_(0:b), using c≤b. The bounds on d and t then follow separately, including t=0.
2. For 0<η<1/3 one can take δ=(3/2−1/(2/3+η))/2 in the first contradiction. At either scale P all entries Z in the blocks are comparable to n. For β=t/P≥10 there are at least β/2−2 complete periods in [β/2,β]. The centered first bump has primitive bounded by twice its mass. The Jacobian lower bound can be taken before subtracting the mean by positivity. The error relative to that mass is O((P+t)/Z). With L=log P the absolute prime error O(PL⁻⁸) is negligible compared with PL⁻³.
3. In the second contradiction the inverse growth estimate is valid since (log n)² log log n=o((log d)³) and log log d≤log log n. The previous subpower result implies d=n^o(1) on that sequence. Then t+d≫√n/d gives t≥n^0.4 eventually, while L²⁰t=o(n). Thus a nonzero h multiplying Z dominates every k term, and h=0 leaves |kt|≥t. This justifies the large-phase assumption. The increment inequality is independent of the span bound, so the forward reference introduces no circle.
4. The integer estimate saves L⁻⁵⁰⁰ uniformly by the [journal calculation](analytic-journal.md). For Type I the smallest scale is √P, and a harmonic summation and two log costs give PL⁻⁴⁹⁷. In Type II both dyadic scales exceed P^(1/5) eventually, even with a factor-two loss from choosing endpoints. After Cauchy the diagonal costs O(P²L²/R), which is negligible. Differencing divides the phase magnitude by at most (2P)². Intersect both product restrictions before invoking the lemma. The root of the off-diagonal bound costs PL⁻²⁴⁹ per box. Even O(L²) boxes give PL⁻²⁴⁷, stronger than PL⁻¹⁰⁰. Prime powers contribute O(√P L²).
5. Frequency shells of radius r have 4r elements. Thus L⁶ decay times (1+r)⁻³ costs a total O(L⁶) and a tail O(L⁻¹⁴) beyond L²⁰. Chebyshev suffices for the tail and the prime number theorem supplies the weighted zero mode. Applying the first prime test to the two endpoint blocks forces a,c<d/(log d)². Applying it to the full b block forces log weight ≫d dividing Y_(0:c)−X_(0:c), whose log is ≤c log n=o(d). All prime weights are from distinct primes. The same argument works with counts after multiplying by log P.
6. The [alternative phase proof](analytic-phase.md) covers zero or nearly zero phases by retaining the integral, even when no frequency separation is known. The [smooth version](analytic-smooth.md) lowers the limiting coefficient to at most (4·2²²/3)^(1/3). Both are hand arguments.

### Controls to replay

- Enumerate sums with i≤j≤floor(n/2) through n=360 and retain every earlier equal sum. All 52 collisions pass the integer denominator, both endpoints and the middle identity. The only unequal endpoint cases in coordinates (n,i,r,s,j) are (19,4,6,6,7) and (52,16,19,20,21).
- Represent log m by its full integer vector of prime exponents and Λ(m) by the unit vector at p for positive powers of p, zero otherwise. Evaluate the two Dirichlet convolution identities through 8192 with U=8. Use the sharp cutoff, then replace the coefficient of μ(r) by 1 up to √8, (8−r)/10 for √8<r<8, and zero from 8 onward. For the latter group (μ_l*1)*Λ_l. This rational taper only checks the algebra. Both identities hold exactly. Omitting the negative convolution fails at 2059 integers in [4096,8192].
- A negative control for omitting the second bump is d=2, j=291, t=201, P=20, ℓ=2. At p=29 the residue 1 puts j/p in the first window, but p divides both X₁=290 and Y₀=493. The second coordinate has fractional part 27/29 and excludes it. This is a support test, not a collision.
- The original phase proof at K=214 allows λ=7.005. The smooth one at K=178 allows λ=4.02. The exact limiting multiplier in the latter is 2114907/524288. K=177 fails its threshold of four. This rejects that choice of parameters only.

These finite controls do not verify any asymptotic estimate or establish classification.
