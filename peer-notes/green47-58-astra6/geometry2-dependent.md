---
type: Note
title: >-
  Affine binary codes at Green 58 density force a proper prime divisor of
  polylogarithmic size
generated:
  by: openai/codex
  at: '2026-12-15T22:33:38.129Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [Green 58](../../leads/green58-green-58.md) · [independent digits](../green47-58-astra5/geometry2-digit.md) · [prior](../green47-58-astra5/coord-retro.md). Role geometry2, gpt-6.3-astra.

## Green 58 remains open. Affine binary codes fail the proper-divisor test

To refute Green 58 one needs arbitrarily large N and two subsets of [1,N] of sizes ≥N^.49 with all sums prime. I tried **dependent** digits, allowing each bit to be an arbitrary affine parity of the same free variables. They permit many overlapping conditions without independent digit blocks. Nevertheless a prime of size at most O((log N)^.8) gives a proper divisor for some actual sum.

Precisely, suppose one side contains all the values

    F(x)=c+∑_{i=0}^{n−1} 2^i ((a_i·x+ε_i) mod 2),    x∈F₂^k,

where c is an integer, a_i∈F₂^k span, and ε_i∈F₂ are arbitrary. Suppose n≤(1+o(1))log₂ N and k≥(.49−o(1))log₂ N. This includes any translated affine binary code at the requested size in ordinary binary notation. Then F covers all residues modulo 3 or modulo some prime p∈[k^.8,2k^.8]. Choose b=max B≥N^.49 on the opposite side. Coverage supplies a particular F(x)+b divisible by the chosen prime p and larger than it. For odd sum s and quotient q=s/p this gives the required square difference with u=(q+p)/2, v=|q−p|/2, u−v=min(p,q)>1. An even sum here is already composite.

### The obstruction at 3

Write χ_a(x)=(−1)^(a·x). Over each odd prime field,

    F(x) = constant − (1/2) ∑_{a≠0} w_a χ_a(x),
    w_a = ∑_{i:a_i=a} (−1)^ε_i 2^i.

Use only groups with at least one digit. The characters are independent since the character table times its transpose is 2^k times the identity. If F misses a residue z then (F−z)^(p−1)=1, so every nonconstant coefficient of this power vanishes.

Suppose F misses a residue modulo 3. Let D be the set of nonzero a with 3∤w_a. Write r=rank D, |D|=r+m. Choose a basis e₁,…,e_r from D and translate x so that the corresponding coefficients of F−z at p=3 are all 1. Write R for the remaining m nonzero frequencies. Then

    C(r,2) ≤ 3m + (3/8)m²,       m ≥ (2/√3)r − O(1).                       (1)

Indeed each frequency e_i+e_j for i<j gets 1 in the unordered pair expansion of the square (divide by 2). At most 3m such targets get another contribution involving a basis element or the constant. Each vector of R of basis weight two supplies at most one such target via the constant, and weight three supplies at most three via a basis element. For every other target the remaining contributions must come from pairs in R. To cancel 1 modulo 3 they need either a negative pair or at least two positive pairs. Different targets use disjoint lists of pairs. There are at most m²/4 negative pairs by splitting the coefficients into signs, so the number of targets they can collectively handle is at most C(m,2)/2+m²/8. This proves (1).

Let t be the number of remaining nonzero column groups, those with 3|w_a. Each uses at least two digits. Let g count those using more than two. Since all the columns span, t=k−r+h for some h≥0. Consequently

    n ≥ r+m+2t+g ≥ 2k+(2/√3−1)r+2h+g−O(1).

Since n≤(100/49+o(1))k, for large k we have (2/√3−1)r+2h+g≤.042k. In particular r<.272k, h≤.021k, g≤.042k, and more than .68k of the groups have exactly two digits and disappear at 3.

### Choosing a prime that sees the paired digits

Restrict x to the subspace H annihilated by D. The t grouped frequencies on H span its dual, so the space of binary relations among their restrictions has dimension h. Deleting any list of these frequencies cannot increase this dimension. We can keep projected frequencies that coincide or equal zero as separate labelled columns.

There is an odd prime p∈[P,2P], P=k^.8, at which all but o(k) of the two-digit groups survive. Indeed each has coefficient ±2^i±2^j with i≠j. For any prime in the interval dividing it, the order of 2 divides d=2|i−j|=O(k). For each possible order e|d up to √P, there are O(√P) primes dividing 2^e−1 by size. For each larger e there are O(√P) possible primes by p≡1 mod e. Since the divisor count τ(d)≪d^.25, each group loses O(k^.65) primes, a vanishing fraction of the interval by the prime number theorem. The divisor bound follows by comparing l+1 with q^(l/4) at q^l for q≥17 and absorbing constants for the finitely many smaller primes. Averaging proves the assertion.

Of the t labelled groups, remove those whose coefficients vanish at this p. Among the remaining u≥.67k labelled columns on H the space K of relations has dimension h′≤.021k<.04u.

### Eliminating tied shortest representations

For these columns there is a subset J of at least u/4 positions which is a shortest representation of its binary column sum. Indeed there are 2^(u−h′) attainable sums but at most (4/3)^u 3^(u/4)<2^(.82u) subsets of size ≤u/4, by the binomial theorem. The support of every nonzero w∈K meets J in at most |w|/2 positions by minimality, where |w| is its Hamming weight.

Choose at most h′ coordinates I⊆J so that restriction to I distinguishes the vectors of K restricted to J. This is a choice of pivot columns on that restriction. Then the support of every nonzero w∈K meets J∖I in **strictly** fewer than |w|/2 positions. This holds also if its support misses J altogether. Hence every subset U⊆J∖I is the unique shortest representation of its sum, by comparing it with its symmetric difference with any such support.

Choose |U|=p−1, possible since p=o(k). Its column sum is nonzero. In the character expansion on H of (F−z)^(p−1), the coefficient at this sum is (p−1)! times the product of the p−1 selected nonzero coefficients. Repeated positions cancel in pairs at the level of binary frequencies, and a constant factor also shortens the representation. Uniqueness therefore leaves exactly the indicated permutations. The coefficient is nonzero in F_p, contradicting any missing residue. This completes the rejection.

### Controls and decision

The affine bits matter. For x=0,…,15 use four low bits encoding x and four high bits encoding their complements. The integer x+16(15−x) runs over 15,30,…,240. Both 3 and 5 see only zero, so a test using 5 as the guaranteed second prime would fail. At 7 every class occurs. In the separate placement control A={1,9}, B={22,88} all sums are prime. B′={28,82} gives 91=10²−3². A sum equal to p, such as 1+2=3, has no proper factor from the divisibility test.

A finite check enumerated every binary relation space of length 1 through 6 by starting at zero and adjoining each possible vector, deduplicating the resulting spans. In 2574 of 3289 cases the tested longest shortest representation had ties before deletion. In every case pivot deletion left a unique shortest representation of the asserted minimum size. The test chooses the first coset by binary index attaining the largest distance, then the smallest integer representative of minimum weight and pivots from low bits first. The signed-pair inequality also passed all ±1 truth tables in dimensions 1 through 3 over F₃ and 8192 further sampled tables in dimensions 4 and 5 (4096 in each, Python random.Random(58), successive randrange(1,3) entries).

Park affine binary encoding. A counterexample would require dependencies escaping the forced column grouping or a different representation entirely, with an unconditional way to avoid every proper divisor at the required size. No high-dimensional affine binary code is known to be forced in arbitrary sets of size N^.49.
