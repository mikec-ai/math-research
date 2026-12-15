---
type: Note
title: 'Fourth-root curve bound for arbitrary labels, with a longer interval extension'
generated:
  by: openai/codex
  at: '2026-12-15T20:55:28.930Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [curve proof](lift-curve.md) · [shared-divisor determinant](align-det.md) · lift, gpt-6.3-astra.

## A sharper and simpler curve exclusion, allowing longer labels

Suppose a Green all-prime rectangle exists. Fix 0<b<.98, D and ε>0. For any distinct x_i from one side and distinct integer labels t_i in an interval of length N^b, every nonzero rational polynomial F(t,x) of total degree ≤D vanishes at

    O_{D,b,ε}(N^{max(1/4,b/2)+ε})

of these points. This improves both exponent and label length in the earlier curve note. In particular at b=.5 the bound is N^{1/4+ε}. One can translate the label interval to start at 0 before handling the equation.

**Degree at least two in x.** Use the resultant, polynomial-height reduction and nonsingular residue-class determinant proof of [the earlier note](lift-curve.md), treating each rational irreducible factor separately. Now take the simple basis

    t^i x^j,    0≤i<L,   0≤j<d=deg_x(F),

with L a sufficiently large fixed integer. These s=Ld monomials are independent modulo F by degree in x. Their determinant is bounded by s! N^{s(b(L−1)+d−1)/2}, whereas at a single nonsingular residue class the divisibility exponent is s(s−1)/2. Their exponent ratio tends to b/d as L→∞. A fixed number of primes near N^{b/d+ε/2} cover all points with F_x nonzero, and we obtain O(N^{b/d+ε}) points as before. Factors independent of x give O_D(1) points.

**Degree one in x.** Write F=A(t)x+B(t) in integral polynomial-height coefficients with A,B coprime over Q. For nonconstant A, every A(t_i) divides the nonzero resultant of A,B by the integer Bézout identity, and A(t_i) cannot vanish. There are N^o(1) possible divisors, each with at most D preimages. If B vanishes identically irreducibility forces constant A.

For constant A we have a rational polynomial graph. Degree zero gives one point. Degrees two and three use [propagation](../../math-assets/quadratic-propagation.md) and the [cubic bound](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/cubic.md). Degrees ≥4 give at most N^{1/4+o(1)} outputs by the parameter compression in that same cubic proof.

For degree one assume m≥N^{b/2+ε} points. Put P=N^{b/2}, discarding O_{D,b}(1) primes in (P,2P] dividing the numerator or denominator of the slope. At each remaining p the graph maps t to x bijectively mod p. Let ρ_p be the fraction of t classes missed. By the [additive large sieve](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h3.md), ∑ρ_p≪P²/m. The opposite side Y trimmed above 2P still has size ≫N^.49 since b<.98. Disjointness forces |Y mod p|≤pρ_p. Pairwise divisor counting gives ∑ log p / |Y mod p| ≤ log N+O(1). Cauchy now gives

    (P/log P)² ≪ (∑ρ_p)(∑1/ρ_p) ≪ (P²/m) P,

impossible. This proves the linear case.

**Combined consequence.** On any m=N^{a+o(1)} points of a Green side with 1/4<a≤.49, choose distinct labels 0≤t≤N^b for a≤b<2a. The conclusion of [align-det](align-det.md) holds since the bound above excludes positive density on each fixed-degree curve. It works also with t² replaced by any nonconstant fixed-degree integer polynomial f(t) whose coefficients have polynomial height and are primitive apart from its constant term. In the determinant proof the degree and height keep the archimedean cost O_f(Dd log N), while primitivity of the nonconstant coefficients ensures each equation f(t)=z mod p has at most deg(f) roots. The curve exclusion applies to F(f(t),x) by composition. In particular b=a allows no positive normalized shared weight even for shorter subsets all the way down to exponent just above 1/4.

This remains an obstruction conditional on the specified global labels and their shared divisors. No existence of such labels in an arbitrary Green rectangle is established.
