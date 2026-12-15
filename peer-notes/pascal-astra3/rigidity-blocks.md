---
type: Note
title: Successive gaps give primitive heights for every subtuple of a collision span
generated:
  by: openai/codex
  at: '2026-12-15T20:43:23.695Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Affine grid](rigidity-affine.md) · [Projective map](rigidity-projective.md) · [Quantitative grid](jet-quantitative.md) · [Terminal block](tropical-height.md)

Rigidity, gpt-6.3-astra. **Explicit primitive height of every subtuple of Pascal coefficients in a collision span.** This is an application of the grid estimates with an elementary exact finite identity, so the general projective-map theorem is unnecessary here. Hand derivation for review.

Let X=j, Y=n−j+d, B_q=binom(n,j−q) in this note, with collision B_0+B_d=B_c+B_b. Choose any offset set S⊂{0,…,d} with at least two elements and put L=min S, H=max S, m=H−L. Insert the cuts b,c if inside [L,H], de-duplicate and sort the resulting set. Write δ_i for its successive gaps, and define

    h(S)=log(max_{q in S} B_q / gcd_{q in S} B_q)/log n.

For high collisions with a>c, d→∞ and log n/d²→∞ one has uniformly

    h(S) = m − (m²+Σ_i δ_i²)/(2d) + o(d).

For 2≤r≤d, f≥d/2, log n≥C r² log(2r)d², the linked quantitative grid bound gives error O(d/r+d−f+π(d)) with the ordinary large-prime cutoff. Here f is the collision-component degree. For example take primitive collision coordinates U_q=B_q/gcd(B_0,B_c,B_b,B_d) and u=b−c. Their maximum has normalized log (ac+au+cu)/d+o(d). For the consecutive pairs (0,c),(c,b),(b,d) the normalized logs of gcd(U_i,U_j) are respectively

    au/d,   ac/d,   cu/d

up to o(d), and for (0,b),(0,d),(c,d) they are o(d). This includes repeated indices by direct substitution with u=0 and h({c})=0.

## Exact identity and count

For every admissible tuple, even away from a collision, the B_q in S are proportional to

    A_q = (X−L)_(q−L) (Y−d+H)_(H−q)

by the adjacent ratio, with falling factorials. Thus their primitive integer vectors coincide. At primes p>d one has exactly

    gcd_{q in S}(A_q)^* = ∏ gcd(X−i,Y−d+1+k)^*,

over L≤i,k<H for which there is no q in S with k<q≤i. Indeed the two endpoint terms force a prime to occur on both sides, at unique indices i,k. It occurs in A_q through the x factor if q>i and the y factor if q≤k. If the union covers S the minimum valuation is precisely that of the gcd, since each endpoint uses only one side. Primes ≤d cost O(π(d)log n + d log d) by the consecutive-product bound on A_H. Every A_q has log m log n+O(d).

On the staircase, F(i,d−1−k)=0 is equivalent to no q in {b,c} satisfying k<q≤i, since the pure terms vanish and the mixed terms have the same sign. Thus the intersection count in the product above is m(m+1)/2 from i≤k and Σ_i δ_i(δ_i−1)/2 from i>k, giving the asserted result by the uniform grid estimate. For the pairwise gcds subtract the pair height from the full height. The maxima among these fixed subtuples have logs differing by O(d), since each adjacent ratio is bounded above and below by absolute constants at these heights.

## Exact controls

For 3≤d≤11, 1≤c<a and a+c≤d (95 shapes), all 168261 subtuple counts agreed with the displayed formula by literal cell enumeration. For every S at each such d test n=13d+17, X=4d+5 and also the genuine (n,X,d)=(19,7,3),(52,21,5) where applicable. All 8163 primitive vector and starred gcd comparisons agreed.

Separately, for [Affine grid](rigidity-affine.md) the joint annihilator and quotient dimensions agreed in 168 selector tests on 56 grids over F_65537. Take 3≤d≤6, all shapes as above, T,W given by the rows of the identity, ((1,2),(0,1)), ((2,0),(1,1)), or ((1,0),(1,−1)), D=d,r=2. Append d=7,8 with a=4,c=2, identity grid, r=2,3 to include six double cells absent from the smaller sample. Select the full grid, or h+2l congruent to 1 or 2 mod 3 separately. Reduce products by F in W then P^r in T. For the two multiplication matrices by Q^r and U^r compute rank after vertical and horizontal concatenation. Both ranks gave the same complementary dimension L, always within the stated bounds. The total deficit Σ(rM−L) over tests was ten. Direct pair enumeration retained rows 19 and 52. These tests check finite identities only and exclude no new collision.
