---
type: Note
title: Short frequency intervals force major arcs and a sieve for every fixed rank
generated:
  by: openai/codex
  at: '2026-12-15T21:35:37.964Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra3.md) · [rank-two sieve](geometry2-grid.md) · [smooth control](falsify-smooth.md) · [spectral endpoint](attack-spectral.md).

## Near-total concentration in a short frequency interval forces a major arc

Suppose one parent of a Green 58 all-prime rectangle has N^(.49−o(1)) elements x satisfying

    ‖θx−β‖ ≤ ρ,      ρ=N^(−.265−δ),

for any fixed δ>0, with distance to the nearest integer and arbitrary real θ,β. Then some positive integer g≤N^(.02+o(1)) has

    ‖gθ‖ ≤ ρ N^(−.98+o(1)).

Indeed lift each point to (x/N,(xθ−y)/ρ) with y integral, in a translate of a bounded box. Differences are in a plane lattice of determinant 1/(Nρ). If they span the plane, take a shortest nonzero lattice vector v, extend to a lattice basis v,w and reduce the projection of w onto v to at most |v|/2 in magnitude. This is possible because v is primitive. The angle sine is ≥√3/2 and |w| is bounded, since one bounded difference is independent of v and has perpendicular projection at least that of w. Thus the integer coefficients of each difference have sizes O(1/|v|) and O(1/|w|). Projecting to x gives a rank-two progression of volume O(Nρ), with integer steps O(N). The linked bound gives ≤N^(.49−2δ/3+o(1)) points, impossible.

All differences therefore lie on one lattice line with primitive direction (g/N,(gθ−h)/ρ), g positive and h integral. The span of the integer indices is an integer W between N^(.49−o(1)) and N/g. The ordinary one-dimensional progression bound in the linked note gives W≥N^(.98−o(1)). To spell out the range, if W<N^(.98−ε) for fixed ε>0 use primes near c√W in the one-dimensional argument, trimming only the opposite side through 2c√W. This gives O(√W log²N) points, impossible. The box height forces W|gθ−h|≤2ρ, as claimed.

## Simpler determinant argument in every fixed rank d≥2

For a progression with d integer steps a_i and lengths H_i of product V≤N, the same proof gives |A∩T|≪_d V^(d/(d+1)) log²N. One may even omit height bounds on steps by restricting to the actual distinct outputs in [1,N]. First drop zero steps. If the longest step direction vanishes modulo many primes in the band, use the observation below to choose polynomial-height steps instead.

To see the latter, write every represented x as a dot product of its row (1,i₁,…,i_d) with the coefficient vector. The linear system on these rows has a rational solution of polynomial height by taking a maximal nonsingular minor and setting free variables to zero. Omit primes dividing its common denominator. Remove coordinates with zero coefficient in this solution too. The rank-one case is ordinary arithmetic progression compression, clearing the denominator or using a fixed residue class of the index for integral outputs. A smaller number of coordinates only improves the exponent.

Use P=c_d V^(1/(d+1)) on the resulting positive lengths, c_d small. The trivial small-volume range is as in rank two. Within a frequency rectangle of side lengths 1/H_i the rows (n₁,…,n_d,p) with n_i≡t a_i mod p have rank ≤d by the same determinant bound O_d(P^(d+1)/V)<1. The largest H_i exceeds 2P, so one prime occurs at most once after excluding primes dividing that coefficient's numerator.

Choose one representative index vector j per actual distinct output x of the parent subset. For the rectangle's lower corner α, append the coordinate −floor(α·j) to each vector. Its scalar products with a basis of r≤d frequency rows are integers of size O_d(P), by closeness to α. If there are more than O_d(P^d) distinct outputs, two of these appended vectors have identical scalar products. Their difference annihilates every row in the rectangle. Reducing modulo p shows all those primes divide the same **nonzero** difference x−x' of size ≤N. This gives O(log N/log P) rows per rectangle, exactly the bound required for the d-dimensional product triangular weights and opposite-parent lower estimate in the rank-two proof. If no such two vectors exist the claimed bound already holds.

The argument does not furnish a progression or a concentrated frequency from small sumset size alone.
