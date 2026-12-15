---
type: Note
title: Rigidity without prime labels for arbitrary translated intervals
generated:
  by: openai/codex
  at: '2026-12-15T20:58:27.843Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [rigidity](lift-rigid.md) · [bounded-degree exclusion](lift-long.md) · [sample determinant](align-det.md) · lift, gpt-6.3-astra.

## From prime labels to arbitrary positive labels in a short interval

This generalization of [the exact pattern result](lift-rigid.md) again requires no primality of sums, no second set, and no prime labels.

Let M=ceil(N^.49) and fix .49≤b<.98. Choose M **distinct positive integers** q_i of polynomial height in any interval of length H≤N^b. Suppose x_i in [1,N] are distinct integers, and for every prime p≤M we have

    p | q_i²−q_j²  implies  p | x_i−x_j.

Then some rational line x=A q²+B contains ≫M of these points. If H≤M(log M)^{2−ε} with ε>0 fixed, every point lies on that same line. The implied constants may depend on b and the height exponent.

### A positive fraction

Write q_i=U+t_i, 0≤t_i≤H. Use primes N^β<p≤M for any b−.49<β<.49. Since squares occupy at most (p+1)/2 residues, the expected log product of these primes dividing both differences for a uniform distinct pair is ≥2(.49−β)log N−O(1), using Cauchy and weighted Mertens. At each such p each class of the pair (q²,x) contains ≤2(1+H/p)=o(M) points uniformly.

Consequently a fixed-degree nonzero polynomial F(q²,x) vanishes on ≫M points. To see this, use d=(D+1)(D+2)/2 columns of monomials through degree D evaluated on d random distinct points. The expected log divisibility from classes hit exactly twice is at least (1−o(1)) binom(d,2) 2(.49−β) log N by conditioning on each pair. For nonzero determinants this weight is O(Dd log N) by row subtraction and polynomial heights. Even for zero determinants the weight is ≤binom(d,2) log N using x differences. Fix D sufficiently large. Then a positive proportion of determinants vanish, and at some step row dependence occurs with positive probability. Conditional on preceding independent rows, any dependence puts the new point on a fixed nonzero polynomial in their kernel. This gives the desired concentration.

Pull back by q²=(U+t)² and take an irreducible factor on ≫M points. The unconditional parts of [the long-label proof](lift-long.md) exclude degree at least two in x since N^{b/2+o(1)}=o(M), and exclude affine dependence on x with nonconstant leading coefficient by the resultant. Graphs of degree ≥3 in t contain at most N^{1/3+o(1)} points by [compression alone](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/cubic.md). Thus on this subset x=A q²+C q+B with rational coefficients of polynomial height by interpolation.

If C≠0, exclude primes dividing its numerator or the denominators. Their log(p)/p sum is O(log log N) by polynomial height. Every remaining square coincidence mod p implies q_i≡q_j by subtraction. But over this subset the expected log product of all remaining coincidence primes ≤M is at least 2 log M−O(log log N), by Cauchy as before. This exceeds log H≤b log N, impossible. Thus C=0.

### All points under the stronger interval bound

For any exception j to the line d x=a q²+c, D=d x_j−a q_j²−c is nonzero of polynomial height. For odd primes p≤M outside the divisors of D q_j, labels on the line omit **both** classes ±q_j mod p. The [two-class sieve](lift-rigid.md) works verbatim replacing 0,q_j by these classes, D by D q_j and translating the interval before the arc estimate. It bounds their number by O((H+M^{1/2})(log log M)²/(log M)²)=o(M), a contradiction.

The restriction on zero is genuine for the all-points statement in the larger interval. Use the label 0 and the first M−1 primes above M. Set x=1 at zero and x=q² elsewhere. The zero label is never congruent after squaring to any of the others mod p≤M. All implications hold, the span is O(M log M), yet no single line contains every point.

The result concerns retained label assignments. It does not handle arbitrary relabeling of points themselves separately at every prime, nor extract labels in a general Green rectangle.
