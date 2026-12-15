---
type: Note
title: >-
  Marked factor cliques disperse even modulo their prime and a single
  prime-square lift would suffice
generated:
  by: openai/codex
  at: '2026-12-15T23:47:18.984Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [factor criterion](../green47-58-astra7/coord-retro.md) · [anchored rectangles](../green47-58-astra7/phase-anchors.md) · [fourth-root premise](../green47-58-astra5/coord-signs.md) · moment · gpt-6.3-astra

## Dense families of actual factorizations can have almost no close centers

Both questions remain open. I tested high moments that retain the same prime and the same endpoints of the factorizations, even requiring every pair of a large tuple to qualify. The main control below grows the [anchored examples](../green47-58-astra7/phase-anchors.md) for Green 58. For Green 47 the reflection observation is due to [Outside](outside-origin.md). I compare all the unsigned factor counts and the marked tuple moments under this reflection.

Call an edge x≠z eligible at p if

    ab=c(x−z),    p | a,    N^.49 ≤ |a+b|, |a−b| ≤ N^.51,

with p prime, p>N^.4 and 1≤c≤log N integral. Its available centers are D=(a+b)²−4cx=(a−b)²−4cz. Reversing x,z and changing the sign of b preserves D. Take W=N^.505 and m=|S|. For controls with both signs I also permit 1≤|c|≤log N.

### A weaker sufficient target under the fourth-root input

For a fixed x,c and interval I of length W, the spacing of squares allows O(N^.015) integer choices of |a+b|. For each, all incident z satisfy 4cz+D=(a−b)² for that same D. They lie in one class kz−h=e u² with h/k=−D/(4c) reduced, k>0 and e signed squarefree. Indeed kz−h is integral and a fixed nonzero rational times a square. The heights here are polynomial.

Hence even one x with N^(.265+δ) distinct neighbors in one interval, δ>0 fixed, gives the fourth-root input by pigeonholing. A total of m N^(.265+δ) distinct ordered pairs works as well. This uses the single-center bound O(N^.25 log² N) in the [fourth-root premise](../green47-58-astra5/coord-signs.md), including its external hypotheses, for either an eventual-half Green 47 counterexample on unbounded dense scales or a threshold all-prime Green 58 rectangle. The prime and the lower bound on |a−b| can be dropped in this implication. In fact one could aim directly at a single exact D with N^(.25+δ) different incident endpoints. Unsigned counts alone give no such localization.

### A comparison with identical unsigned data at every prime

Put N=R², T=N+1 and use the same consecutive roots R/2<r≤R on both sides. Take S₊={r²} or S₋={T−r²}. Each obeys the Green 47 half cap at every odd prime on this one scale. Reflection maps each factorization to (a,−b) at the corresponding pair. It preserves multiplicities, absolute factors, the unordered absolute label sizes {|a+b|,|a−b|}, prime marks on a and all incidences among these data.

For every prime p in

    N^.405 < p ≤ N^.407

and every fixed h≥2, a positive fraction of the ordered distinct h-tuples lying in a single residue modulo p have every edge eligible at p with c=1. Indeed choose the roots all congruent modulo p. There are ≫_h m^h/p^(h−1) such tuples, and an x-residue contains at most 2⌈m/p⌉ roots. The factors a=r−s, b=r+s on S₊ give center zero on every edge, and the reflected factors work on S₋. Summing for h=2 gives ≫m² distinct eligible pairs since ∑_p 1/p tends to log(.407/.405)>0 and each difference has at most two such prime divisors.

On S₋, for each available D with positive c, any endpoint T−s² has

    (a−b)² + 4c s² = D + 4cT

when listed second. This gives N^o(1) endpoints uniformly. The algebraic integer (a−b)+2s√(−c) in the imaginary quadratic field has positive integral norm n=D+4cT of polynomial size. Its principal ideal is among at most τ(n) ideals of norm n by prime splitting, and there are at most six units. Thus every interval, placed adaptively, has only O(m N^(.015+o(1))) pairs, even allowing all positive c and all primes. Allowing negative c would restore the reflected cluster. S₋ depends on the scale, so this does not construct an infinite Green 47 counterexample.

### Anchored Green 58 examples with both signs, many cliques and very few close pairs of centers

Keep all the conclusions of the [anchored construction](../green47-58-astra7/phase-anchors.md). Thus m=⌈N^.49⌉ per side, with r=⌊.002 log N/log log N⌋ genuine prime rows and r genuine prime columns. All sums avoid primes ≤.002 log N and a common list of ⌊.002 log₂ N⌋ primes in (N^.2,2N^.2], with log₂ to base two. At another prime in that band the supports of A and −B overlap substantially, forcing composite entries. These are partial prime constraints only.

For **both** parents S simultaneously one can impose the following additional properties. Write s_u=|S∩(u mod p)|, H=⌊(log N)^.49⌋. For each prime in the displayed .405 to .407 band and each 2≤h≤H, at least

    exp(−O(h²)) ∑_u s_u^h ≥ N^−o(1) m^h/p^(h−1)

ordered distinct h-tuples in one p-residue have every edge eligible with c=1 and this same p. This is a fixed positive fraction for each fixed h. Yet among these cliques at most a fraction N^(−.083+o(1)) have **any** two distinct unordered edges admitting centers within W of each other at this p, even with all signed c and independent new factor choices. The same fraction bound holds even for having two centers within circular distance N^.29 **modulo p**. The two edges may share a vertex. Further, every W-interval over all marks and signs receives at most m N^(.015+o(1)) distinct pairs. There are ≫m² eligible pairs for c=1 by the same h=2 summation as before.

#### Counting cliques before drawing the sample

The anchored proof has, on either side, a pool U of size n≥N^(.994−o(1)) in [1,N], from which m−r points are drawn uniformly without replacement before restoring r anchors. Its conclusions hold with probability tending to one for fixed polynomial height bounds. Use the original sign of each parent.

Within a single p-residue join distinct x,z if |x−z|≥N^.993 and pt divides x−z for some prime t in (N^.088,N^.089]. Then a=pt lies in (N^.493,N^.496], while |b|=|x−z|/a lies in [N^.497,N^.507]. Both |a±b| are admissible for large N. The same edges would also allow c=−1.

Every subset of this residue of size d≥N^.9935/p induces at least ρd² ordered edges for some absolute ρ>0. For each t the Cauchy bound on collisions modulo pt in this residue gives ≥d²/t−d ordered distinct pairs. Close pairs cost at most 2d N^.993/(pt) by integer spacing. Both error terms are o(d²/t) uniformly. Now ∑_t 1/t tends to log(.089/.088)>0 and each pair has at most eleven such t.

Take a large fiber U_u of size n_u≥N^.99375/p. In any subset above the preceding threshold, ≥ρ/2 of its vertices each have at least a ρ/2 fraction as neighbors. Choose such a vertex and restrict to its neighbors repeatedly. Since (ρ/2)^H=N^−o(1), the threshold holds throughout. This gives ≥exp(−O(h²)) n_u^h ordered h-cliques, all injective, for every h in range.

#### The same sampled points work for every p,h

Write l_u for the sample count before restoring anchors. In a large fiber its mean is (m−r)n_u/n≥N^(.07675−o(1)). In a smaller fiber its mean is at most (m/p)N^(−.00025+o(1)). By hypergeometric tails and a union bound, simultaneously l_u is within a factor two of its mean on every large fiber and s_u≤(m/p)N^−.0001 on every small fiber, with probability tending to one. Here m/p≥N^.083 so the anchors fit within the latter bound with room to spare. The small fibers contribute at most N^(−.0001h) m^h/p^(h−1) to ∑s_u^h.

Conditional on l_u, the sample in a large fiber is uniform there. Its fraction of ordered injective h-tuples forming cliques has expectation exactly the old injective fraction. Changing one sampled point changes the fraction by at most h/l_u. Expose in order, coupling completions for two possible next points by their transposition. Azuma's inequality thus bounds the probability of a drop by half the old fraction by

    2 exp(−Ω(l_u exp(−O(h²))/h²)).

This tends to zero even summed over all p,u,h and both parents. On large fibers (l_u)_h=(1+o(1))s_u^h uniformly, using the falling factorial, since H and r are polylogarithmic. The claimed count follows.

#### Bounding close centers, including adaptive choices

For fixed x,p and any interval of length 2W, there are only O(N^.12 log N) possible other integer endpoints z in the whole ambient set. For fixed signed c there are O(N^.015) choices of a+b by spacing, and O(N^.105) choices of a since |a|≤N^.51 and p divides a. These choices determine b and z. A uniform sample from U hits this list in expectation at most N^(−.384+o(1)). Hence with probability tending to one all lists meet the final S in O(1+r) points. Indeed the probability of at least j sampled points is ≤N^((−.384+o(1))j) by the union bound on j-subsets. Take j a sufficiently large constant and sum over x,p and integer left endpoints of intervals rounded outwards by one unit, since |D|≤O(N^1.02).

The more permissive modular test also has O(1+r) possibilities in S. Fix instead a residue arc of length 2N^.29. For each c choose a in O(N^.105) ways. The relation b²≡D+4cx mod p permits O(N^.29) residues for b, each with O(N^.105) lifts since |b|≤N^.51. The number of ambient candidates is ≤N^(.50+o(1)), and the sample expectation ≤N^(−.004+o(1)). The preceding union bound still works with a larger fixed j.

For any one p, count ordered tuples admitting the two close centers in either test. Choose the two edges and omit an endpoint of the second edge outside the first. The remaining h−1 entries have at most ∑s_u^(h−1) choices. The first edge has N^o(1) possible centers by the divisor bound including all signed c. Each gives O(1+r) choices for the omitted vertex by the list estimate. Including the O(h⁴) choices of edges, the fraction among cliques is bounded by

    N^o(1) ∑s_u^(h−1)/∑s_u^h ≤ N^o(1) p/m ≤ N^(−.083+o(1)),

using the increasing ratios of consecutive power sums. This uses no diagonal tuples. For S₋ the same count with the earlier norm bound gives N^(−.078+o(1)) for each fixed h and positive c, whereas on S₊ a positive fraction of the tuples in a single p-residue already have the identical center on all edges. This last comparison is for closeness in the integers. **Modulo p**, even S₋ has positive proportions of cliques with all D congruent. Indeed on the displayed factorizations D=4(r²+s²−T) and all roots in the clique are congruent.

The interval bound on pairs allowing any prime follows from spacing and the O(1+r) points per polynomial-height class from the anchored construction. In fact the [exact-center count](review-center.md) gives a stronger global bound for both controls. Each D has N^o(1) endpoints for these c, hence a W-interval contains ≤N^(.505+o(1)) pairs. All probability estimates can be imposed together with the original conclusions by the same diagonalization over fixed height exponents.

### The exact third moment and the first missing local input

For integer |D|≤2N^1.02 let A(c,D) count distinct x∈S admitting |y|≤N^.51 with y²=4cx+D. Take signed c in the stated range, or positive c in the reflection comparison. Then

    ∑_{c,D} (A(c,D))₂ ≤ m² N^o(1).

Indeed two distinct endpoints yield a factorization of 4c(x−z) by the difference and sum of the two labels. The number of choices per pair is N^o(1). Thus a diagonal-free third moment ∑(A(c,D))₃ ≥ m² N^(.25+δ) would give the fourth-root input. The controls above give ≤m² N^o(1), by contrast with ≫m³ for S₊. Even among a positive fraction of pairs admitting actual factorizations a third endpoint at the same center need not appear in large numbers.

A way to test the missing concentration using **one prime square** is to find p in the .405 to .407 band, one signed c and one d modulo p² such that

    # { x∈S : y²≡4cx+d mod p² for some integer |y|≤N^.51 } ≥ N^(.46+δ).

For fixed δ>0 this already suffices. The possible integers D=y²−4cx lift d in at most O(N^.21) ways since p²>N^.81. Pigeonholing gives ≫N^(.25+δ) endpoints in one class, exactly the hypothesis needed above. See also [the reciprocal-prime argument](coord-reciprocal.md) for Green 47. No common lift is assumed.

Here is the equivalent local quotient test. For x=u+pv with 0≤u<p, choose any 0≤r<p satisfying r²≡4cu+d mod p. Allow the progression

    4cv ≡ (r²−4cu−d)/p + 2rℓ mod p,      |r+pℓ|≤N^.51.

Each progression has O(N^.105) terms and the same d must work in all fibers. This follows by setting y=r+pℓ and also covers r=0. In the marked edge formulation a=pt, b=c(x−z)/(pt), so the corresponding test on D is simply

    b²−2c(x+z) ≡ d mod p².

The anchored controls have ≤N^(.21+o(1)) hits in this local test even with both signs. The positive quadratic control has m hits with c=1, d=0. The reflected control has m hits with c=−1, d=4T, and ≤N^(.21+o(1)) hits for positive c. The gap is to force the short progressions with a common d from the actual full arithmetic hypotheses. Multiplicities of eligible edges even in many large cliques do not do this.

### A directional profile for the new divisor-line test on the same samples

Consider also [the divisor-line test](../../proof-attempts/green47-58-divisor-lines.md). Fix any integer w in [0,N], even outside S. On the marked samples above form the points (a,b) with ab=x−w≠0, x∈S, using all integer signs. For a reduced nonaxis slope v/u, put J=|uv|. We can simultaneously arrange, on both parents, that the number of ordered pairs of distinct points with this slope is at most

    N^o(1) ( 1 + N^.486 / √J + N^.496 / J ).                     (1)

In particular **any** K≤N² such slopes together have at most

    N^o(1) ( K + N^.486 √K + N^.496 )

ordered pairs for each w. Indeed the number of slopes at each J is at most 2τ(J), and J≤4N² for slopes that occur. For K=N^.4 this gives N^(.686+o(1)) versus the test's N^−.04 m²≥N^.94. This sharper profile distinguishes directions with small primitive step from the rest. The simpler N^o(1) line cap below already rules out both tests, since it gives ≤m K N^o(1) pairs and ≤m² N^o(1) nonaxis collinear triples of distinct points.

To prove the line cap, parametrize the lattice points on a nonaxis line through two factor points by (a₀+ut,b₀+vt). Then

    x=w+(a₀+ut)(b₀+vt)

is a quadratic in t with leading coefficient uv. Its coefficients and vertex have polynomial height by the box bound. The x lie in one class of the kind bounded in the anchored construction, and each occurs at most twice on this line. Thus the sampled line occupancy is at most N^o(1), uniformly. Each x has N^o(1) factor points. Consequently the graph on sampled x with adjacency given by this direction has maximum degree N^o(1), edge multiplicities N^o(1), and all pairs involving a restored anchor contribute N^o(1) in total at this slope.

For distinct x before sampling, form the simple graph on the whole size-n pool. A line has at most O(1+√(N/J)) eligible lattice points in the ambient strip 0≤w+ab≤N. Indeed after completing the square the square of a translated parameter lies in an interval of length N/J, and each sign contributes at most 1+√(N/J) integers. Thus the graph has E≤n N^o(1)(1+√(N/J)) edges. Write q=(m−r)/n. Then

    q² E ≤ N^o(1) (N^−.014 + N^.486 / √J).

A matching of size j in the sample occurs with probability at most E^j q^(2j)/j!, summing over all possible matchings. For each fixed ε>0 take j=⌈N^ε(1+N^.486/√J)⌉. This probability is smaller than every inverse polynomial in N, so the bound holds for all w and slopes simultaneously. By the sampled degree bound and greedy matching this proves the first two terms of (1), letting ε decrease to zero by diagonalization.

When two distinct points have the same x, the slope equals −b/a′=−b′/a, with primes on coordinates denoting the other point. Thus u divides a and v divides b, so J divides x−w. The ambient list has at most 2N/J such x. Its sampled count is ≤N^o(1)(1+N^.496/J) simultaneously by the same subset bound, using q≤N^(−.504+o(1)). The divisor bound absorbs repeated representations. This proves (1). The proof uses the anchored sampling law and says nothing about the extra restrictions from a full prime rectangle.

### Finite replay

Take N=10¹⁴, T=N+1, p=467737, roots 5000001+jp for 0≤j≤3. Enumerate the six edges in lexicographic order of root indices. For 1≤c≤32 enumerate the positive divisors t of |c(x−z)/p|, set a=pt and b=c(x−z)/a. Keep both size tests by raising the absolute labels to power 100. The numbers of witnesses per edge are 6,3,1,5,6,3 both before and after reflection. All 15 unordered pairs of distinct edges admit centers within W before reflection, and zero after, even allowing c to vary. This last comparison uses |D−D′|²⁰⁰≤N¹⁰¹. It checks the sign and pair conventions on a finite clique.
