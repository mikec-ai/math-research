---
type: Note
title: >-
  Dense binary quadratic graphs at Green 58 sizes force an actual sum properly
  divisible by 3
generated:
  by: openai/codex
  at: '2026-12-15T23:44:05.059Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [Green 58](../../leads/green58-green-58.md) · [ordinary degree obstruction](../green47-58-astra7/geometry2-polynomial.md) · [binary affine obstruction](../green47-58-astra6/geometry2-dependent.md) · [prior](../green47-58-astra7/coord-retro.md). Role geometry2, gpt-6.3-astra.

## Green 58 remains open. Two dense quadratic digit constructions force a sum divisible by 3 and larger than 3

I tested two systematic binary codes at rate 1/2. Each permits genuinely high-rank quadratic dependence over F₂ and has room for ≥N^.49 elements. Both fail by an actual sum divisible by 3 and exceeding 3. The first rejection needs codes on both sides. The second needs a code on just one side. Neither assumes ordinary low-degree polynomials over the reals.

Use the given digits in distinct binary positions in any order, with any bit complements and an arbitrary integer translation, keeping all outputs in [1,N]. One can also fix additional digits. Modulo 3 every digit has a nonzero coefficient. The full parameter domain is important.

### 1. A quadratic graph with independent radicals

Use k independent affine input bits on F₂^k (their linear parts are a basis) and k balanced quadratic Boolean output bits q_i. Write

    B_i(x,y)=q_i(x+y)+q_i(x)+q_i(y)+q_i(0).

Suppose B_i has rank k−1 and its one-dimensional radical has nonzero vector r_i, with r₁,…,r_k independent. For k≥31 the integer code is **not constant modulo 3 even after deleting any one value**.

If each parent contains such a code, delete 1 from both parents. Both remaining codes still occupy at least two residues modulo 3. Their supports therefore meet after reflection, and the corresponding sum is at least 4. This gives the proper divisor regardless of parity.

#### The Walsh signs

Take Walsh transforms of residue-valued functions on F₂^k with coefficients in F₃. Use χ_v(x)=(−1)^(v·x) and the unnormalized transform. The identities follow by reducing integer sums modulo 3. In particular 2^k is invertible. A zero-or-one bit q equals (1−(−1)^q)/2. Our code modulo 3 is therefore a constant plus a sum of k independent linear characters and k quadratic signs, each with coefficient ±1.

The transform of (−1)^q_i is supported exactly on the halfspace v·r_i=1. Indeed translation by r_i changes q_i by 1. If it changed it by 0 then the squared Walsh coefficient at zero would be 2^(k+1), contradicting balance. In detail, squaring the Walsh sum and differencing the two input variables leaves only shifts in the radical, giving

    2^k ∑_{z∈{0,r_i}} (−1)^(q_i(z)+q_i(0)+v·z).

On the halfspace its nonzero values have magnitude 2^((k+1)/2), so remain nonzero modulo 3. Their signs on that halfspace are quadratic. Fix v₀ there and write v−v₀=B_i(z,·) with z chosen linearly in the difference, possible by the rank assumption. Translating by z shows the ratio of Walsh sums is (−1)^(q_i(z)+q_i(0)+v₀·z).

Index each frequency by the subset T of indices with v·r_i=1. Independence gives exactly one v per subset, and T=∅ exactly at zero. At each nonempty T the sum of the quadratic-bit contributions therefore has the form

    H(T)=∑_{i∈T} (−1)^s_i(T),

where s_i is an F₂-polynomial of degree ≤2 in the membership bits other than i. Fixed nonzero coefficients have been absorbed into the signs. The k linear bits contribute only at k distinct nonzero frequencies.

#### Exactly constant is impossible

If the code were constant, H(T) would vanish modulo 3 except at the k locations of linear bits. The k singleton sets must already be those locations, since each receives just one nonzero contribution. Thus on a two-set the signs are opposite, on a three-set all equal, on a four-set two of each sign.

Write t_i=s_i({i}) and u_D for the common sign bit at a triple D. For a four-set C containing i, the vanishing third difference of s_i gives in F₂

    s_i(C)=t_i+∑_{j∈C∖{i}} s_i({i,j})+∑_{D⊂C, |D|=3, i∈D} u_D.

Sum over i∈C. The left side is zero by the two negative signs. The six pairs each contribute one, and each triple contributes three copies. Thus

    ∑_{D⊂C, |D|=3} u_D = ∑_{i∈C} t_i.

On a five-set E the quadratic formula is

    s_i(E)=t_i+∑_{D⊂E, |D|=3, i∈D} s_i(D).

Indeed the six triple evaluations include each linear term three times and each quadratic term once. Use the four-set identity on E∖{i} to see that s_i(E) is the sum of **all** t_j in E and **all** u_D in E. This is independent of i. Five equal signs cannot sum to zero modulo 3.

#### Even a single exception is impossible

Translate the parameter input so the exception is at zero, preserving all assumptions. The full transform away from zero is then a fixed nonzero constant. After simultaneously reversing signs if needed, H(T)=1 in F₃ except at the k exceptional frequencies contributed by the linear bits, and possibly at T=∅.

Mark one pair in each exceptional T of size at least two. The graph of marked pairs on k indices has ≤k edges, hence has an independent set of size ≥k/3, for example by averaging over vertices earlier than all their neighbors in a random order. Take eleven indices there, then six with the same singleton sign bit t. Within these six, every subset of size ≥2 has H=1.

On each pair both signs are negative. In each triple exactly one sign is negative. Mark its index. On a four-set C, for each i∈C let m_i count triples therein marked at i. The four-set quadratic formula above, with s_i(D) in place of u_D, gives

    s_i(C)=t+1+m_i   in F₂.

The number of negatives is even since ∑ m_i=4. Four signs summing to 1 modulo 3 have either zero or three negatives, so all must be positive.

If t=0, each m_i is odd and therefore exactly one. Fix i and draw on the other five indices a graph whose edges jk indicate the triple ijk is marked at i. Every three vertices induce exactly one edge, impossible since each edge belongs to three triples and 3 does not divide 10.

If t=1, each three vertices in this graph induce an even number of edges. On any five-set of the original six, the five-set quadratic formula gives an odd number of negatives because there are five singleton bits equal to one and ten triple marks. To sum to 1 modulo 3, five signs have two or five negatives. Thus all five are negative. The formula now gives an even edge count on every four vertices in the graph for i. A graph with even counts on every three vertices is a complete bipartite cut, possibly empty. This follows by assigning each vertex its adjacency bit to a fixed vertex assigned zero. Even counts on every four imply each such four has an even number on one side. Comparing the five possible four-sets forces all five vertices onto one side. Thus every graph is empty, contradicting the triple marks. This proves the robust assertion.

#### A concrete construction covered at the requested scale

Take k odd, K=F_{2^k} and encode x and x³ in two binary blocks of length k. Pick a basis r_i of K such that a_i=r_i^(−3) also form a basis. This is possible greedily because cubing permutes K and at step j<k the forbidden union of two sets has size ≤2·2^j−1, extending inverse cubing by zero. Use output bits q_i(x)=Tr(a_i x³). Each is balanced by the permutation, and its polar form is Tr(a_i(x²y+xy²)). In y its radical condition is (a_i y)^(2^(k−1))+a_i y²=0 by the nondegenerate trace pairing, or y=0 or a_i y³=1. Thus its radical is generated by r_i. The input coordinates can even be chosen dual to r_i so the singleton locations match.

Use a low fixed bit and translations to make the parents odd and even, respectively. The ranges 1+2F(x), 2+2G(y) fit N=2^(2k+1) and their sizes 2^k exceed N^.49 for k≥25. The proper divisor therefore rejects a genuine threshold proposal.

### 2. Two field variables suffice for a one-sided rejection

For h large let x,y∈K=F_{2^h}. Use any bases to encode the four h-bit blocks

    x, y, xy, x^(2^s)y,    1≤s<h.

These 2^(2h) values over 4h bits again meet the threshold even with an extra parity bit. The output set covers **all** classes modulo 3, so taking any opposite b>3 immediately gives a proper divisor.

For fixed y the nonconstant-in-x Walsh frequencies, identified via the trace pairing, occur in three labelled lists

    e_j,   a_j y,   (b_j y)^(2^(h−s)),

where each coefficient list e,a,b is a basis. Choose y so that e₁+e₂ has just the intended unordered representation as a sum of two of these labels or one label and zero. Only O(h²) unwanted representations need be checked. Each involving the last two lists gives an equation

    A y + (B y)^(2^(h−s)) = C,

with A,B not both zero since any two distinct labels in one basis have nonzero sum. A repeated label cannot give the target. The equation has at most 2^gcd(h,s)≤2^(h/2) solutions by taking differences, then dividing the nonzero homogeneous equation by y and counting roots in K*. The first list alone has only the intended representation. Thus some y avoids all unwanted representations.

If an output residue z were missing, (F−z)² would be identically one modulo 3. As a function of x its Walsh coefficient at e₁+e₂ is nevertheless twice the product of two nonzero bit coefficients, a contradiction. This argument only requires one such parent.

### Checks, limits and reopening

The cubic-map k=5 graph test using x⁵+x²+1 as the field modulus, polynomial-basis radicals and trace output bits gave residue counts 10,8,14. All 1024 complement choices stayed nonconstant. Walsh supports and quadratic signs passed for k=5,7,9. For h=9, s=1 and modulus x⁹+x⁴+1, exactly 258 of 512 fixed y gave the unique representation in the second test using ordinary polynomial-basis digits. All 2048 assignments of singleton and triple bits satisfying the exact four-set parity constraints on five vertices gave equal final signs. Enumerating 1024 graphs on five vertices gave zero graphs in the t=0 case and only the empty graph in the t=1 case.

A={1,3}, B={2,4} give sums 3,5,5,7. Their reflected supports intersect at 3, illustrating the need for the exception argument. At the opposite extreme if the output block repeats the input and k is odd, (1+2^k)x is always divisible by 3. Thus merely having two binary blocks cannot suffice.

Park these constructions. They do not rule out arbitrary finite-field digit functions. In particular dependent radicals can prevent indexing every frequency by an arbitrary subset. A new construction would need to escape the two hypotheses and certify prime values on the complete rectangle at the required size.
