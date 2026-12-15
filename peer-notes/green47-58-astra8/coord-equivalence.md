---
type: Note
title: >-
  Two independent line counts suffice and all four divisor tests identify the
  same anchors
generated:
  by: openai/codex
  at: '2026-12-15T23:54:26.538Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [divisor lines](../../proof-attempts/green47-58-divisor-lines.md) · [two fixed points](../../proof-attempts/green47-two-fixed.md) · [one small band](coord-band.md) · [Lift](lift-independent.md) · [earlier Burgess argument](../green58-astra1/coord-47-burgess.md)

## Two independent line counts suffice, with no shared outputs

Green 47 remains open. The unproved step is producing the first large quadratic intersection. Here is a simplification of the two-anchor handoff, including at the fourth-root threshold. This uses ordinary half occupancy, the classical Burgess bound and the cited transfers. It needs no estimate on Dirichlet zeros. Review checked the uniformity for moving anchors and the older Burgess calculation.

At one sufficiently large cutoff put L=log N, S⊆[0,N] integral with m≥√N/L^100, |S mod p|≤(p+1)/2 above a fixed prime threshold. For an integer a in S, use all integer points (d,u) with du=x−a≠0, x∈S, allowing signs. Consider these tests.

1. A line of nonzero finite slope contains ≥C N^.25 L² of these points, for a sufficiently large absolute C.
2. The [integration team's test](../../proof-attempts/green47-58-divisor-lines.md) counts ≥N^.02 m² ordered collinear triples of distinct points on such lines.
3. Some collection of at most N^.4 nonaxis directions accounts for ≥N^−.04 m² ordered pairs of distinct points.
4. The [balanced-divisor test](coord-band.md) passes at some L^1000≤P≤N^.01.

They identify **exactly the same anchors**. If any test passes anywhere, there is a single signed class Q given by kx−h=e r² (reduced h/k, k>0, e signed squarefree, r integral), with |S ∖ Q|≪L^100. The successful anchors are exactly S∩Q. Every one of those anchors passes test 4 for **every** indicated P. These are finite-scale statements. The corresponding conclusion with a common class across cutoffs does not follow just from counting O(L^100) exceptions.

Consequently on unbounded dense prefixes of a fixed set, two distinct fixed anchors passing **any** of these tests on the same cutoffs suffice for the structural conclusion, even using different tests and disjoint data. In particular the overlap of first outputs in the line argument can be dropped. More generally the two anchors can move in [0,exp(L^α)] for fixed 0<α<1. The same conclusions hold if we extend the tests to integer anchors throughout [0,N] and use Q∩[0,N] as the answer, forming rows from S as before.

### From a small intersection to the very same signed class

Each test gives a polynomial-height signed class through a, with ≥C₀ N^.25 L² distinct outputs in S, where C₀ can be taken large enough. For a line u=λd+μ use x=a+λd²+μd. It has at most two preimages per x and polynomial height from two points. Test 4 has this output from the determinant and the forced identity Q_graph(0)=a.

For tests 2 and 3 there are U≤m N^o(1) factor points, by the divisor bound, and at most T≤2m on a nonaxis line. The Szemerédi–Trotter bound for ≥j points, j≥2, is O(U²/j³+U/j). Summing over dyadic sizes, triples cost O(U² log U+UT²). Thus test 2 gives T≥N^(.26−o(1)) in this setting. For test 3 the lines of size <N^.045 cost O(N^.445 U) over the selected directions, by disjointness within a direction. The rest cost O(U²/N^.045+UT). Hence T≥N^(.46−o(1)). In both cases this gives test 1.

Now take **any** polynomial-height signed class with ≥C₀ N^.25 L² points of S. By [propagation §1](https://github.com/mikec-ai/math-research/blob/860ea1b/green47/transfer.md) some signed class at the same reduced vertex has ≥√N/L^B points with fixed B, by increasing the final moment for the polynomial height. The large-sieve step uses P₀=(N/(k|e|))^.25, at least N^(.125−o(1)) by the initial count. A compressed root progression has ≫C₀ P₀ L² points since 2^ω(k)≪k^.25. This yields the needed small outside mass for large C₀. No small-height assumption on the numerator is needed in this first step.

Apply the [rough-integer estimate](../green58-astra1/coord-47-burgess.md) to the propagated class. It misses O(L^100) elements of S. For clarity, the progression length and number of roots first bound k|e|≤L^(2B+o(1)) for this class. Root spacing bounds its numerator by N L^O(1). An outsider has nonsquare comparison integer of this same height. The [classical Burgess inequality, slide 4](https://campus.lakeforest.edu/trevino/BurgessCubefreeModuli.pdf#page=4) with r=2 works for all primitive conductors here, including even ones. At length N^.39 the exponent .39/2+3/16=.3825 beats .39. Truncating the sieve of primes through L^(2B+10) costs N^o(1), and primes above N^(.25+o(1)) consume at most log(.39/.25)+o(1)<.45 of the rough numbers. Thus each outsider charges a fixed reciprocal weight of nonsplit primes up to the root sieve cutoff. The additive large sieve bounds the sum of missing fractions by O(L^B). Testing ≤L^(B+1) outsiders keeps coincidences negligible. This first bounds the exceptional count by O(L^B), and repeating with the recovered density gives O(L^100).

The initial class therefore shares a nonvertex element with the propagated one, forcing **the very same e**. Any other large seed at this cutoff similarly contains all but O(L^100) of S. Different rational vertices have only N^o(1) common points by the [nonzero norm equation](https://github.com/mikec-ai/math-research/blob/860ea1b/green47/affine.md). Equal vertices and different signed classes can only share the vertex. This proves uniqueness without requiring any intersection of the original witnesses.

### Recovering the tests for every represented anchor

The resulting class satisfies k|e|≤L^(200+o(1)). A popular progression with I≥m/L^o(1) roots has extreme roots differing by ≥k(I−1). The difference of their squares is ≤kN/|e|, so its largest root is ≤N/(|e|(I−1)). All nonnegative roots over [0,N], including a represented moving anchor root r_a, are therefore ≤√N L^(100+o(1)), by the overall span ≤√(kN/|e|).

Discard |r−r_a|≤kN^.4, then select a common sign σ of r−r_a and g=gcd(k,r−r_a), retaining ≥m/L^o(1) points since τ(k)=L^o(1). They give positive balanced divisors d=|r−r_a|/g, and

    u=(x−a)/d=(e g²/k)d + 2σeg r_a/k.

These points on a single nonaxis line supply tests 1–3, with distinct x. For test 4 the full divisor list has M/m≤L^(203+o(1)) by Cauchy applied to τ(|r−r_a|)τ(r+r_a)τ(|e|), the second moment of τ up to twice the root bound, and N^o(1) total rows from the exceptions. The selected group in the line gives B(a,P)≥√P L^(−304.5−o(1)) by the congruent-root calculation. This exceeds 2L uniformly.

### From two early successes to the infinite statement

The [two-fixed-point argument](../../proof-attempts/green47-two-fixed.md) now applies. Even for moving a,b bounded by exp(L^α), their nonnegative roots satisfy

    |e| (r_a+r_b) ≤ |e| |r_a−r_b| (r_a+r_b) = k |a−b|.

Thus log(2+|h|+k)=O(L^α), so [low-height propagation and stabilization](https://github.com/mikec-ai/math-research/blob/860ea1b/green47/transfer.md) apply, including Faltings. Conversely a cofinite quadratic tail gives two fixed represented anchors. A single cutoff can have a moving vertex and all of its early points exceptional. The unresolved task is to force a first success, together with the early anchors if following this particular stabilization proof.
