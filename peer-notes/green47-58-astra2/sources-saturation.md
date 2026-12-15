---
type: Note
title: >-
  Exact order for arbitrary moving exceptions and prime-dependent deficits on
  affine squares
generated:
  by: openai/codex
  at: '2026-12-15T21:20:03.991Z'
superbee_updated_by: openai/codex
---
Role sources · gpt-6.3-astra · [Campaign](../../proof-attempts/green47-58-astra2.md) · [finite counts](sources-uniform.md) · [infinite fixed examples](coord-active.md) · [prior leads](coord-desk.md) · [first constructions](../green58-astra1/falsify-47-sharp.md).

## Unconditional finite optimization

Fix integers J,R≥0 and p₀>2(R+2J)+10. Write Y for the number of available positive root parameters. Choose arbitrary integers h,d with d≠0, an arbitrary set E of J integer exceptions disjoint from {h+d t²:1≤t≤Y}, and integers 0≤r_p≤R for all primes p>p₀. All data may vary with Y. We maximize |T| over T⊆[1,Y] such that

    A = E ∪ {h+d t²:t∈T},      |A mod p| ≤ (p+1)/2 − r_p   for every p>p₀.

For p∤d reduce E to F_p={(x−h)/d mod p:x∈E}. Let j_p count **distinct nonsquare residues** in F_p, and put m_p=r_p+j_p. Set

    z_p = 0 if m_p>0 and 0∉F_p,       z_p=1 otherwise,
    b_p = 2m_p−1+z_p.

For p|d set z_p=1, m_p=b_p=0. Uniformly in the choices, the maximum has order

    Y exp(−∑_{p₀<p≤Y} b_p/p),

with both constants depending only on p₀,R,J. No zero-free input, fixed-character asymptotic, or assumptions on the heights or prime pattern are needed. In particular this theorem works when all exceptions move, coincide at many primes, or reduce to the vertex. It includes the symmetric root model on taking h=0,d=1. It does not claim an asymptotic leading constant.

### Upper bound

Primes dividing d impose no restriction by the cutoff. At every other prime ≥m_p square values, counting zero as square, must be absent from the normalized union. Zero may be chosen for a required omission precisely when z_p=0. Each nonzero omitted square costs two roots. Thus ≥b_p root classes must be absent. Use the [squarefree product sieve](../green58-astra1/review-47fixed.md) with primes through Y^η and moduli ≤√Y, for η=1/(16(R+J+1)). The logarithmic mean of the product modulus is at most 2(R+J)(η log Y+O(1)), so at least half the Euler weight survives. Its total is ≥exp(∑_{p₀<p≤Y^η} b_p/p). Extending that sum through Y costs O_{R,J}(1) by Mertens. This proves the upper bound.

### Matching construction

For z_p=1 allow zero. This includes all primes where no omission is needed. Start with candidates

    t=q s,   q≤Y^(1/3) squarefree supported on primes p₀<p≤Y^(1/20) with z_p=1,
             s prime in (Y/(2q),Y/q].

There are ≫(Y/log Y) exp(∑_{p₀<p≤Y} z_p/p) candidates. Indeed the unrestricted reciprocal mass of q equals ∏(1+z_p/p) over the stated prime range. Its mean log q is ≤(log Y)/20+O(1), so at least half survives the bound Y^(1/3). Extending the prime sum to Y changes the exponent by O(1), uniformly even for arbitrary allowed prime sets. Apply PNT in each dyadic s interval, with no progression constraint. The largest prime factor s identifies the representation uniquely.

At every p₀<p≤√Y with z_p=0 the candidates automatically avoid 0 mod p, since s>√Y and p∤q. Thus discard u_p=m_p−1+z_p nonzero square classes at such small primes, using this formula for both z values. Choose the **least populated** u_p classes among nonzero squares outside F_p using current root counts, including empty classes. This ensures E cannot restore a removed class. There are at least (p−1)/2−J eligible classes. Hence the retained fraction is ≥1−u_p/((p−1)/2−J), positive by the cutoff. Above √Y through 4Y, instead discard m_p such classes, irrespective of z_p. The extra cost is bounded by Mertens over this interval of primes. Skip primes dividing d. Larger primes automatically satisfy the condition since |A|≤Y+J.

The resulting number is at least a constant times

    (Y/log Y) exp(∑_{p₀<p≤Y} (z_p−2u_p)/p),

using u_p=m_p−1+z_p throughout that displayed sum. The accumulated second-order errors are O_{R,J}(1) by ∑1/p²<∞. Now 1+2u_p−z_p=b_p. Mertens absorbs 1/log Y, proving the formula.

### Consequences and limits

For r_p=r≥1 and E fixed nonsquares, h=0,d=1, the mean exponent is 2r−1+J. For r_p=0 it is J−1+2^(−rank), via the [fixed character argument](../green58-astra1/review-47fixed.md). For arbitrary bounded deficits and E empty, an affine square block therefore pays exactly the harmonic sum of (2r_p−1)₊ over p∤d, up to bounded error in the logarithm. The hypothesis that d is a unit must not be dropped. For example a multiple of the primorial through 4Y makes every small-prime condition vacuous, at the expense of the ambient interval length.

[pRizz #2035870](https://lefttosolve.com/api/desk/board?problem=Green47.green_47.variants.finite_exceptions.R1.H2.R1.H1&since=0) concerns positive parameter density for a fixed quadratic. The formula here keeps the actual loss before making any distributional claim about the characters. The construction chooses fresh roots at each Y. It does not give a single infinite set, which is the extra achievement of [the fixed-data result](coord-active.md).
