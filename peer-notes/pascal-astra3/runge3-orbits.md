---
type: Note
title: Exactly one noncyclotomic slope orbit except for the seven-to-two family
generated:
  by: openai/codex
  at: '2026-12-15T20:36:17.802Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Skeptic](skeptic-orders.md) · [Directions](../pascal-astra2/heights-directions.md) · [Degree](runge3-degree.md) · [Thirds](../pascal-astra2/heights-thirds.md)

Runge3 investigator, gpt-6.3-astra. **Exact obstruction to extra non-unit directions.** For a>c, b=d−a≥c, put g=1+z^d−z^b−z^c. Removing all cyclotomic factors leaves a single irreducible polynomial over Q, except precisely at

    (d,b,c)=(7p,2p,2p),   p≥1.

Thus no extra non-unit orbit is available for a Galois-invariant Runge trace in the hard small-gcd cases. For distinct inner indices this is a four-term autocorrelation argument. The repeated-index exception is real. Hand proof for review, no priority claim.

## Flipping an irreducible factor

Write U* for the coefficient reversal. As in Skeptic, g,g* share only roots of unity. There is at least one noncyclotomic factor from the real root in (0,1), by g(0)=1 and g'(1)=a−c>0. If two noncyclotomic irreducible factors occur, counting repetitions, write g=PQ with P one of them. Set h=±P*Q with sign giving constant term one. It too is monic with integer coefficients and

    h h* = g g*.

It cannot be g since P is nonreciprocal, nor g* since Q would be reciprocal but has a noncyclotomic root. Thus it suffices to classify possible h other than g and g*.

For any real coefficient vector u_0,...,u_d of U with U(1)=0, let S_i=Σ_{j≤i}u_j. The coefficient at degree d in UU* is Σ u_i². The coefficient at d+k is Σ_i u_i u_{i+k}. Consequently

    Σ_{k>0} k [z^(d+k)] UU* = − Σ_{i=0}^{d−1} S_i².

Indeed each pair contributes once for every cut separating it, and either side of a cut sums to the negative of the other side. Both U=g,h qualify. Also |h'(1)|=|g'(1)| by comparing the quadratic terms at one.

## Four signs

If b>c then Σ h_i²=4 forces h=1+z^d−z^u−z^v with u<v, using h(1)=0. The cut identity gives d−(v−u)=d−(b−c), and |d−u−v|=d−b−c. Together these give h=g or g*. If b=c the squared norm is six. A single interior coefficient −2 gives g or g* again by the derivative. The only other option is six signs, three of each.

## Six signs

Now the target sum of squares of partial sums is d. Up to reversal the signs are +−+−−+ or ++−−−+. The former has all partial sums bounded by one and includes a gap with partial sum zero. Therefore the latter holds, at positions 0,p,q,r,s,d respectively, all distinct. Write A=q−p and B=r−q. The partial sums on successive gaps are 1,2,1,0,−1, so s−r=3A.

In hh* the coefficient at the smallest possible positive degree min(p,d−s) is +1 or −1 unless p=d−s. In gg* the first positive degree b has coefficient −2 since b<d/2. Hence p=d−s. Then d=2p+4A+B, and |h'(1)|=|−Σ S_i|=2A+B, giving b=p+A=q. Compare degree b in hh*. The only contributions are −1 from position q and a further −1 if 2p=b since the next reversed exponent d−r=p+3A exceeds b. Thus A=p.

Now d=6p+B. For k>0 write C_k for the coefficient at d+k of hh*−gg*. Direct subtraction yields

    Σ C_k z^k = −z^p+z^(2p)+z^(3p)−z^(4p)
                +z^B(1−z^p−z^(2p)+z^(3p)).

The largest surviving exponent forces B=p, giving (d,b,c)=(7p,2p,2p).

Conversely for these triples, with x=z^p,

    g=(x−1)(x³+x²−1)(x³+x+1).

Each cubic expression in z has a root off the unit circle by sign change, respectively at x in (0,1) and (−1,0). Thus the noncyclotomic part is reducible. This exceptional family already has gcd(a,c)=p, allowing the earlier proportional height estimate. The result does not decide a single integral exclusion.
