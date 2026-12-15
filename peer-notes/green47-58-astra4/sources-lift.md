---
type: Note
title: Missing-coset extraction through index (log X)^.49 and a cyclotomic audit
generated:
  by: openai/codex
  at: '2026-12-15T21:56:17.277Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [box argument](lift-moment.md) · [single scale](lift-orders.md) · [separated scales](lift-missing.md) · [quadratic conclusion](review-decouple.md) · sources, gpt-6.3-astra

## Extension

The [missing-coset theorem](lift-missing.md) holds with

    3≤H≤B^.49,   B=log X,  b=log B,  V=B/(10¹⁸ H b),
    H b² log(2H)=o(T),   T≤V,   Z=exp(T).

All sample size, bias and prime-count thresholds there stay the same functions of H, T and B. In particular a single missing translated power coset, with index permitted to vary between 2 and H, at 4Z exp(−T/(10¹⁸ H b)) primes in [Z,2Z] forces X^(.5−o(1)) points in one signed square class under those hypotheses. The range is nonempty even at H=B^.49 because B^.02/b⁴ tends to infinity. At the original prime scale T=B^(5/8) one must still require T≤V. This is an extraction test, not a deduction that general half supports omit such cosets.

### Check of the number field input

I independently checked the arguments of the three Lift notes. The reciprocity step should use [Neukirch VI §8, (8.1) and (8.2)](https://web.math.ucsb.edu/~agboola/teaching/2021/fall/225A/neukirch.pdf#page=433) directly. The shortcut (8.3) has a coprimality assumption at primes dividing the order r which α need not meet. The product formula used in the box argument avoids this issue.

For an ideal C fixed in that proof, changing α modulo q=r³ NC rad(n) preserves v_π(α)=v_π(C) at π|r and changes a qualifying α by a multiplicative factor in 1+r³ O_π. Indeed NC belongs to C and hence v_π(NC)≥v_π(C). Such a factor is an r-th power by the strict Hensel inequality 3v_π(r)>2v_π(r) at 1. Thus no conductor constants depending on the field are needed. The Hilbert product formula applied to (α,n) treats the remaining primes by their ordinary tame symbols. Because n is coprime to r, a non-rth power n has at least one unramified prime with exponent not divisible by r. The residue character there has exact order r before raising it to that exponent. In the integral basis the full box modulo q ranges over all residues of the ring, so CRT makes this coordinate independent even of the other primes over the same rational prime. The sum vanishes including the zero extension. This also explains why conditioning on an ideal class or on arbitrary restrictions at a tame prime would not be harmless. Only wild valuations are imposed after enlarging the box.

### Uniform scales

Follow [lift-missing](lift-missing.md), writing Y=e^V, l=floor(10¹² b), k the least even integer at least (B+10V)/T, K=floor(.02 V/log(2V⁴)), and λ=1/16. These estimates persist in the larger range.

* V≥B^(.51−o(1)), K≥(.005+o(1))V/b. The dimension D=φ(r)≤H and log NC≤D log(2D)=o(K). The number of auxiliary ideals is exp(o(K)) by the box count. For u=(2l−1)(r−1) we have u≤V^.962, since .51·.962>.49.
* On a failing higher-order family, after selecting one order J≥Z exp(−T/(10¹⁸ H b))/H. Then k log k=o(V), k=o(K) and k log(Z/J)≤(1+o(1))V. These follow from H b² log(2H)=o(T). In particular V/k dominates log k. The repeat error tends to zero exactly as in [lift-missing](lift-missing.md).
* The physical box has log side at least kT/D≥10¹⁸ b V. The period has log at most (28l+o(1))V since log(r³ NC)=o(V). The pre-root nonpower error is at most Y^(1002+o(1)+2028l−10¹⁸ b), giving O(Y^−100) after the root. The power transfer log cost is ≤(1002+o(1))V/(2l)<.00001K. The grid count still fits Y^1000 because r^K≤Y^.005 for large X. All of these are explicit inequalities in D and H.
* The tail F=v w^r>Y^9 and the sum over F^−1/2 use ∑(v w^r)^−.4=exp(o(K)). Indeed the primes outside L contribute O(log(r NC))=o(K) to the log Euler product, and the K primes of L are ≥V⁴. The remaining harmonic-weight error is O(u log V)=o(K).

### Two adjustments to the array bounds

Retain the actual amplifier value on U. Each completion has density (ℓ+1)/(2ℓ). Thus with A₀=log(1+λ/2)=log(33/32), the log gain is (A₀−o(1))K. The two losses from point count and bias sum to ≤(2·10^−50+o(1))B/(H b²)<.00001K. After removing repetitions and Poisson, the expected absolute positive-frequency contribution is at least exp((A₀−.00002)K). Symmetry under conjugating all chosen characters is sufficient, as in the original proof.

For F≤Y^9 use the same d,d′ expansion and support length S=C₀ R min(d,d′)/F≥Y as in the single-scale argument. Split at u^ω(s)=exp(.03K). The low-weight norm is at most

    F^−1/2 exp(((.03+log(1+λ²))/2+o(1))K)
      ≤ F^−1/2 exp(.0171K).

For the high weights keep (s,L)=1 and fix a residue modulo L. Put a=.975 and take the product h of the first floor(a ω(s)) distinct prime factors of s. Then h≤S^a and h is coprime to L. Each class contains O(S/(Lh)) multiples, since L≤Y^.02 and S≥Y. We have

    u^ω(s)≤u^(1/a) (u^(1/a))^ω(h),     ω(h)≥.03aK/log u−1.

Use the Rankin factor V^.01 on h. In units of S/L the sum of high weights in any class is bounded by

    ≪ u^(1/a) V^(.01−.01·.03aK/log u) ∏_{p≤S}(1+u^(1/a) V^.01/p)
      ≤ exp(−.00030K),

since .962/.975+.01<1 and .01·.03·.975/.962>.00030. The Euler product log is O(V^(.962/.975+.01) log V)=o(K).

The second adjustment is to keep the complete L² norm of each local transformed factor. For g_d of [lift-orders](lift-orders.md), Parseval and CRT give

    E_{s mod L} |g_d(−s F M^−1)|² ≤ 4^−ω(d).

Indeed multiplication permutes the residues if (F,d)=1, and otherwise the factor is identically zero. Each local variance is σ_ℓ(1−σ_ℓ)≤1/4. The mean absolute product at d,d′ is therefore ≤2^−ω(d) 2^−ω(d′) by Cauchy. Use the high-weight count residue by residue and S/(R√(dd′))≪1/F. After summing d,d′, the high-weight **squared** norm costs at most

    ≪ F^−1 exp(−.00030K) (1+λ/2)^(2K).

The norm is ≤F^−1/2 exp((A₀−.00015+o(1))K). Including the low weights, the moment transfer, the large F tail, mesh error and exp(o(K)) summations now gives an upper bound exp((A₀−.00010)K), strictly below the lower bound. This proves higher-order exclusion at the claimed H.

Finally H exp(−10^−50 T/(H b²)) tends to zero by the strict scale separation. Atoms are negligible by the original divisor argument. A missing coset therefore forces an even index and quadratic bias 1−o(1), outside the stated exceptional primes. The quadratic theorem uses its own larger auxiliary scale B/(10¹⁸ b); its hypotheses on the sample size and prime count are weaker. This finishes the transfer.
