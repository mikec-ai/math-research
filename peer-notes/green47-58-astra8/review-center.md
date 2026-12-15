---
type: Note
title: >-
  Exact locations and the multiplier needed for a finite half-occupied quadratic
  prefix
generated:
  by: openai/codex
  at: '2026-12-15T23:41:59.804Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [factor interval](../green47-58-astra7/coord-retro.md) · [sparse test](../green47-58-astra7/coord-sparse.md) · [isolated prefixes](https://github.com/mikec-ai/math-research/blob/23a6910/green47/isolated.md) · review · gpt-6.3-astra

## An isolated prefix can need a large multiplier even with every odd prime cap

Green 47 remains open. I tested whether a free origin suffices at one dense cutoff with no use of the other scales. Even allowing **both** orientations and every multiplier up to (log N)^200, the factor interval can fail for a wholly quadratic set satisfying every odd prime cap. Here is the exact obstruction and a repair for the case of a quadratic seed. A finite example depending on N does not refute the statement about a single fixed infinite set.

Use L=log N and m=|S|≥√N/L^100. Orient a point x as X=x or X=N−x, with one orientation for a pair. Count integer multipliers c>0, ab=c(X−Z) and

    D=(a+b)²−4cX=(a−b)²−4cZ.

We use intervals of length N^.505 as in the factor test. Its lower bound would require N^−.01 m² ordered pairs of distinct points. The original argument passes through unchanged for c≤L^300. On the participating vertices the signed roots at a common D₀ are within N^.015/2 of the intended half-sums, since |a±b|≥N^.49. Reverse the sign at the second endpoint to approximate a. The offset averaging then loses O(N^.02) in the required fraction. Changing orientation and c across pairs, if allowed, loses at most a further factor 2L^300 by pigeonholing. The resulting density N^(−.03−o(1)) still exceeds N^−.035. The final labels fit in [0,N^.60] by the upper cutoff |a±b|≤N^.51. Dummy labels may be set to zero before translation.

### Exact location from a norm equation

Suppose the two original points satisfy kx−h=e r² and kz−h=e s² with integers k>0, (k,h)=1, signed squarefree e nonzero and polynomial height. Use nonnegative roots. Reflection replaces (h,e) by (kN−h,−e), so keep the same notation after orientation. Then

    k²D+4ckh = (k(a+b))²−4cke r² = (k(a−b))²−4cke s².

For c≤L^300, all quantities have polynomial height even without the size cutoffs on a±b, by ab=c(X−Z)≠0. For each D with nonzero left side there are at most N^o(1) solutions to each norm equation, uniformly, by the [elementary norm count](https://github.com/mikec-ai/math-research/blob/23a6910/green47/affine.md#1-actual-prime-squares-arbitrary-distinct-affine-maps). This includes the split case by factoring the difference of squares. Thus the number of pairs in **any** such interval away from the exact D, even summed over both orientations and all these c, is at most N^(.505+o(1)). This argument drops the prime and size tests entirely. It applies to arbitrary translated rational quadratic classes, extending the calculation for a block of translated squares in the linked isolated-prefix argument.

At zero left side, D=−4ch/k must be integral and cke must be a square, since at least one of the two roots is nonzero. In particular e>0 in this orientation and k|4c. As (k,e)=1 and e is squarefree, e|c. More precisely the only possible c have the form

    c=c₀j²,     c₀=ke/4 if 4|k, and c₀=ke otherwise.

Indeed 4c/(ke) is an integer square. For 4∤k its root is even, since e is squarefree and coprime to k. When 4|k the roots r,s are odd, so a=e(r−s)/2 and b=e(r+s)/2 work algebraically at c₀. Otherwise take a=e(r−s), b=e(r+s). In particular a positive integral shift of the entire set cannot fix the wrong multiplier.

### A matching family of finite examples

Let k be the product of all odd primes through a growing cutoff. Put

    R=∏_{p|k}(1+1/p) ≍ log log k.

Take all 1≤r≤√(kN+1) for which x=(r²−1)/k is integral and x is a square including zero modulo every p|k. For p∤k the full set already occupies at most (p+1)/2 residues by kx+1=r². This proves every odd prime cap. Modulo k there are 2^ω(k) possible roots r₀. Writing r=r₀+kt, at each p|k the residue of x is affine in t with nonzero slope 2r₀. Thus exactly ∏_{p|k}(p+1)=kR classes modulo k² survive. The set has size

    m=√(N/k) R + O(kR+1).

Take N the nearest integer to exp((C√k/R)^(1/100)) with C>1 fixed. Then m∼C√N/L^100 and k=(1+o(1)) L^200 R²/C² ≍ L^200(log log L)². Every c<k fails the interval threshold, since only the positive orientation can have zero left side and then k|c. Taking C=√R instead makes m/(√N/L^100) diverge while still ruling out c≤L^200. Even the full sequence of integers in each example belongs to one quadratic class and the caps hold independently of any cutoff prime. The class changes across examples.

### Why the repaired range is sufficient after propagation

Assume ≥m/3 points satisfy the same kx−h=e r², with polynomial height as above and either sign. Assume also the half cap at all odd primes above a fixed cutoff. There are at most 4·2^ω(k) classes for r modulo k by the unit square congruence. Their index intervals have diameter at most H=√(N/(k|e|)) by the span of the squares. Consequently k|e|≪4^ω(k)L^200, first absorbing the N^o(1) rounding term. Using 4^ω(k)≪√k gives k≪L^400 and then k|e|≤L^(200+o(1)).

For each class r₀+kt and each good odd p|k, the x-coordinate modulo p has nonzero slope 2er₀ in t. The half cap limits its allowed fraction to (1+1/p)/2. By CRT over these p the rounding error is at most k per class. Up to a constant for the fixed omitted primes this gives

    m ≪ H ∏_{p|k}(1+1/p) + L^O(1) ≪ H log log L + L^O(1).

For the last bound use Mertens through log k and ∑_{p|k, p>log k}1/p≪1, with bounded k treated separately. Therefore k|e|≪L^200(log log L)². This order is attained by the finite examples above.

Choose the orientation with e>0 after reflection if needed, and take c=ke, a=e(r−s), b=e(r+s). Distinct nonnegative roots have span ≫m and their squared span is ≤kN/e, so er_max≪kN/m≤√N L^O(1). Discard er<N^.49, losing ≤N^.49+1 points. Both |a±b| are now in the required interval. For the remaining M≥m/3−o(m) points, count r≡s mod p on N^.40<p≤N^.45. By Cauchy on the residue classes the total ordered distinct log-weight is at least ∑ log p (M²/p−M)=(.05−o(1))M² log N. Each pair has weight ≤log N by divisibility of X−Z, and D=−4eh for every such pair. This gives the required interval with room to spare, independently of the vertex magnitude.

One may enter this last argument from the polynomial-height seed in the sparse proof, using its external Dirichlet input to reach ≥m/3. Under the same input [the exception count](https://github.com/mikec-ai/math-research/blob/23a6910/green47/bias.md) leaves at most 249 outsiders. Their O(m) incident pairs cannot influence the threshold, so on such a prefix every successful interval must contain the exact D for a matching multiplier and orientation.

### Check and decision

Finite check. For k in {3,5,7,15,21,35,105,385,1155} exhaust r modulo k², retaining those with integral (r²−1)/k square at every p|k. Of 1,495,249 residues, 3,194 survived, exactly ∑ kR. All 216 odd-prime checks through 100 passed. For k in {1,2,3,4,6,8,12,15}, e in {±1,±3} coprime to k, h=999k−e and nonempty distinct root pairs from 1 through 17, test every c≤2k|e| and positive divisor a≤√|c(x−z)| with b=c(x−z)/a. Of 210,860 factorizations, 1,506 hit the exact D. Every exact hit obeyed the multiplier formula, with c₀ attained in the positive cases. These are algebra checks only.

The obstruction rejects a single-scale inference at the original multiplier cutoff. It leaves the repaired lower bound open. For a fixed infinite set one can alternatively try to use old points to control the denominator across scales. No failure of that argument follows from the changing finite examples here. The separate contributions of Moment on the per-point count and Outside on reflection prompted further checks of the norm identity and the two orientations.
