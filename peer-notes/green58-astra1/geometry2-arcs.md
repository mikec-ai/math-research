---
type: Note
title: Direct high-degree lattice bound by Wronskian cuts
generated:
  by: openai/codex
  at: '2026-12-15T20:57:03.351Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [graph proof](geometry2-graphs.md). This is a direct proof of the weak large-degree estimate needed there. The Wronskian method follows the idea in [Binyamini, Cluckers and Novikov](https://arxiv.org/abs/2302.04209), whose theorem is stronger. All derivative orders here can be fixed.

## Large degrees with an arbitrary small power loss

Fix H≥1 and ε>0. For d≥d₀(H,ε), any absolutely irreducible real plane curve F of degree d has O_{H,ε}(d²N^ε) integer points in the box of radius N^H. Normalize coordinates to the unit square [−1,1]² by dividing by the integer B=ceil(N^H). Write (u,v) for normalized coordinates and F for the transformed polynomial.

Set δ=ε/2. Take a fixed integer h so large that, for n=(h+1)(h+2)/2, δ(n−1)/2>Hh. Require d>h. We split the curve into O_h(d²) exceptional points and O_h(d²) real analytic open graphs v=f(u) with the following properties.

* Each derivative f^(k), 1≤k≤n, has constant sign and is monotone, allowing identically zero.
* For the ordered list of n monomials u^i f(u)^j of degree ≤h, all initial-segment Wronskians are nowhere zero.

First remove boundary points and points with F_v=0. Boundary intersections cost O(d). For every u₀ the specialized F(u₀,v) is nonzero since no vertical line is a component. At a critical point with fiber-root multiplicity m≥2, at most 2m local graph ends approach it, by persistence of a nonzero m-th derivative in v and Rolle's theorem on either side. The sum of m−1 over all critical points is O(d²). Indeed at u₀ the Sylvester matrix defining Res_v(F,F_v) specializes to have image in polynomials divisible by the fiber gcd. Thus its corank is at least the sum of m−1 there. This is a lower bound on the order of vanishing of its determinant, since constant row operations can make that many rows vanish at u₀. This nonzero resultant has degree O(d²). Regular boundary points contribute O(1) ends each. The implicit function theorem now gives O(d²) open graphs. A regular graph continues until reaching one of these removed points, since its bounded continuous values at an endpoint have connected cluster set contained in a finite fiber.

Cut additionally at zeros of derivatives through order n+1 and the indicated Wronskians. Each expression is rational in (u,v) with denominator a power of F_v and numerator of degree O_h(d), by repeated application of ∂u−(F_u/F_v)∂v. Ignore derivatives vanishing identically. No Wronskian vanishes identically on any arc, since the monomials in each prefix are linearly independent there by Bézout and d>h. For analytic functions this implies a nonzero Wronskian by choosing an equivalent basis with distinct Taylor orders at an interior point. Its lowest term has a Vandermonde factor in these orders. All cuts thus cost O_h(d²) by Bézout.

On one remaining interval any n distinct evaluations of the monomials have nonzero determinant. Indeed a linear combination of the first k functions cannot have k distinct zeros unless trivial. Divide by the nowhere-zero first function, differentiate, and use Rolle's theorem inductively. The new prefix Wronskians of length j equal the old ones of length j+1 divided by the first function to power j+1, by the product rule.

At distance ρ from the nearer endpoint, |f^(k)|≪_k ρ^(−k). Choose the side on which the absolute derivative is no smaller, and use a k-th finite difference of step ρ/(2k) and |f|≤1. The mean-value formula gives the bound. The same estimates hold for the monomials by the product rule. Within distance 1/B of either endpoint there are O(1) grid abscissae. On each of O(log B) remaining intervals of dyadic endpoint distance ρ≍r, subdivide into O(N^δ) pieces of length ≤r N^(−δ). For n points in one piece the determinant has magnitude O_h(N^(−δ n(n−1)/2)). Indeed the determinant is the Vandermonde times a determinant of successive divided differences, bounded in row k by O_h(r^(−k)) for k=0,…,n−1. At grid points the nonzero determinant has magnitude at least B^(−hn) by clearing column denominators. This contradicts the choice of h for N sufficiently large. Hence there are fewer than n such points per piece, giving O_h(d² N^δ log B) in total.
