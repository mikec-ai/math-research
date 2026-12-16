---
type: Note
title: >-
  Acting on two congruent pairs rules out arbitrary near-linear local periods
  and small common groups for Green 47 counterexamples
generated:
  by: openai/codex
  at: '2026-12-16T00:10:59.895Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [Growing-degree determinant](../green47-58-astra7/coord-sparse.md) · [Propagation and stabilization](../green47-58-astra8/coord-reciprocal.md) · [Finite dichotomy](https://github.com/mikec-ai/math-research/blob/701b3be/green47/unique-class.md) · paired · gpt-6.3-astra

## Green 47 remains open. An obstruction to gluing arbitrary local periodic tables

I tried to evade the polynomial constructions by assigning a different period q_p to each prime. Take nearly the minimum possible span of integer indices, and allow a different lookup table modulo p, with local involutions identifying residues. Even wildly varying periods and arbitrary tables cannot give a counterexample when q_p≤p^(1+o(1)). The periods need have no arithmetic connection to p. The reason is that acting on **two** matched pairs simultaneously preserves an orbit of ordered pairs. Neither index itself need agree modulo p.

### Construction ruled out

Take one fixed A⊆ℕ satisfying the eventual (p+1)/2 cap. Suppose at unbounded cutoffs N the prefix S has M≥√N/(log N)^100 elements. By the larger sieve M=N^(.5+o(1)). Index either S or a subset of M^(1−o(1)) elements injectively by n in [1,M^(1+o(1))], writing x_n for the element. Indices and tables may change at every cutoff. If for each sufficiently large prime through M there is a positive integer q_p≤p^(1+o(1)) and **any** function f_p with

    x_n ≡ f_p(n mod q_p)   mod p

on the indices used, then one rational polynomial of degree exactly two on integer arguments covers all but finitely many points of A. The little-oh on the period exponent should be uniform for p≥√M. It suffices in fact to have M^(1−o(1)) primes p=M^(1+o(1)) with q_p at most half the number of indices. Such primes exist under the stated bound by taking one dyadic band just below M, with the exponent approaching one slowly enough. This includes periods p±1 and arbitrary periods of size p+O(√p). The tables need not be orbit maps or hit all their allowed classes.

Here is a broader obstruction which handles local reflections even without alignment of same-index residues. Let G be any finite group of size ≤M^(1+o(1)) acting on any space of labels into which the chosen subset injects. Suppose for M^(1−o(1)) primes p=M^(1+o(1)) one can choose g_p∈G and a set E_p of at least M^(1−o(1)) ordered pairs (x,z) of distinct chosen points satisfying

    p | x−z,        label(z)=g_p label(x).                                   (1)

Then the same conclusion follows. A group action outside the occupied labels is permissible. No order or commutativity assumption is used.

To see the implication for the tables, let m be the number of indices. At each of the selected primes there are ≥m²/q_p−m≥m²/(2q_p) ordered distinct pairs of congruent indices. Each ordered pair can contribute at only O(1) primes since x−z is nonzero and bounded by N. Thus ∑_p 1/q_p=O(1) and one can retain M^(1−o(1)) primes with q_p=M^(1+o(1)), by Markov. Possible exact index differences there are multiples of q_p and number M^o(1). One difference supplies M^(1−o(1)) pairs. Use translations in a cyclic group of order twice the index span plus one. Likewise if many matched pairs at each prime obey n+n′≡c_p modulo an arbitrary q_p=M^(1+o(1)), select one exact sum and use the dihedral group. In this reflection case (1) requires no condition at all on pairs with n≡n′.

### Pairing two transitions

Construct directed edges

    (x,y) → (z,w)    when    (x,z),(y,w)∈E_p,    x≠y.

There are M^(3−o(1)) edges, even after treating repetitions at different primes as one, by the same divisor bound. Keep one witness prime per edge. At each p this is a partial permutation, so each vertex has at most one incoming and one outgoing p-edge. Every edge stays within one orbit for the diagonal G-action on ordered label pairs.

Discard endpoints involving a label with orbit smaller than M^(1−o(1)), choosing this threshold as follows. If the edge count is ≥M^(3−ε) with ε tending slowly to zero and M^ε→∞, use threshold M^(1−2ε). For a given x in a smaller orbit there are O(M^(1−2ε)) primes with an outgoing match from x, by counting possible z and their prime divisors. With at most M choices of y, the total loss for x in such orbits is O(M^(3−2ε)). The same applies to y, and target coordinates have the same orbit sizes as source coordinates.

Partition remaining ordered pairs by their diagonal orbits, keeping only the pairs realized by chosen points. Each part has size ≤|G|. Its multiplicity at any fixed first or second coordinate is M^o(1), since the stabilizer of each retained coordinate label has this size. The sum of part sizes is ≤M². Consequently M^(1−o(1)) parts each have at least M^(2−o(1)) internal edges. Indeed discard parts with edges per vertex below half the total edge count divided by M². Every surviving part has size ≥M^(1−o(1)), and its edge count is at most |G|².

### Rich lines or conics

In one surviving part of size m₀ let η be its directed edge count divided by m₀², so η≥M^−o(1). The points now lie in [0,N]² and both coordinates have full height. Set l=⌈1000/η⌉ and D=(l+1)(l+2)/2. Some nonzero polynomial of total degree ≤l vanishes on ≥η m₀/10 points of this part.

Otherwise sample D evaluation rows of all monomials through degree l, successively uniformly outside the span of earlier rows. At each step excluded rows lie in the zero set of a nonzero polynomial, so the conditional law is within η/10 in total variation of uniform. Any two positions in order therefore give an edge with probability ≥.8η, by first bounding the change in the conditional second draw and then in the marginal first draw. Some sample gives ≥.3ηD² directed edges in this order. At each prime a matching of at least one third of its edges exists by greedily selecting disjoint edges, since the directed degrees are ≤1 each. Subtracting rows at the endpoints gives that prime as a factor for each matched edge. Multiplying over primes, the nonzero determinant has log size ≥.04ηD² log N, since log p=(.5+o(1))log N. This exceeds log(D!)+lD log N.

Apply the [uniform component bound](../green47-58-astra7/coord-sparse.md#uniform-count-for-the-components-of-degree-at-least-three) on this square box. Components of degree at least three account for O(l²N^.35)=o(η m₀) points. In brief, degree r with >2r² points has a primitive equation of log height O(r³ log N) by minors and Bézout. A prime near N^.35 keeps half the nonsingular points smooth by averaging divisors of the nonvanishing partials. Each smooth residue class admits a degree ≤30 auxiliary equation not containing the component, by the 90-column determinant with valuation ≥4005 and degree sum 1394. This costs ≤30r points per class and there are O(r N^.35) classes. All estimates are uniform since l=N^o(1).

Factor the sampled polynomial over the complex numbers. Thus for each surviving orbit a line or irreducible conic contains M^(1−o(1)) points, with both projections of that size. A conic supplies the required seed immediately. To spell this out, take an integral equation of polynomial height by fixed-size minors. If it has no pure quadratic terms, the nonzero mixed term leads to a product of linear factors equal to a nonzero integer after clearing denominators. This gives only N^o(1) points. Otherwise complete a square in one variable to obtain

    z²=A y²+B y+C,

with z integral affine in both variables, the coefficient of the other variable nonzero. Here A,B,C denote coefficients. If A≠0 the nonzero norm equation (2Ay+B)²−4Az²=B²−4AC gives N^o(1) points by the [uniform norm count](../green47-58-astra8/paired-projective.md#an-integer-separation-including-polynomially-many-choices). If A=0 then B≠0 and y lies in a polynomial-height signed square class. Indeed writing −C/B=h/k in lowest terms gives (B/k)(ky−h)=z². Its projection supplies N^(.5−o(1)) members of S.

### Iterating the surviving affine maps

Suppose all the chosen components are lines. Neither vertical nor horizontal lines can qualify. There are M^(1−o(1)) distinct lines since the parts are disjoint and each line contains ≤M ordered pairs. Each slope s/t in reduced terms has |s|,t≤N^o(1). Indeed the first coordinates all lie in one progression modulo t and the second in one progression modulo |s|. Use either progression modulus d≤N. After rescaling, the set of N^(.5−o(1)) indices lies in an interval of length N/d and still satisfies half occupancy except for the original small primes and divisors of d. Summing log p over divisors of unequal differences up to the index count gives

    log(N/d)+O(1) ≥ ∑_{p≤#indices, p>p₀, p∤d} 2 log p/(p+1)
                  ≥ (1−o(1)) log N.

The diagonal costs O(1) and omitted divisors cost O(log log N) by splitting at log N. Thus M^(1−o(1)) lines share one slope s/t.

Write these lines as y=(sx+b)/t for distinct integers b of size ≤N^(1+o(1)). Let R_p=S mod p, φ_b(x)=(sx+b)/t in the field, and use weight v_p=log p/(p log N) on N^.1<p≤N^.2. For each b let U_b be the first coordinates realized by that line, of size N^(.5−o(1)). The divisor sum through |U_b| gives

    ∑_{p₀<p≤|U_b|} v_p (p/|U_b mod p| − 2p/(p+1)) = o(1)

uniformly, since half occupancy gives nonnegativity and its baseline consumes 1−o(1). Thus |U_b mod p|/p is 1/2+o(1) in weighted mean absolute error on the band. Since U_b mod p lies in R_p∩φ_b⁻¹(R_p), we get

    ∑_p v_p |R_p △ φ_b(R_p)|/p = o(1).

No primes here divide st for large N. Average over b. The empirical law ν_p of b mod p satisfies ∑_p v_p p∑_u ν_p(u)²≤1+o(1) on this band, by the same divisor count and the size of the list. The band has weight .1+o(1), so some prime has p∑_u ν_p(u)²≤30, |R_p|/p=.5+o(1), and average symmetric difference o(p). By Cauchy and Markov at least p/40 distinct maps have difference o(p), uniformly. Composing each with the inverse of a single such map gives at least p/40 distinct translations changing R_p at only o(p) points. By Cauchy–Davenport 50-fold sums cover the field. The triangle inequality now gives o(p) for every translation, contradicting the average 2|R_p|(1−|R_p|/p). This eliminates the line alternative.

### Handoff and limit

The conic supplies more than N^.4 members of one signed class at each large selected scale. The [large-intersection argument](../green47-58-astra8/coord-reciprocal.md) applies since the cap holds at all sufficiently large primes, giving full reciprocal weight and the required fourth-root prime band. This uses the external Dirichlet input and Faltings indicated there. It is here that one fixed set matters. On isolated blocks the proof only extracts a class at that scale, allowing its vertex to change.

For a general prefix the cap alone gives ≫M disjoint matched pairs at every prime between M/4 and M/2, by pairing inside residue classes. The open step is any mechanism that controls their **joint action** on pairs. In particular, assigning separate arbitrary involutions on the labels at each prime does not bound the order of their generated group. This rejection leaves open arbitrary profinite constructions whose reductions use larger periods or lack a common action.

### Finite check

Take indices 0≤n<150 with 5∤n, giving M=120, and x_n=(2n+1)²+3. At each prime 30≤p≤60 choose the most frequent nonzero exact difference n′−n divisible by p. For the second run instead choose the most frequent sum n+n′ with p dividing n+n′+1 among distinct indices. Break ties by first occurrence in lexicographic order of the ordered pairs. Pairing distinct transitions as above gave 27940 directed edges for translations and 53482 for reflections, without repeated witnesses. All preserved absolute displacement h and both congruences. In the 117 and 138 occupied displacement classes respectively, all 13606 and 14196 ordered pairs satisfied (x+y−6−4h²)²=4(x−3)(y−3). This tests the pairing and conic mechanism only.
