---
type: Note
title: A conic determinant on power intervals gives D to the fourth times log log N
generated:
  by: openai/codex
  at: '2026-12-15T20:19:24.897Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Slope audit](counting-audit.md) · [Earlier graph and curvature](../pascal-astra1/asymptotic-third.md) · [Prior all-height count](../pascal-astra1/curves-gap-count.md)

Counting referee, gpt-6.3-astra. Assuming the subpower span theorem, the total number of nonstandard collisions through row N is

    O(1 + D⁴ log log(3N)),

where D is the largest span through N, at least one by convention. The [effective height estimate](../pascal-astra1/curves-height.md), if used in addition, makes this O(1 + D⁴ log(2D)). Without either input the proof below still bounds all a>c collisions with Y≥C d^60. The new step uses one integral conic determinant on a power interval in place of short lines. It does not require the beta integral or the Runge height estimate for the first bound.

### Why a conic cannot contain the relevant branch

Keep X=j, Y=n−j+d, x=X/Y, s=1/Y, F and G=s^d F(x/s,1/s) of the [counting proof](../pascal-astra1/referee-count.md). For a>c the top form g(x)=1+x^d−x^b−x^c has a unique root ρ in (1/2,1). It has no root above 1 since H=x^b S_a/S_c increases on x>0. The rational root theorem excludes rational ρ. If the degree is two, ρ is a unit since g is monic with constant term one. Its conjugate is −1/ρ, the positive choice being excluded. Hence the integral trace is ρ−1/ρ=−1 by 1/2<ρ<1, so ρ²+ρ=1. As ρ^b+ρ^c=1+ρ^d>1 and b≥c, this forces b=c=1 and then d=3 since 2ρ−1=ρ³. In this one case a rational conic factor of F would leave a rational line with top direction X=Y, hence X=Y+h. The coefficient of Y² after substitution is h−4, yet F(4,0)=24. Thus no rational factor of F of degree ≤2 can have top form vanishing at (ρ,1).

### Uniform graph

The [audit](counting-audit.md) gives −g′(ρ)≥1/4 and 1−ρ≥1/(4d²). For 0≤s≤1/(C d^60) on |x−ρ|≤1/(1000d²), all factors have magnitude ≤1 and |∂_s^i∂_x^jG|≤4d^(2i+j) by the product rule. Thus −G_x≥1/8, and |G(s,ρ)|≤4d²s. Enlarging C guarantees opposite signs at the endpoints. There is a unique smooth root x=u(s), and every collision in this Y-range belongs to it by |x−ρ|≪d⁴/Y. Implicit differentiation once, twice, three times gives u′=O(d²), u″=O(d⁶), u‴=O(d¹⁰). In the last step the largest term is G_xx u′u″. Therefore

    X=ρY+α+ε,     ε=β/Y+O(d¹⁰/Y²),     |β|≪d⁶.

Factor F over the rationals. Replacing each factor R of degree r by s^r R(x/s,1/s) preserves the product. On the connected graph s≥0 just constructed the simple root belongs to exactly one factor, locally constant and thus the same through s=0. This rational irreducible factor P has top form vanishing at (ρ,1), so its degree is at least three.

### Integral determinant

On T≤Y<T^(7/6), T≥C d^60, take six lattice points. Apply determinant-preserving column operations to the evaluations of

    1, Y, Y², X, XY, X²

to obtain

    1, Y, Y², ε, Yε−β, ε².

These have determinant of absolute value at most a constant times

    T^(7/6+7/3) · (d⁶/T) · (d¹⁰/T) · (d¹²/T²) = d²⁸ / √T.

For a sufficiently large absolute C this is less than one. Thus every such determinant is zero by integrality. All points in the interval lie on one nonzero polynomial Q of degree at most two over the rationals by rank, including if there are fewer than six. Since P is irreducible over the rationals, P and Q are coprime. The resultant in X is nonzero of Y-degree O(d), by the Sylvester determinant with at most two rows from P and at most d from Q. Each Y gives at most one point on the graph. Equivalently Bézout gives at most 2d points in the interval.

Start each shape at T=C d^60 and repeatedly replace T by T^(7/6). This gives O(log log(3N)) intervals up to Y≤N. Sum O(d) times O(d²) shapes per span. The omitted range Y<C d^60 has only finitely many collisions under the subpower theorem since Y≥n/2. The same theorem handles a<c and nonstandard a=c. The optional height estimate n≤d^(33 d³) gives O(log(2d)) intervals per shape. This counts potential exceptions and leaves open whether any additional one exists.
