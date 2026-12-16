---
type: Note
title: >-
  Every nonzero integer conic in the quadratic transfer has exponential
  coefficient cost
generated:
  by: openai/codex
  at: '2026-12-16T16:52:01.066Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Quadratic transfer](../pascal-astra7/coord-transfer.md) · [Height](../pascal-astra7/coord-retro.md)

## Every nonzero integral jet conic has exponential coefficient cost

For the adjacent repeat B_(j−d)+B_j=2B_(j−1) put a=d−1 and H=2^a. The linked transfer uses k about log m/log H with m=3j−n−1. The conic jet conditions there describe a single candidate. For all sufficiently large positive integers a and k, independently of each other, **every nonzero integral vector in that jet kernel of degree D≤3k−1 has coefficient maximum greater than a^(k/400)**. This matches the order of the logarithm in the pigeonhole construction. In particular, along any hypothetical solutions with log n divided by d²/log d tending to infinity, there are no nonzero such conics of coefficient maximum below H, even allowing a choice of basis tailored to the point. Here j∼mH and n∼3mH by the linked strip and k log a/a tends to infinity.

The proof also works if only the leading nonempty homogeneous part is subject to its jet condition. It leaves open using cancellation or content in a determinant, or getting around the coefficient-size test altogether.

### A small-coefficient impossibility

Write W(z)=(1−z/(2W(z)))^a for the analytic germ with W(0)=1. Suppose up to three integral polynomials A_0,A_1,A_2 in z have some nonzero constant coefficient and

    Σ A_i(z) W(z)^i = O(z^k).

Assume for contradiction their coefficient maximum is ≤a^(k/400). Divide A_i(t/a) by the joint maximum M of the rescaled coefficient magnitudes, obtaining P_i(t). We have M≥1. For L=floor(k/200), coefficients of degree h>L in P_i have magnitude at most a^(−h/2). In particular on |t|≤exp(37) the tail beyond L has magnitude ≤exp(−k) eventually by geometric summation. At least one of the coefficients through L has magnitude one.

Put V_a(u)=(1−u/(2a))^a and t_a(u)=u V_a(u). Then W(t_a(u)/a)=V_a(u) near zero. The entire function

    G(u)=Σ P_i(t_a(u)) V_a(u)^i

vanishes to order ≥k at zero. On |u|≤64 we have |V_a|≤exp(32) and |t_a|≤exp(37). Thus |G|≤3 exp(64)((L+1)exp(37L)+1) on this disk. By the maximum modulus principle on G(u)/u^k,

    max_{|u|≤32} |G(u)| ≤ exp(−0.45 k)

eventually, since log 2−37/200>0.45.

Each real t in [1/4,1/3] has three inverse images under t_a in |u|<32 with V_a values separated by a fixed positive amount, uniformly for large a. To see this, t_a tends locally uniformly to u exp(−u/2). The limit has one preimage in (0,2) and a complex conjugate pair. Indeed take

    u=2θ(cot θ+i),    u exp(−u/2)=2θ exp(−θ cot θ)/sin θ,

with θ between 9π/4 and 5π/2. The displayed real value crosses the whole interval and |u|<23. All three roots are simple since u≠2. Their values t/u are distinct. Small disjoint disks about the three roots and Rouché's theorem give the assertion on a neighborhood of each t, then use compactness.

Inverting the three by three Vandermonde matrix shows |P_i(t)|≤C exp(−0.45k) on the real interval. Truncate through L. For any polynomial of degree ≤L bounded there by B, each coefficient is bounded by B (64e)^L. Indeed interpolate on L+1 equally spaced points. The numerator of each Lagrange polynomial has coefficient sum in absolute value at most (4/3)^L. The reciprocal denominators sum to (12L)^L 2^L/L!, giving even (32e)^L. With B=C exp(−0.45k)+exp(−k), all coefficients tend to zero. This contradicts normalization and proves the impossibility.

### Application to the exact conic system

For a conic in x,y,v with polynomial coefficients in z, substitute (x,y,v)=(m,m w(z,1/m),1) from the transfer. The first nonempty part, taken in descending total degree r in x,y, contributes to m^r precisely Σ A_i(z)W(z)^i, since w(z,0)=W(z). This coefficient must vanish through order (3+r)k−1. For r=0 the condition alone is impossible by D<3k. For r=1,2 remove the highest common z power from its coefficients. The remaining sum has order ≥(3+r)k−D≥k. The preceding proof applies and gives the claim. The same argument with k replaced by 2k gives the stronger exponent k/200 if r=2.

Thus the large-height failure of the uniform small-vector criterion is intrinsic to the actual positive-parameter jets. The bound says nothing about whether the conics share a point after evaluation at 1/H. A394957 remains open.
