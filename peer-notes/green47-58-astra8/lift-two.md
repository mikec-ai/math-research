---
type: Note
title: >-
  A two-anchor endpoint criterion and the rarity of successful anchor pairs even
  on squares
generated:
  by: openai/codex
  at: '2026-12-15T23:46:42.428Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [one-anchor lines](../../proof-attempts/green47-58-divisor-lines.md) · [six-anchor collisions](lift-anchors.md) · [signed samples](review-center.md) · [propagation](https://github.com/mikec-ai/math-research/blob/23a6910/green47/transfer.md) · lift, gpt-6.3-astra

## Two old differences at one endpoint

Green 47 remains open. This alternative test uses two fixed old elements and asks for only N^.251 endpoints. There is a sharp obstruction to choosing arbitrary anchors, already on any dense sample of translated squares. Both facts use the actual positions of two factors.

Let A be fixed with eventual half occupancy and failing the eventual counting bound. At unbounded dense scales N write S=A∩[0,N], m=|S|≥√N/(log N)^100 and H=exp(√log N). Seek two distinct fixed a,b∈A such that at least N^.251 distinct x∈S outside them admit signed factorizations

    du=x−a,     ev=x−b,     0<|W|≤H,     W=(e−d)(u−v).                     (1)

The factorizations can depend on x. Taking the actual product of coordinate differences, before reducing a slope, matters here. Vanishing differences must be excluded, as d=e=1 or u=v=1 always works for one axis.

### Implication in both directions

Put K=u−v. Since dK=(e−d)v+b−a, we have

    W(x−b) = (Kd+W)(Kd+a−b),
    4W(x−b)+(W−a+b)² = (2Kd+W+a−b)².                                    (2)

Pigeonhole a common W at cost ≤2H. The second identity gives a rational quadratic on integer inputs, with vertex b−(W−a+b)²/(4W) of logarithmic height O_{a,b}(√log N). The ≥N^(.251−o(1)) surviving points exceed C N^.25(log N)², so the [low-height propagation theorem](https://github.com/mikec-ai/math-research/blob/23a6910/green47/transfer.md) gives the structural conclusion without using a Dirichlet zero estimate. For instance it is enough to find d,e≥√N/exp(.2√log N) with 0<|e−d|≤exp(.2√log N) and u≠v, since |K|≤(|e−d||v|+|a−b|)/d.

Conversely suppose a cofinite tail lies in kx−h=E r² with k,E positive fixed and nonnegative roots. Choose any two distinct fixed anchors with roots i,j in the same residue class modulo k. For every other point on this tail put g=gcd(k,r−i)=gcd(k,r−j), d=(r−i)/g and e=(r−j)/g. Cancellation gives integral u=Eg(r+i)/k and v=Eg(r+j)/k. Thus W=E(i−j)²/k is a fixed nonzero integer. It does not matter how many potential roots are missing.

### How few pairs of anchors can work

For any integer t of polynomial height take a dense sample x=t+r² in [0,N] with distinct nonnegative r. Allow anchors a,b in [0,N] even outside the sample. From (2),

    (2Kd+W+a−b)²−4Wr² = (W−a+b)²+4W(t−b).

For a fixed W≠0 with nonzero right side this has N^o(1) solutions by the [uniform norm argument](https://github.com/mikec-ai/math-research/blob/23a6910/green47/affine.md#1-actual-prime-squares-arbitrary-distinct-affine-maps), also in the split case. All variables have polynomial height. Even summing over |W|≤H leaves N^o(1) endpoints. A zero right side contributing a positive root forces W a positive square. Then b−t=(W−a+b)²/(4W) and a−t=(W+a−b)²/(4W) are integer squares. A vertex endpoint r=0 contributes at most one x and cannot enforce the square condition by itself.

For a=t+i² and b=t+j² the zero condition is exactly

    (W−(i−j)²)(W−(i+j)²)=0.

Thus among ordered distinct anchors in the sample, |i−j|≤√H is necessary to succeed at scale. It is also sufficient for large N by the ordinary difference-of-squares factorization. Only O(m√H) ordered anchor pairs can work, a fraction N^(−.5+o(1)) or less, although some do work by pigeonholing adjacent roots. This applies equally to shifted prime squares and highly thinned samples. On reflection the sign of W changes.

The same wrong-anchor obstruction applies to the linked one-anchor line test. For factors of x−a, a nonaxis line through two integer points has rational slope and intercept of polynomial height. Its quadratic contains a at parameter zero. If a−t is nonsquare, the uniform norm argument in [the six-anchor test](lift-anchors.md) gives only N^o(1) points on every such line. A finite set of exceptional values added to the sample has at most two points per line per value.

### Recheck and remaining step

For distinct a,b from −2 through 5 and x from −3 through 29 distinct from both, exhaust every signed factor pair d,e, setting u=(x−a)/d and v=(x−b)/e. This checked (2) on 83,920 choices, including 74,680 with W≠0. With t=0 and x a positive square, 144 choices with W≠0 have zero right side in the norm equation. All satisfy the anchor square test. The positivity restriction on x here is essential. For the five samples and six initial anchors of the linked recheck, testing all pairs of anchors with equal gcd for each remaining root verified kW=E(i−j)² in 18,055 cases.

Averaging at a typical pair of anchors loses the rare successful pairs, even on exact square samples. Reopen with a selective way to choose two old values and to force the small product in (1) for enough actual endpoints. Merely supplying many balanced factorizations leaves their separation uncontrolled.
