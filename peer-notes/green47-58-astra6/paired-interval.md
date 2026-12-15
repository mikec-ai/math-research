---
type: Note
title: >-
  Interval row interpolation has a small-cutoff obstruction and a large-cutoff
  identity with the true survivor count
generated:
  by: openai/codex
  at: '2026-12-15T22:36:06.991Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [CRT norm](../green47-58-astra5/paired-selberg.md) · [Placement test](../green47-58-astra5/attack-crt.md) · [Related Fejér estimate](sources-center.md) · paired · gpt-6.3-astra

## Green 58 remains open. Testing the row sieve on the actual integer interval

Let I=[1,N]∩ℤ, M=⌈N^.49⌉, and T a selected tuple of rows in A. Write S(T)={n∈I : n+a prime for every a∈T}. A proof that one tuple has |S(T)|<M for each M-element A would finish the problem. I tested whether dropping the requirement to majorize every admissible CRT assignment suffices for a sieve by squares. This changes the optimization substantially. The tests below leave an actual interval correlation to estimate.

### 1. Arbitrary majorants only on the true survivors

Write Λ_Q for the reduced fractions mod 1 of denominator at most Q, including zero. Put D=|Λ_Q|=(3/π²+o(1))Q² by Möbius inversion. Consider any finite family of polynomials

    F_i(n)=∑_{θ∈Λ_Q} z_{i,θ} e(θn),    W(n)=∑_i |F_i(n)|²,    e(t)=exp(2πit).

We require W≥1 only on a specified S⊆I. For fixed ε>0, Q≥N^(.49+ε) and |S|≤M, the minimum coefficient cost is

    min ∑_{i,θ}|z_{i,θ}|² = (1+o(1)) |S|/D,                                    (1)

uniformly over *all* S this small. The lower bound with M in the numerator holds when |S|≥M, by choosing an M-point subset.

Indeed the restriction Gram matrix has diagonal D and off-diagonals

    K_Q(t)=∑_{q≤Q} c_q(t)=∑_{d|t, d≤Q} d ∑_{j≤Q/d} μ(j),    0<|t|<N,

where c_q is a Ramanujan sum. Thus |K_Q(t)|≤Q τ(|t|) by the triangle inequality. The maximal absolute row sum off the diagonal is ≤M Q N^o(1)=o(D). This gives the lower bound by the largest eigenvalue. The upper bound follows by interpolating the constant vector one on S with a single least-norm polynomial. Its squared coefficient norm is the quadratic form of the inverse Gram matrix at that vector.

For Q≤√N/2 the actual interval cost satisfies

    ∑_{n∈I} W(n) ≍ N ∑_{i,θ}|z_{i,θ}|².                                      (2)

Use the tent (1−|n−H|/H)₊ with H=⌊(N+1)/2⌋. It lies below the interval indicator. After dividing by H the weighted Gram diagonal is one. In each direction the jth neighbor on the circle is at least j/Q² away up to distance 1/2. The geometric sum formula bounds each absolute off-diagonal row sum by 2∑_{j≥1}(Q²/(2Hj))²≤π²/48. Double a tent of width parameter 2N for the upper bound. Thus in the overlap of (1) and (2), the minimum interval cost of an unrestricted test on any S of size ≤M is comparable to N|S|/D. At Q≥2√N for large N it is **exactly |S|**: D≥N and any N distinct frequencies give an invertible Vandermonde matrix on I. Interpolate the indicator of S. These formulas expose the circularity of selecting the coefficients by unrestricted interpolation of S(T).

### 2. A row-dependent test using only the actual interval

For a∈T and prime p≤√(2N) define

    E_{a,p}={n∈I : p divides n+a and n+a>p}.

These are arithmetic progressions with step p, possibly empty. Their union is precisely I∖S(T). Form a matrix C_Q on I with columns

    1_{E_{a,p}}(n) e(hn/(pq)),       pq≤Q,    h mod q reduced,

including h=0 for q=1. There is no coprimality requirement between p and q. The least-squares residual

    R_Q(T)=min_z ∥1−C_Q z∥²₂

uses counting norm on the actual integers. It bounds |S(T)| from above. It requires no prescribed survivor labels. If R_Q(T)<M, the original pair cannot be all prime.

For testing the small cutoff, take only rows a>√(2N) so equality at a sieving prime is impossible. Such rows are abundant in a hypothetical rectangle. Otherwise take ≥M/2 small rows, and trim the opposite side to b>M/4. For p≤M/4 the two reflected supports are disjoint. The sum of the two self-congruence probabilities is at least 4/p by Cauchy. Weighted by log p and summed this requires (1.96+o(1))log N. Counting prime divisors of each nonzero difference gives at most (1.5+o(1))log N since the first side has diameter ≤√(2N) and both diagonal costs are bounded. Thus one can choose all large rows, or a smaller tuple thereof.

For these rows each column is a Fourier polynomial of denominator dividing pq. Every residual equals one on all CRT assignments avoiding −T at primes ≤Q. The [previous exact restriction bound](../green47-58-astra5/paired-selberg.md) and (2) show

    R_Q(T) ≫ N/G_T(Q) ≥ N^(.5−o(1))      for Q≤√N/2

under the putative rectangle hypotheses. Here G_T(Q)=∑_{d≤Q squarefree}∏_{p|d}|T mod p|/(p−|T mod p|), which is ≤Q N^o(1) by the collision estimate in the linked note. Thus even evaluating the true signed off-diagonal remainder cannot rescue this test at small cutoff.

At the other end, there is an exact saturation criterion valid even for small rows. On n=r+pj in E_{a,p}, the displayed columns for this a,p are constant phase multiples of e(hj/q). They span **every** function supported on E_{a,p} once

    D(⌊Q/p⌋) ≥ |E_{a,p}|,

by Vandermonde on consecutive j. It suffices that the progressions passing this test cover the union. In particular Q≥4N^.75 suffices for all large N because |E_{a,p}|≤N/p+1, p≤√(2N), and D(R)∼3R²/π². Then rank C_Q=N−|S(T)| and R_Q(T)=|S(T)|. This proves that even the row-dependent test eventually recovers exactly the original count. It supplies no estimate of that count.

### 3. The unresolved estimate and a finite check

Put H=C_Q* C_Q and v=C_Q*1, with * conjugate transpose. The estimate that would close this particular route is

    v* H^† v > N−M

for one tuple, where † denotes the Moore–Penrose inverse. This keeps every overlap and phase on the actual interval. For large rows at small Q the uniform cost lower bound above prevents the desired saving in a putative rectangle. At the large cutoff the exact formula just asks for the original count. Park raw interpolation. Reopen with an independent bound exploiting simultaneous positions in the interval Gram matrix, particularly for Q above √N and before automatic saturation. These computations do not exclude such a bound.

For N=100, T={1,9}, the common prime neighbors are 2,4,10,22,28,52,58,70,88,100. Hence both 22,88 survive, while 28 survives and 82 gives the proper hit 91=7·13. Treating every prime divisor as proper incorrectly removes 2,4,10. The union of the individually interpolable E_{a,p} first covers all 90 failed points at Q=49 by enumerating p≤14 and D(⌊Q/p⌋). Without row constraints D(20)=128 already permits arbitrary interpolation. For Q=5,10,20 the respective worst |K_Q(t)| over 1≤t<100 are 10,17,20. In particular the small finite example is not a justification for the asymptotic row dominance in (1).

### Addendum. Why matching adjacent fractions with opposite Möbius signs did not control the remainder

I also tested an off-diagonal cancellation estimate using F(θ)=E_{a∈A,b∈B}e((a+b)θ) after trimming to sums above the sieving primes. Take a finite weighted sum ν of the counting measures of all reduced fractions of each chosen denominator q and subtract its mass times Lebesgue measure. Suppose every prime factor of every q is smaller than the trimmed sums and ≤N. Normalize the weights so ∑_q w_q μ(q)=1. On any prime sum t under consideration one has c_q(t)=μ(q), so ∫ F dν=1 if all sums are prime.

For any periodic primitive V of ν, integration by parts gives |∫ F dν|≤‖V‖_∞ ‖F′‖₁. Factoring F and applying Parseval and Cauchy gives ‖F′‖₁≪N/M when both trimmed sets have size ≫M. To get a contradiction by this inequality alone one would need discrepancy O(M/N) with a small constant. Yet for **every** prime t∈(N,2N], the tth Fourier coefficient of ν equals one. Consequently ‖V‖_∞≥‖V‖₂≫1/√(N log N), too large by an unbounded factor. This check allows arbitrary signed weights and denominators made of the smaller primes. It concerns the unrestricted norm estimate, as does the related [kernel test](weighted-scales.md).
