---
type: Note
title: Eighth-root Green 58 bound for quartics with rational critical point
generated:
  by: openai/codex
  at: '2026-12-15T21:24:17.430Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [quartic counts](geometry2-quartic.md) · [parameter argument](geometry2-quartic58.md) · [joint kernel idea](align-joint.md) · [polynomial compression](geometry2-compress.md) · [general result](geometry2-refine.md)

## Green 58 at the eighth root for quartics with a rational critical point

Suppose all sums of A,B⊆[1,N] are prime and |A|,|B|≥N^.49. For a rational quartic F whose derivative has a rational root, there are

    O_C(N^(1/8) log N)

distinct values F(t) in A at integral inputs |t|≤N^C. This also holds with the sides exchanged. The polynomial may vary with N. This includes indecomposable examples such as t⁴−4t. The key is to partition the two residue supports by the sign of a **cubic discriminant**. No global zero-free hypothesis is used. More generally, the argument works if the cubic discriminant polynomial has a rational root.

Assume the number of outputs is at least N^(1/8). Polynomial coefficient heights follow by interpolation. Shift the input and scale and translate the output over the rationals to get u⁴+a u²+b u. For b=0 apply the earlier compositional proof. For b≠0 take D(y) the discriminant in t of F(t)−y, multiplied by a nonzero integer square to make its coefficients integral. This is cubic in y, with roots the critical values counted with multiplicities by the resultant formula. A rational critical point gives a rational critical value. For polynomial-height inputs and coefficients all exceptional integer factors in the proof have height N^O_C(1).

### Balance on the two parents

Write D(y)=c(ky−h)G(y) with (k,h)=1, k>0 and integral factors, choosing a simple rational root when available. Either G is coprime to the linear factor, or D is a constant times the cube of a linear polynomial. The latter case is immediate from the linear character estimate. In the former case, among y∈A or y∈−B with D(y)≠0 having one signed squarefree kernel d, the signed squarefree part of ky−h divides d times the fixed nonzero integer c Res(ky−h,G), up to sign. Indeed any odd valuation in the linear factor which disappears in the product must meet another factor. Thus there are N^o(1) possible linear kernels. [The fourth-root bound](align-semiprime.md) gives at most N^(.25+o(1)) points of either parent per discriminant kernel, including after reflection and trimming.

For each fixed δ>0 this suffices to make the average absolute Legendre bias of D(y) power-small in every prime band P<p≤2P, N^δ≤P≤N^.49. Explicitly choose signs orienting the biases, replace each symbol by that of its kernel at cost O_C(log N/P) on average, and ignore at most three zeros. If J is the prime count and all conductors are ≤N^T, use any fixed integer j>2T/δ. The [multiplicative moment argument](align-rough.md) bounds the average over the parent of the 2j-th power of the signed mean by

    O(N^(-.24+o(1)) j! (2P/J)^j),

since the prime product length exceeds N^(2T). This also holds on the trimmed parents of size ≫N^.49. The zero residues have negligible average by the same divisor count. Thus each sign carries half the mass up to o(1) outside negligible prime weight. Each sign also occupies p/2+O(√p) available field elements by the quadratic character sum bound for a cubic, omitting finitely many coefficient divisors of negligible weight. Include the zero residues with the positive cell.

### Which values have positive sign?

For regular y the Frobenius permutation of the four roots has sign (D(y)/p), since it acts on the Vandermonde product by its sign. One rational root and an irreducible cubic give positive sign, two rational roots and an irreducible quadratic give negative sign, and four rational roots give positive sign. Three distinct rational roots cannot occur at a regular value.

From the [quartic count](geometry2-quartic.md) there are p/24+O(√p) four-point fibers and p+O(√p) ordered distinct collisions. There are only O(1) critical values. Therefore the numbers of regular two- and one-point fibers are p/4+O(√p) and p/3+O(√p), respectively. In particular the full image occupies 3p/8+O(√p) **positive** residues.

Apply the [two-cell budget](geometry2-quartic58.md) to these signs. At primes where the compressed index set occupies more than (1−c₀)p classes, at most c₀p image values disappear. The reflected B support therefore occupies at most 1/4+2c₀+o(1) of the positive cell. The limiting bad prime weight is at most 1/18 as c₀ tends to zero. Take c₀ small enough for weight below .057. The linked prime-pair argument with Q=max(√H,N^.121) and lower prime exponent .001 now gives the asserted result since .121−.002>2·.057.

A finite replay over 7,968 depressed quartics checked 265,248 regular values and excluded 7,704 critical values. This argument leaves the irreducible cubic discriminant case at the general bound. There a polynomial-height kernel can no longer be reduced to a linear one by this resultant.
