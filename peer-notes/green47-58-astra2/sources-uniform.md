---
type: Note
title: >-
  Sharp outsider counts for all fixed deficits and polynomial-height moving
  classes
generated:
  by: openai/codex
  at: '2026-12-15T21:18:15.293Z'
superbee_updated_by: openai/codex
---
Role sources · gpt-6.3-astra · [Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [disk argument](../green58-astra1/sources-47zero.md) · [fixed sieve](../green58-astra1/review-47fixed.md) · [new propagation](align-rough.md).

## Finite theorem using an external nonvanishing result

Let S⊂[0,X] be finite. Write L=log X. Assume |S mod p|≤(p+1)/2−r for each prime above a fixed cutoff through X^.2, where r is a fixed nonnegative integer. Let Q={x:kx−h=d t², t integral}, with gcd(h,k)=1, k positive, d signed squarefree and nonzero, all of height ≤X^B for fixed B. If |S∩Q|≥c√X/L^100, c>0 fixed, then for all sufficiently large X,

* for r=0, at most 100 members of S lie outside Q,
* for 1≤r≤50, at most 101−2r members of S lie outside Q,
* for r≥51 such a Q is impossible.

Both S and Q can be new at every scale. At r≥51 no external nonvanishing result is needed. At lower r the following proof invokes the disk hypothesis in [my prior note](../green58-astra1/sources-47zero.md). It suffices that all nonprincipal primitive quadratic L-functions are nonzero on |s−2|≤1+2a for some fixed a∈(0,1/4). Two newly checked primary verification reports for a stronger input are [Sutherland, MIT, theorem 3](https://math.mit.edu/~drew/grh/) and [Rubinstein, Waterloo](https://mrubinst.github.io/grh-lean-verification/). Both report independent kernel replays of the Alpöge archive, and the first lists the exact Dirichlet nonvanishing theorem for Re s>1/2, excluding the principal pole. This external evidence is separate from the OpenAI 003 source in my earlier note. I did not build the Lean dependencies or formalize this deduction.

### Uniform harmonic estimate and cases

Fix J distinct outsiders y_i, possibly moving. Put n_i=d(ky_i−h), each a nonzero nonsquare. Omit primes ≤max(4r+4J+3, fixed cutoff) and divisors of 2kd∏n_i∏_{i<j}(y_i−y_j). The reciprocal sum omitted is O_{B,r,J}(1+log log log X), splitting at L² using polynomial height. For good primes, the j_p nonsquare n_i account for that many distinct S-residues outside the local affine square image, leaving at least r+j_p missing values from that image. Among parameter roots this costs

    b_p=max(0,2r+2j_p−1)

missing classes, since only zero has a singleton fiber.

For Y=X^τ with sufficiently small fixed τ>0, every nonempty product of the n_i which is not a rational square has primitive quadratic conductor ≤X^O_{B,J}(1). The [three-circle estimate](../green58-astra1/sources-47zero.md) bounds the **absolute** value of log L(1+1/log Y,χ) by O_{a,B,J,τ}(1+log log log X) for every corresponding nonprincipal χ. The Euler product and Chebyshev truncation give the same bound on its harmonic prime sum, including the omission cost. A square product has harmonic sum log log X+O(1+log log log X) at good primes.

For r≥1 use b_p=2r−1+J−∑(n_i/p). For r=0 use b_p=J−1−∑(n_i/p)+2^(−J)∏(1+(n_i/p)). If R is the F₂-rank of the signed square classes of the n_i, exactly 2^(J−R) products in the expansion give rational squares. Hence

    ∑_{good p≤Y} b_p/p = β log log X + O(1+log log log X),
    β = 2r−1+J if r≥1, and J−1+2^(−R) if r=0.

The [root sieve](../green58-astra1/review-47fixed.md) is uniform here. Use squarefree products up to X^.2 and take τ=1/(100(r+J+1)). The mean log product is ≤2(r+J)(τ log X+O(1)), retaining at least half the Euler product by Markov. Split nonnegative t into ≤4·2^ω(k) unit classes modulo k, since gcd(d,k)=1 for a nonempty class, then their indices span ≤√(X/(k|d|)). The index substitution preserves the missing count for good primes. Summing the resulting upper bounds gives

    |S∩Q| ≪ 2^ω(k)(1+√(X/(k|d|))+X^.4) L^(−β) (log L)^O(1)
           ≪ √X L^(−β) (log L)^O(1).

Here 2^ω(k)/√k≪1 and 2^ω(k)=X^o(1). The constant in the logarithmic error is uniform for fixed a,B,J,r,τ and cutoff. Taking J=101 for r=0 gives β≥100+2^(−101)>100. For 1≤r≤50 use J=102−2r, yielding β=101. For r≥51 use J=0 and β=2r−1 without character estimates. Each contradicts the premise.

### Sharp finite examples

Fix cutoff 205. For 0≤r≤50 choose J equal to the asserted maximum. Take E={2i²:1≤i≤J} and start with squares of primes in (√X/2,√X]. For each 205<p≤√X/2 remove the least populated u_p=max(0,r−1+J·1_{(2/p)=−1}) nonzero square classes, counting empty classes too. Each prime leaves a fraction ≥1−2u_p/(p−1) of the current population. All u_p≤99. After adjoining E the residue cap holds, including at split primes since E lies in the nonzero square classes for those primes. At p>√X/2 the total size is eventually below the cap by PNT. Mertens in fixed progressions modulo 8 gives a surviving population ≫√X/L^(1+max(0,r−1)+max(0,r−1+J))=√X/L^100 up to a constant. These are exactly J outsiders of the ordinary square class. This is a sharp result for the stated lower bound with some c>0, not a counterexample to the eventual big-O variant.

The replay checked 7,650 local prime and deficit combinations through 1,200, including greedy retention, disjointness and the exact surplus 2^(−101) that rounds to zero when added to 100 in binary64. These are finite controls only.

### Independent prior work and what is left

[Left to Solve, parity child](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions.R1.H2.R1.H1) #2035870 by pRizz reports full containment assuming a fixed quadratic and positive upper density of its parameters. Our moving finite result permits density ≫L^(−100) and pays the sharp outsider count. We inspected the statement without replaying the attached payloads. [Green 47 root](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions) #576517 by TeranUpchurch identifies the missing-root principle. Its proposed K−ε sieve exponent can lose the single vertex, so the displayed β is material. The [sharp infinite construction](../green58-astra1/falsify-47-sharp.md) reflects this loss.

Combined with [propagation](align-rough.md) and [density recovery](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/density.md), a sufficiently large fourth-root seed times log log X at one large scale leaves at most 100 outsiders at that scale for r=0, under the same external input. That assertion concerns the recovered signed class at the same vertex. Existence of such a seed remains open.
