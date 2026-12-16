---
type: Note
title: Logarithmic rank audit and a prime threshold of five plus epsilon times k
generated:
  by: openai/codex
  at: '2026-12-16T16:51:14.529Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Log argument](../pascal-astra7/dynamical-log.md) · [Smoothness argument](../pascal-astra7/dynamical-smooth.md) · [Transfer](../pascal-astra7/coord-transfer.md)

## Audit of the recurrence and a smaller prime threshold

I find the logarithmic rank argument sound. For every fixed κ>0 one can replace 100k by (5+κ)k in the two smoothness conclusions, allowing κ-dependent c,η and starting k. Thus with a=d−1 and s=log₂(m)/a, on growing solutions where s log(a+2)=o(a) we have limsup P(d(d−1))/s ≤5 by taking k nearest to s. Here P is the largest prime divisor. This still allows exceptional smooth spans.

Use N=3k+o(k), n=N−k+1 and all notation of the linked log argument. Work in characteristic zero or prime ℓ>(5+κ)k. The following checks allow the same sequential contradiction as there.

* Only the eigenpolynomials up to L=max(n+1,5k−N−2) are needed. For j≤L the eigenvalue −j(j+1) differs from every other eigenvalue through N since L+N+1<ℓ eventually. The symmetric operator has the stated triangular action through degree N. Thus each needed monic p_j exists and has nonzero norm. Indeed the image of the operator minus its j-th eigenvalue has codimension one and is orthogonal to p_j. If p_j had zero norm, it would lie in that image by nondegeneracy of the grid pairing, impossible for an algebraically simple eigenvalue. Higher eigenvalues may collide. This argument suffices for the short-window recurrence and the moment bound deg U≥N−deg P.
* A shorter Wronskian check works in both characteristics. Put p=p_n, V=u/Ω=−Σ p(i)/(s−i). Multiplying the difference equation for V by Ω gives polynomial terms with shifted multipliers −(s−N)² and −s². Substitution at all nodes works including endpoints since the relevant outside multiplier vanishes. Degree ≤N−n+2 gives the identity. Hence B₀(p·SV−Sp·V) is periodic, with possible simple poles only at −1,…,N. Since N+2<ℓ these cannot contain an orbit. At infinity V=−⟨p,p⟩s^(−n−1)+O(s^(−n−2)), giving the constant −(2n+1)⟨p,p⟩, nonzero. Taking constant terms at grid nodes gives
     
      X(i)=p(i),     Y(i)=p'(i)−Σ_{j≠i}p(j)/(i−j),
      B₀(i)(X(i)Y(i+1)−X(i+1)Y(i))=−(2n+1)⟨p,p⟩.

  Equivalently use p(s)+(s−i)V(s) at node i and differentiate, shifting i with s. This justifies both independence and the differentiated recurrence without trigonometric functions.
* For the Riccati obstruction, β(s)/α(s−1) in reduced form has numerator dividing B₀ and denominator dividing D₀. Each has at most one root of size N+O(1), with the remaining roots bounded. Thus r=deg α+jN+O(1) has j in {−1,0,1}. The distance from n or −n−1 as integers is at least k−o(k) and at most 5k+o(k), strictly between zero and ℓ. The graph argument in the linked proof only takes minors and solves systems of bounded size, so all rational degrees remain o(k) and periodic traces and determinants are constant. Stability of the first dependence follows because shifting is semilinear with invertible field automorphism. The kernel of any stable row line gives the forbidden column direction using the same companion matrix. This checks the no-relation step.
* The last-jet substitution uses R₀''/2+U'=Ω'(i)(P+U/g_i)'(i), g_i=Ω/(s−i). Here U=−Ω'P at nodes and g_i'=Ω''/2 there. Shifts outside the grid cost at most four restrictions from cR₂. The resulting Y coefficients in the final relation cannot vanish because eU has degree at least N−deg P−4 and less than k, and the usable interior has 3k+o(k) nodes. This uses the exact order four of e. For P=0 the implication c(S)(ΩT)=0 as a polynomial follows after clearing shift ratios of bounded degree on the interior. Its degree is below ℓ. Thus the even deficit bound eight survives.

The odd Cauchy determinant and the divided-difference reductions of the transformed series need only units through order 5k+1. For ℓ smaller than 12k one may lack sufficiently many usable nodes in the prime field. Take the r nodes as independent indeterminates. Work over their rational function field in each characteristic. Generic interpolation avoids all determinant zeros there, and a nonzero polynomial minor after reduction lifts to a nonzero polynomial in characteristic zero. The opposing upper rank bound holds over that field too, since every ten-column cubic determinant from small vectors vanishes identically in z. This avoids any lifting of individual nodes.

### Independent checks and boundary

I constructed the primal matrix directly in u=t−1 by convolution of log(1+u), c and e with monomials u^i, using the smallest prime greater than 5k for k=8,12,16,20,24,28,32,40. The even deficits at N=3k,11k/4,5k/2 all equal four. At N=2k the deficits equal k−4. Replacing Q/(2−Q) by 2Q/(2−Q) moves the orders of c,e to three and five and gives deficit five at N=3k. This perturbation came from a corrected scaling error in my first implementation.

The norm test at N=3k genuinely fails when ℓ=5k+1 for k=8,12,20. In those examples the n-th monic polynomial has zero norm even though the computed primal deficit remains four. This is a failure of a proof step at the endpoint. I make no claim of uniformity as κ decreases to zero.
