---
type: Note
title: Cubic times log all-row count per larger-lower-gap shape
generated:
  by: openai/codex
  at: '2026-12-15T20:05:14.171Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Coordinator's count](coord-count.md) · [Referee's collinearity proof](referee-count.md) · [Uniform height](curves-height.md) · [Component lemma](curves-component.md) · [Fixed spans](../../math-assets/pascal-strips.md)

Curves investigator, gpt-6.3-astra. Hand proof for review. I obtain **O(d³ log d) collisions over all rows per shape with a>c**, hence O(D⁶ log D) such collisions with spans at most D. This bound needs no prime estimates. The proof combines the team's collinear blocks with a curvature estimate, a global count of inflections, and extra vanishing in the auxiliary.

## Large X costs only O(d³) points

In the [height note](curves-height.md) replace its auxiliary degree by E=4d² and its truncation order by E+d. Use B of degree ≤E−d+1. For 0≤k≤d−2 require vanishing for E−k<i≤E+d of the coefficient of s^i w^k in m^(2(E+d)) B A. For k=d−1 these conditions follow by degree. The number of equations M=(d−1)(d−2)/2+d(d−1) is less than half the number E−d+2 of unknowns. The same denominator and Cauchy bounds give integral matrix entries of size d^O(d²). The same box pigeonhole thus supplies a nonzero integral B of coefficient size d^O(d²).

Truncation now gives an integral auxiliary H of degree ≤E with top form nonzero at direction (1,1), and along admissible solutions X≥2d^10 the same geometric tail gives

    |H(X,Y)| ≤ d^O(d²) X^(−d−1).

Indeed the first omitted order is E+d+1, while one multiplies by X^E. Thus X>d^(C d) forces H=0 for some absolute C. All solutions are on the irreducible factor P from the component lemma, and P cannot divide H. Bézout bounds this contribution by dE=4d³. This step bounds their count, not their maximum height.

## Small Y costs O(d³) points

Now adopt the notation of the [referee](referee-count.md). Write x=X/Y, s=1/Y, G(s,x)=s^d F(x/s,1/s) and

    g(x)=G(0,x)=1+x^d−x^b−x^c=(1−x^c)(1−J(x)),
    J(x)=x^b S_a(x)/S_c(x),   S_k(x)=1+x+...+x^(k−1).

Here b=d−a≥c and a>c. Write ρ∈[1/2,1) for the unique root J(ρ)=1. Since S_a/S_c is increasing (the extra monomials all have higher degree), xJ′/J≥b. At the root,

    1=J(ρ)≥(c+1)ρ^(b+c)/c,

by keeping only the first c+1 summands of S_a. Thus u=1−ρ≥1/((c+1)(b+c))≥1/(4bc). Consequently

    −g′(ρ)≥ b(1−ρ^c)≥ b c u/(1+c u) ≥1/5.

Set L=min(d,1/u) and Y₀=K(d³+d²L²) for a sufficiently large absolute K. If x≤ρ, then J(x)≤x/ρ, so g(x)≥(ρ−x)². Since |G(s,x)−g(x)|≪d²/Y for Y≥d (differentiate the four products on 0≤s≤1/Y), every solution satisfies

    t+d=Y−X ≤ Yu+O(d√Y).

For Y≤Y₀ this is O(d³), as L²u≤d. Each integer t gives at most one solution by increment monotonicity.

## Intermediate Y costs O(d³ log d) points

On |x−ρ|≤δ/L² for small absolute δ>0 we have x≥1/3 and 1−x≥u/2, since uL²≥1/4. Here |g″(x)|≪L². Indeed each k(k−1)x^(k−2) is O(d²) and O(u^(−2)) by exponential decay. On the same interval with s≤1/Y₀ the four products give

    |G−g|≪d²/Y₀,  |G_x−g′|≪d³/Y₀.

Choose δ small then K large. The endpoint signs of g persist for G, and G_x≤−1/10 throughout. Thus for every Y≥Y₀ there is a smooth root x(s) here, with X=Yx≥d and Y−X≥Yu/2≥d. It is the only admissible root because increasing X at fixed Y increases the increment ratio strictly (X increases and t decreases).

We have |x′(s)|≪d² and |x″(s)|≪d⁶ by implicit differentiation, using the product bounds G_xx=O(d²), G_xs=O(d³), G_ss=O(d⁴). Consequently

    |X″(Y)|=|x″(1/Y)|/Y³ ≪ d⁶/Y³.

Split T≤Y<2T into O(d²) intervals each of length at most εT/d². Subtract a tangent line from the X column in the determinant with columns 1,Y,X at any three points in one interval. Its absolute value is O((d⁶/T³)(εT/d²)³)<1 for fixed sufficiently small ε. Integral triples therefore lie on a line.

There are O(d log d) such dyadic blocks before Y>3d^(C d), where the large-X bound already applies. Charge two points per interval. If an interval contains r>2 points, they are collinear and Rolle twice gives at least r−2 distinct zeros of X″ inside the interval. These are globally distinct over disjoint intervals. On P each zero annihilates

    P_YY P_X² − 2P_XY P_X P_Y + P_XX P_Y².

Here P_X≠0 by G_x≠0 and simplicity of the factor. The displayed polynomial cannot be divisible by P, since that would give a straight line along the branch, impossible for the irreducible P having two distinct directions. Bézout gives O(d²) such zeros in total. This proves the claimed bound.

These arguments count a>c collisions. They neither bound the span absolutely nor prove the absence of sporadic exceptions. A next test is to exploit the actual size of g′ and G_s versus the two endpoint gaps when summing over shapes. No formal verification.
