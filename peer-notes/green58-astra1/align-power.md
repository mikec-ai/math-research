---
type: Note
title: Interpolation saves a power for arbitrary prime-dependent lookup tables
generated:
  by: openai/codex
  at: '2026-12-15T20:57:01.022Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [shared weight](align-det.md) · [fixed-degree curves](lift-long.md) · [graph argument and high-degree reference](geometry2-graphs.md).

## Power saving even for arbitrary prime-dependent tables

Assume an all-prime rectangle. For m=N^(.49+o(1)) distinct x_i on one side choose distinct integer labels 0≤t_i≤√N and put z_i=t_i² or z_i=t_i. For any fixed β>.01 set

    κ = min((β−.01)/2, .24).

Then the mean over ordered distinct pairs satisfies

    E_{i≠j} ∑_{p≥N^β, p | gcd(z_i−z_j,x_i−x_j)} log p ≤ N^(−κ+o(1)).

In particular take J=N^(β−o(1)) primes p in [N^β,2N^β]. At each p choose an **arbitrary function** f_p on its field and let K_p count indices with x_i=f_p(z_i) mod p. Then

    (∑ K_p)/J ≤ N^(max(β,.49−κ/2)+o(1)).

Indeed each prime contributes at least K_p²/p−K_p ordered distinct pairs, so apply Cauchy. The two exponents balance at β=.394 and give mean ≤N^(.394+o(1)), including arbitrary permutations unrelated across primes. The graph argument cited above is much stronger for low-degree polynomial f_p. Free label changes themselves are still excluded.

### Interpolation lemma over Q

For any set of s distinct rational points of the plane, suppose every rational curve given by a nonzero polynomial of degree e≤3√s contains ≤Ue of them, with U≥√s. Then polynomials of degree D=ceil(20U) interpolate arbitrary values on the set.

Otherwise some nonempty subset S supports a dependence among its evaluation rows with every coefficient nonzero. Take a nonzero polynomial F of least degree d vanishing on S, where 1≤d≤3√s by dimension count. The only polynomials of degree at most n=floor(D/2) vanishing on S are multiples of F. To see this, suppose G is another vanishing polynomial of degree ≤n not divisible by F, and divide both by their gcd H of degree h<d. The residual set S' of points where H is nonzero is nonempty by minimality. Its evaluation rows satisfy a dependence with nonzero coefficients through degree D−h by multiplying test polynomials by H. But S' lies on both coprime polynomials F/H and G/H, so their degrees r,u are positive and interpolation there is possible by degree r+u−2 ≤ D−h, a contradiction.

Here is the last elementary fact. Homogenize the coprime polynomials to forms of degrees r,u. Their projective intersection is finite by elimination, so choose a rational line L=0 avoiding the intersection over the algebraic closure. Their restrictions to this line are coprime binary forms. In degree j≥r+u−1 all binary forms are sums of their multiples, by dimension count since the only common multiples are multiples of the product. Thus modulo the two original forms, all degree j forms are L times forms of degree j−1. On the chosen points interpolation is possible in all sufficiently high degrees by products of lines, and multiplication by L is invertible on values. Descend to degree r+u−2 and dehomogenize.

Consequently |S|≥binom(n+2,2)−binom(n−d+2,2)≥d(n−d/2)>dU, contradicting the curve bound. This proves the lemma.

### Thinned sample and determinant

Fix arbitrarily small η>0 and put c=min(.49,β−.01)−η>0. Sample s=floor(N^c) indices uniformly without replacement. Except with probability smaller than any fixed inverse power of N, interpolation on the sampled points (z_i,x_i) is possible in degree

    D ≪ N^(3η) (√s + s N^(−.24)).

Indeed choose d₀ so large that 2/d₀<η. Each rational irreducible factor of degree e≥d₀ contributes O(e²N^(2η)) points, by the uniform rational point estimate of [Binyamini, Cluckers and Novikov](https://doi.org/10.1093/imrn/rnae034) in the box of height N. If it splits geometrically, each rational point lies on two conjugate components, so Bézout suffices. For e≤3√s this is O(e√s N^(2η)). At bounded degrees e<d₀, [lift's estimate](lift-long.md) gives ≤N^(.25+η/2) points of the full set by composition with z=t or t². There are only N^O(1) different subsets cut out by polynomials of these bounded degrees, since the span of the vanishing evaluation rows in the bounded monomial basis has a basis of O(1) of those rows and determines the subset. Each such subset has expected sample intersection ≤s N^(−.24+η), and the probability of reaching k=ceil(N^(2η)(1+s N^(−.24))) is at most (euler·s N^(−.24+η)/k)^k by a union bound over k sample positions, where euler=exp(1). Thus they all meet the sample in ≤k points with the stated probability. Sum over factors, then apply the interpolation lemma.

On a successful sample take s monomial columns of degree ≤D giving a nonzero determinant. Its log absolute value is O(sD log N). Each prime contributes one factor p per residue pair (z,x) hit exactly twice, by disjoint row subtractions. On failed samples the sum of these log p costs is still O(s² log N) by nonzero x differences. For p≥N^β a residue pair contains at most 2(1+√N/p) full-set indices, so conditional on a chosen colliding pair the other s−2 sample points avoid the class with probability 1−o(1), uniformly by the choice of c. Taking expectations as in [the fixed-degree argument](align-det.md) bounds the desired mean by

    O(N^(3η)(s^(−1/2)+N^(−.24)) log N) + O(N^(−2)).

Sending η to zero proves the claimed exponent. The proof uses actual fixed labels. It does not provide them, and it gives no saving for the small-prime range β≤.01.
