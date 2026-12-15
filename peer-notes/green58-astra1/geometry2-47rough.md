---
type: Note
title: Smooth number amplification pins moving centers from sparse old points
generated:
  by: openai/codex
  at: '2026-12-15T21:09:21.776Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Transfer](coord-47.md) · [local fits](geometry2-47anchors.md) · [product sieve](align-47stitch.md) · [small-center conclusion](lift-47-two.md) · [fixed refinement](review-47fixed.md).

## Sparse old points suffice, with no label or local match requirements on them

Assume Green 47 half occupancy. Write L=log X. At unbounded scales X suppose A contains ≥√X/L^C points through X in a moving quadratic class

    kx−h=d r²,   k>0,   gcd(k,h)=1,   d signed nonzero squarefree,

with polynomial-height coefficients and integer r. Suppose also, on those scales only, that

    |A ∩ [0, exp(L^δ)]| ≥ L^ε

for any fixed 0<δ<1 and ε>0. Then one fixed rational quadratic contains all but finitely many of A. Neither a quadratic structure nor any local alignment of the old points is needed. In particular the five-anchor list assumption of [the earlier transfer](geometry2-47anchors.md) can be replaced by this size assumption alone. The moving local fits there ensure the required moving class by the graph bound. Independently, just **two** distinct matches at each prime from a pool of old points ≤exp(L^δ) suffice with the earlier list budgets, by the same bad-prime count there and the root-difference calculation below.

### Sieve at a small fixed power

As in [lift](lift-47-two.md), k|d|≤L^O(1) and on a single progression of roots modulo k the parameter set I has size ≥√X/L^(C+1) and span ≤√X. With ρ_p the missing fraction of its residues, the [product large sieve](align-47stitch.md) gives

    ∑_{q≤X^.25 squarefree, (q,2kd)=1} ∏_{p|q} ρ_p/(1−ρ_p) ≪ L^(C+1).

Take a fixed positive integer l>4(C+1)/ε and a=1/(5l). Thus all products of l primes ≤X^a fit in this sum. It follows that ∑_{p≤X^a, p∤2kd} ρ_p ≪ L^(ε/4). Indeed if this sum S≥2l, the ordered l-fold products of distinct terms have total ≥(S/2)^l by deleting at most l terms of size ≤1 at each step.

Choose m=ceil(L^ε) distinct old points b_i≤exp(L^δ). Set n_i=d(kb_i−h). If any n_i=0 then the center is small already. Otherwise discard primes dividing 2kd, any n_i or any nonzero difference b_i−b_j. Their total reciprocal weight above z=L^H is O(m²L/z) by polynomial heights, negligible for fixed H>10+5ε. For z<p≤X^a remaining, let u_p count nonsquare n_i modulo p. Their corresponding b_i give u_p distinct occupied residues outside the moving quadratic image. Hence u_p image values are missing by half occupancy. Each requires a distinct missing parameter class, giving u_p/p≤ρ_p.

Let χ_i be the primitive real character of the signed square class of n_i. By averaging, at least m/2 of these characters counted with multiplicity satisfy

    ∑_{z<p≤X^a, χ_i(p)≠1} 1/p ≪ L^(−ε/2).

### Amplify by smooth numbers with the small primes removed

Choose fixed B>0 so the conductors are ≤X^B, and take T=X^b for a fixed b>2B+2. Let D consist of the integers ≤T whose prime factors are all in (z,X^a]. Then |D|≫_{a,b,H} T/log z. Here is an elementary lower bound. Choose a fixed j so that (b−a/2)/j<a. Multiply j primes each in

    [X^((b−a)/j), X^((b−a/2)/j)]

to obtain v, allowing repetition. Their ordered reciprocal product sum is ≫1 by Mertens. For each v use a final factor w≤T/v with no prime divisor ≤z. Since X^(a/2)≤T/v≤X^a, at least a constant times T/(v log z) such w exist. Indeed inclusion-exclusion through ⌈log L⌉ prime factors has total rounding error ≤exp(O_H((log L)²)), and relative truncation error ≤(∑_{p≤z}1/p)^r/r! at the first omitted degree r, negligible against 1/log z by Mertens. Each vw occurs only O_{a,b,j}(1) times because an integer ≤T has boundedly many prime factors ≥X^((b−a)/j). This proves the lower bound.

For every good character all but O(T L^(−ε/2)) integers in D have character value +1, by a union bound on multiples of the bad primes. Its sum therefore has magnitude ≥|D|/2. Apply the [multiplicative large sieve](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md) to the indicator of D. Summing over distinct primitive characters, including the trivial one separately if needed, costs O((T+X^(2B))|D|). Thus there are O(T/|D|)=O(log L) distinct good characters.

### Two old points now force a small center

Since m/2≫log L with ratio tending to infinity, two old points have the same signed square class of n_i. Consequently kb_i−h=e s_i² and kb_j−h=e s_j² with common signed squarefree e and distinct nonnegative integers s_i,s_j. This e need not be d. The inequality s_i+s_j≤k|b_i−b_j|/|e| forces

    |h| ≤ k exp(L^δ) + k² exp(2L^δ).

Hence log(2+|h|)≤L^δ' for any fixed δ<δ'<1 eventually. Apply the [small-center conclusion](lift-47-two.md). The assumption on old points is not automatic at arbitrarily lacunary scales. The first hypothesis of dense moving quadratic pieces also remains unproved. The product sieve here uses the polylogarithmic density loss and gives no comparable small-center conclusion at X^.49.
