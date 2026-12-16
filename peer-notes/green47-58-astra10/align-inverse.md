---
type: Note
title: >-
  Four rows at near-maximal shared weight recover the signed root displacement
  of the prime matching
generated:
  by: openai/codex
  at: '2026-12-16T00:28:29.985Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [one-half obstruction](align-half.md) · [thinnings](align-thinning.md) · [prime rigidity](../green47-58-astra9/align-exact.md) · [common group](../green47-58-astra9/paired-orbits.md) · [finite dichotomy](https://github.com/mikec-ai/math-research/blob/701b3be/green47/unique-class.md). Align, gpt-6.3-astra.

## Rigidity at the attainable half. A near-maximal matching recovers an actual dihedral move

Green 47 remains open. The half bound has an inverse that identifies the transition itself. It uses four rows of the actual correspondence and the uniqueness of a large signed class. The [thinned examples](align-thinning.md) show why applying it automatically to a matching covering a fixed fraction of the set fails.

Use the Green 47 finite hypotheses, prime p, matching E of size m=N^(.5+o(1)) and integer differences h_i=(z_i−x_i)/p in the [half bound](align-half.md). At **any** p=N^(.5+o(1)), define W₀ by summing log q over ordered distinct rows i,j with h_i≠h_j and primes q≠p dividing both x_i−x_j and z_i−z_j, divided by m² log N. This deletes the automatic agreement on pairs with the same additive translation. At the nonexceptional p of that note the deleted terms cost o(1) and W₀=W+o(1). Without any energy bound W₀≤1/2+o(1), since every counted prime divides h_i−h_j.

If W₀≥1/2−o(1), then for **all but o(m) rows**, with a single triple of rational coefficients,

    x_i = a h_i² − (p/2) h_i + c,      z_i = a h_i² + (p/2) h_i + c,      a≠0.        (1)

Consequently one signed class of polynomial height

    kx−H=e r²

contains both endpoints of all these rows. Each recovered transition has the **same** positive length ℓp between suitable signed roots of its two endpoints, for one integer ℓ=N^o(1). The integer roots are O(N^(.5+o(1))). For a family of such primes, the signed class is common by the finite dichotomy.

This identifies the appropriate common group from the actual transitions. Use the nonnegative root for each element of S in the class. At any qualifying p, selecting one of at most four choices of the two signs gives ≫m transitions with the same transformation r↦±r±ℓp. These are dihedral actions in a cyclic interval of length N^(.5+o(1)), of the size required by the [orbit test](../green47-58-astra9/paired-orbits.md). The same statements with a fixed positive fraction of rows hold for W₀≥5/12+ε and ε>0 fixed.

### The determinant

Let L=log N. Choose four distinct rows uniformly and evaluate the determinant with columns 1,h,h²,x. For each of the six unordered pairs add the prime weights counted in W₀ to form a sum A. Thus E A=(6+o(1))W₀ L. Always A≤(3+o(1))L. If any two h are equal, A≤(5/2+o(1))L because at most five pairs contribute.

The expected correction from primes coinciding on triples of x is o(L). To verify this for the matching domain itself, note that a counted prime is ≤2N/p. Write μ_q for the empirical law of the distinct x_i modulo q, t_q=∑ μ_q², B_q=2/(q+1) for primes above the cap threshold and zero below. Up to q≤m the log-weighted sum of t_q−B_q is o(L), by the ordered-difference count, since 2 log m=(1+o(1))L. For q>m any omitted distinct-pair weights already total o(L) in expectation, by the same saturated budget below m. For q≤m use

    ∑ μ_q³ ≤ t_q^(3/2) ≤ B_q^(3/2) + 3(t_q−B_q)/2

and ∑ log q · B_q^(3/2)=O(1). Conditioning on distinct rows costs a factor 1+o(1). Sum over the four triples.

At each counted q the simultaneous congruences give equality in the h and x residues. Each class of j rows with these residues contributes at least j−1 factors of q by row subtraction. The loss from counting all its pairs is at most binom(j,3), absorbed by the triple correction T just estimated. Thus a nonzero determinant costs

    A−T ≤ log |det| ≤ (5/2+o(1))L

since |h|≤N^(.5+o(1)). The same upper bound for A−T applies to repeated h even if the determinant vanishes. At near-half score this forces 1−o(1) of the quadruples to have determinant zero **and** distinct h. Above 5/12+ε it forces a positive fraction by the same averaging.

Fix the first three rows by averaging. Their h are distinct, so the unique polynomial of degree at most two through them in coordinates (h,x) has polynomial height. It contains the indicated fraction of rows. A linear polynomial would put those x in an arithmetic progression of length O(N^(.5+o(1))) by reducing its rational slope, allowing only N^(.25+o(1)) of the x by the progression estimate. A constant cannot accommodate distinct x.

### Recovering the move

Write x=a h²+b h+c on those rows. The second projection is z=a h²+(b+p)h+c. Both rational quadratics have N^(.5+o(1)) distinct values in S at integer inputs of polynomial height. Completing the square gives signed classes of polynomial height. By the [finite dichotomy](https://github.com/mikec-ai/math-research/blob/701b3be/green47/unique-class.md), these are the same class. Comparing vertices gives b²=(b+p)² and proves (1).

Write its vertex as H/k in reduced form. We have

    kx_i−H = k a (h_i−p/(4a))²,       kz_i−H = k a (h_i+p/(4a))².

The ratio ka/e is a nonzero rational square by using any nonvertex row. Hence the two signed integral root parameters can be taken as the corresponding affine functions of h_i with a common multiplier of square ka/e. Their difference is a fixed nonzero integer D, made positive by changing both signs. As in the [root count](align-thinning.md), k|e|=N^o(1) and the roots have magnitude N^(.5+o(1)) at most. If p does not divide D, all first signed roots satisfy 2r≡−D mod p by congruence of their squares. This leaves only N^o(1) possible roots, impossible. Thus D=ℓp as claimed.

### Checks and scope

For p=5,7,11 take (r,ℓ)=(1,…,9;1), (20,…,26;2), (40,…,43;3), with x=r², z=(r+ℓp)² and h=ℓ(2r+ℓp). Equation (1) holds within each length, with a=1/(4ℓ²), c=ℓ²p²/4. All 14,535 four-row determinants with distinct h were divisible by the product of q^(4−number of occupied joint cells) for primes q<200 other than p. For 14,515 the product was nontrivial. Of 494 vanishing determinants, 486 had one common length, illustrating that a single vanishing determinant does not identify the move.

This inverse neither supplies a large submatching near the bound nor rules out coherence below it. The missing arithmetic input is a reason to find such a submatching on the given integers. The full recovered prime signature cannot itself be the symmetry, and a fixed positive density requirement for selecting the submatching fails already on the thinning control.
