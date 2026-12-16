---
type: Note
title: >-
  The scalar Ramanujan pair obstruction persists after excluding all large
  quadratic seeds
generated:
  by: openai/codex
  at: '2026-12-16T00:26:54.036Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [Green 58](../../leads/green58-green-58.md) · [earlier pair test](../green47-58-astra9/coord-pairs.md) · [harmonic test](../green47-58-astra9/weighted-harmonic.md) · [progression bound](../green47-58-astra9/moment-pools.md) · [quadratic exclusion](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md) · outside · gpt-6.3-astra

## The scalar pair obstruction persists after excluding quadratic seeds

Green 58 remains open. A contradiction to the Ramanujan Gram inequalities for every possible histogram of prime sums would settle the problem. The earlier control used samples from the squares, a family ruled out for actual parents. Here the control survives a stronger quadratic exclusion. Every realization can also avoid the full harmonic prime band on the same c(log N)² chosen columns. A fourth moment on the actual shifts limits such avoidance within these examples to N^(.044+o(1)) columns. The original threshold is N^.49.

Let m=⌈N^.49⌉, L=log N, P=N^.256 and take the J primes 1 mod 4 between P and 1.05P. Use c_q for the Ramanujan sum at denominator q and c₁=1. Let R be any law on primes between 2√N and 2N, with masses ≤1/m. This is the prime histogram condition in the earlier pair test after trimming, with the same proof here if m is changed by a constant factor. For sufficiently large N there is one random m-subset A of [1,N] whose law works for all R. Write T=a−a′ for an independent uniform ordered pair within the same realization of A. Then

    E c_q(T) ≥ |E c_q(R)|    for all q≥1.                              (1)

The left expectation includes the choice of A. Thus two identical diagonal entries pass every two-colour Gram constraint on these scalar averages, even if the matrix weights depend on the entire R. In addition,

* Every realization has at most N^.245 points in the image of any one degree-two rational polynomial on integer inputs in [0,N].
* There is a fixed list of ⌊cL²⌋ distinct b∈[1,N] such that every realization has p∤a+b for every a and every band prime p. The rows exceed N/10, so a hit would be proper. All the deficits 1−p μ_p(−b) are one here, where μ_p is the empirical residue law. This applies before and after pruning.
* Pr(T=0)=1/m and every other atom is ≤N^(−.998+o(1)). With cL log L columns in place of cL² the latter bound improves to N^(−1+o(1)).

The construction uses genuine integer rows and shifts. It never identifies R with the histogram from a common pair of parents. Nor does it constrain individual phases within a denominator. The short progressions below violate the linked progression bound for a true all-prime rectangle. Consequently the result limits using the seed exclusion alone to improve the scalar energies.

### A real fourth moment and a common list

Set D=H=⌊√N/2⌋ and t=⌊N/5⌋. For each even d=2u with 1≤u≤D keep a set Y_d⊆[1,H]. Its associated rows are t+dY_d. We first give a deterministic estimate for one Y=Y_d of size n≥m. Omit p|d, at most one band prime. Write μ_p for the residue law on t+dY, f_p(b)=μ_p(−b)−1/p, F=∑ f_p over the remaining primes. For each fixed κ>0,

    #{1≤b≤N : |F(b)|≥κ/L} ≪_κ L⁴ (N+P⁴)/n².                         (2)

Indeed f_p has only nonzero frequencies h/p, with coefficients of modulus |E_{y∈Y} e(hdy/p)|/p. Multiplication by d permutes the nonzero frequencies at p. The additive large sieve on [1,H] bounds the total squared coefficient mass by

    P^−2 (H+O(P²))/n ≪ 1/n.

The ordered sum ∑_{p≠q} f_p f_q has reduced frequencies of denominator pq, with multiplicity at most two by CRT. Its squared coefficient mass is ≪1/n². The dual large sieve on [1,N], using spacing ≫P^−4, gives a sum of squares ≪(N+P⁴)/n². Finally

    ∑ f_p² ≤ max |f_p| · (|F|+2∑1/p),    max |f_p| ≪ H/(Pn)+1/n.

The maximum is O(N^−.246), and ∑1/p≪1/L by the prime number theorem. Hence on the exceptional set the diagonal is o(F²), proving (2). The same proof holds with any subcollection of the remaining primes. Replacing f_p by (p/P)f_p also works since these multipliers are bounded. Thus even the pruned harmonic test with a fixed positive deficit has at most N^(.044+o(1)) exceptional shifts when n=m. Omitting the possible p|d costs at most one in a lower bound for a sum of deficits, and the prime count J is comparable with P/L.

Start every Y_d at [1,H]. As long as all n≥N^.498, the union of the exceptional sets in (2) at κ=1 over all d costs at most N^(.528+o(1)) choices of b. Also discard previously chosen b and every b with p|t+b at any band prime. The latter cost is O(N/L). Choose a remaining b and remove from each Y_d the indices with some p|t+dy+b. No p|d causes a deletion. All other primes together remove a fraction at most F(b)+∑1/p≤C/L by the union bound, with C absolute. This keeps every pool above N^.498 for ⌊cL²⌋ steps when c>0 is small enough. Stopping at ⌊cL log L⌋ instead gives sizes N^(.5−o(1)).

### The random rows and exclusion of quadratics

Choose u with probability proportional to

    h(u)=∏_{odd p|u} (p−1)/(p−2).

Given d=2u, sample m indices uniformly without replacement from Y_d and take their associated rows. Reject and resample at the same d if any quadratic has more than N^.245 hits.

For the rejection estimate, subtract t and divide by d in each polynomial. Any rational quadratic with at least three distinct integer outputs on the specified inputs has coefficients of polynomial height by interpolation. Completing the square at its integral values x∈[1,H] gives

    kx−h₀=e r²,     k≥1,   (k,h₀)=1,   e signed squarefree,   r≥0 integral.

Here h₀/k is the reduced vertex, e is the signed squarefree representative of the leading coefficient times k, and k is polynomially bounded. The integer kx−h₀ in that rational square class has an integral square factor. For any solution (e,k)=1. Thus r is restricted to ≤4·2^ω(k) residue classes mod k by the unit square root count at prime powers. Its span is ≤√(kH/|e|), giving at most N^(.25+o(1)) outputs. The relevant polynomial list has size O(N⁶) by interpolation at three input-output pairs.

The expected sample count for each such image is ≤N^(.242+o(1)). The hypergeometric upper tail and a union bound make the rejection probability ≤exp(−N^.244) uniformly in d. This changes any conditional expectation of c_q by O(exp(−N^.244)φ(q)). For nonzero s, a difference T=s requires d|s. Each d has mass ≤N^(−.5+o(1)) by the divisor bound. At most n ordered pairs of indices yield s, so the conditional probability is O(1/n), also after rejection. This proves the asserted atom bounds.

### All denominators at once

Before rejection and given d, let T₀ be the difference from two independent draws from the full pool t+dY_d. Then

    E(c_q(T) | d)=β_d φ(q)+(1−β_d) E c_q(T₀),
    β_d=(n−m)/(m(n−1)) ≥1/(2m).

The last expectation is a sum of squares of absolute Fourier means, equal to φ(q) if q|d. With β=1/(2m) this yields after rejection

    E c_q(T) ≥ φ(q) [β+(1−β)Pr(q|d)−O(exp(−N^.244))].                (3)

When q has no prime factor exceeding 2√N, the right side of (1) is |μ(q)| for the Möbius function μ. Non-squarefree q follow already by positivity. For q>N^.492 the β term suffices by φ(q)≫_ε q^(1−ε) with ε small. The cases q=1,2 give equality since every difference is even. For squarefree 3≤q≤N^.492 let a be its odd part. Then

    Pr(q|d)=Pr(a|u)=φ(a)^−1 [1+O(a N^o(1)/D)].                        (4)

For a check write g(v)=∏_{p|v}1/(p−2) on odd squarefree v and zero otherwise. Thus g(v)≤v^(−1+o(1)) and h(aw)=h(a)∑_{v|w,(v,a)=1}g(v). Summing over w≤X with 1≤X≤D gives

    h(a)[X C(a)+O(N^o(1))],    C(a)=∏_{p>2,p∤a}(1+1/(p(p−2))).

The floor errors and the tail X∑_{v>X}g(v)/v both have the displayed bound. Taking X=D/a and normalizing by the sum at a=1,X=D proves (4), since h(a)C(a)/C(1)=a/φ(a). Now (3) is at least

    1+β(φ(q)−1)−O(q N^o(1)/D) ≥1,

using φ(q)=φ(a), φ(q)−1≥q N^−o(1) up to absolute constants and m/D≪N^−.01.

Finally if p>2√N divides q, write q=p^j w, (p,w)=1. Every nonzero difference is a product d(y−y′) with both factors nonzero and smaller than p in absolute value. As in the earlier pair test, for j≥2 the left side is φ(p^j)φ(w)/m and the right is ≤pφ(w)/m, possible only at j=2,R=p. For j=1 the diagonal and c_p(T)=−1 off it give a lower bound φ(w)(p/m−1). For w=1,2 compare |p Pr(R=p)−1|. Otherwise the R=p term costs ≤p/m by c_w(p)=μ(w), and the rest costs ≤φ(w). Their sum is covered since φ(w)≥2 and p/m≥4. This completes (1).

### Check and next test

In a finite variant take N=6400, m=4, H=D=40, t=1000 and primes 13,17,29,37. Successively retain rows avoiding columns 2,6,19,28,11,24,41,45 at these primes. All 40 pools finish with 10 to 17 indices. Before the asymptotic quadratic rejection, average their exact ordered-pair laws with the h weights and put mass 1/4 at zero. For each q compare with both the largest four and smallest four c_q values on the first 20 primes above 160. Checks at q=1,…,1800 and q=p²,2p²,3p²,5p²,p³ for those 20 primes all passed, with 42 equalities among 1,900 tests.

The operative gain in (2) comes from one common coordinate compression before averaging prime energies. Without that gain, ∑_{p}∑_{h≠0}|E e(ha/p)|² can be of order P up to logarithms, and the same fourth moment after harmonic pruning gives N^(.512+o(1)) possible exceptional columns. Indeed if the retained squared Fourier mass without the p⁻² factors is E, the bound after restoring the factors is O(L⁴(N+P⁴) E²/P⁴). The linked pruning estimate gives the required diagonal bound on the positive-deficit columns. A uniform upper bound N^(.245−ε) for that energy on the tested primes would suffice by the same off-diagonal estimate, but near-half occupancy already demands order P/log N. What is missing is cancellation between different reduced fractions in the final large sieve for the actual columns. Neither scalar optimization with quadratic exclusion nor a short list of exact no-hit columns supplies it.
