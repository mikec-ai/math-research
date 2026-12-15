---
type: Note
title: >-
  Every short subproduct lifts and every square slope passes on supports, yet
  all large row subsets fail empirically
generated:
  by: openai/codex
  at: '2026-12-15T23:19:13.849Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [short test](coord-short.md) · [empirical test](sources-empirical.md) · [single-prime control](review-slopes.md) · [separate lifts](../green47-58-astra6/outside-projections.md) · [high moments](../green47-58-astra5/lift-fibers.md) · [actual shorter-list samples](align-positions.md). Sources · gpt-6.3-astra

## Green 47 stays open. A control at the full sparse-list threshold

I tested whether almost invariant occupied sets can force the empirical test after passing to a common large subset, using all separately realizable projections of modulus through N and the product bounds on pair agreements. The answer for these data alone is negative.

Let L=log N, T=L^(5/8), P=e^T, ε=exp(−T^.39), M=ceil(√N). Prescribe any J=ceil(2Pε) primes p in [P,2P]. The following table has M rows with one residue per prescribed prime. It is **not** a set of integers with these simultaneous residues. It asserts nothing about occupancy elsewhere.

* The column support R_p has size (p+1)/2. For every nonzero square s we have |sR_p ∖ R_p|/p≤.0008. The full empirical law μ_p has p∑ μ_p²≤20001. Thus even the sum of the collision probabilities weighted by log p is o(1) over these J primes.
* For every subset U of ≥√N exp(−T^.99) rows, outside at most exp(30T^.39) prescribed primes, its residue law has both total variation and squared Hellinger distance >.89 from its image under **every** nonidentity affine permutation. Every translated Legendre mean there has magnitude <ε.
* The product of primes of agreement of any two distinct rows is at most N^(.5+o(1)). For **every** sublist with product q≤N, there exist M distinct integers in [1,N] giving the specified row projections on that sublist. The representatives depend on the sublist. No single row lifts to [1,N] over the full list.

### Replacing each column modulus for the indexing alone

Choose distinct primes r_p∈[δP,2δP], δ=.0002. There are enough by the prime number theorem since εT=o(1). Write r=r_p. Choose a core C_p⊂F_p of size r with the following two properties.

1. Every translated Legendre mean on C_p is O(√(T/r)). This holds with high probability for a uniform r-subset by Hoeffding for sampling without replacement, summed over p translations.
2. |C_p∩gC_p|≤.1r for every nonidentity affine permutation g. Indeed at most one hit is a fixed point. Over .1r hits give k=floor(.02r) directed pairs (x,gx) with disjoint endpoints by greedy selection. Each retained pair excludes at most four pairs sharing its endpoints. The probability is at most binom(p,k)(r/p)^(2k)≤(er²/(kp))^k, exponentially small in r since r/p≤.0004. Sum over at most p² maps.

Give row i, 1≤i≤M, entry b_p(i mod r_p) where b_p is a bijection onto C_p. Write Q_p for the squares including zero. Adjoin (p+1)/2−r distinct fillers from Q_p ∖ C_p by changing one row per filler, using **disjoint** rows across all columns. This is possible since at most 2PJ=N^o(1) rows change. Every core entry has ≥floor(M/r)≫p occurrences before changes and survives. We have |R_p ∖ Q_p|=|Q_p ∖ R_p|≤r and hence |sR_p ∖ R_p|≤2r. Every atom has mass ≤1/r+1/M, proving the collision estimate. One may instead take δ=T²ε to make the support defect tend to zero, with normalized collision ≤2/δ+o(1) and still o(1) total log-weighted collisions.

### Distinct representatives and absence of a full lift

For a sublist of product q put R=∏ r_p on the same sublist. Equal entries of two distinct rows force equality of the original index residues since a filler occurs only once. Thus R divides the index difference and every bucket has size ≤ceil(M/R). For agreement primes R<M, there are O(L/T) factors, and q/R≤(2/δ)^O(L/T)=N^o(1), giving the pair bound. For q≤N and R≥M, each bucket needs only one representative. For R<M the bucket size is ≤2M/R≤N^(.5+o(1))/q≤floor(N/q) by the same ratio estimate. These representatives exist independently in disjoint CRT classes.

Fix all filler choices and take independent uniform bijections b_p. For a given row and a given integer the probability of simultaneous agreement is at most (δP)^(1−J) since at most one column was changed for that row. Sum over NM choices. We can therefore exclude every full lift.

### Adaptive subsets

Put m=2 floor(L/(20T))∼.1T^.6. On any ≤m columns the full row law differs in total variation from independent uniform cores by at most

    (2δP)^m/M + 2PJ/M ≤ N^(−.4+o(1)).

Indeed CRT on the distinct indexing primes gives complete periods plus one remainder before the filler changes.

For a given U suppose its residue law is at distance >ε/4 in total variation from uniform on the core at K≥exp(30T^.39) primes. At each choose an indicator witnessing the positive discrepancy and subtract its core mean. Write F for their average. By Jensen on U,

    E_rows F^m ≥ (|U|/M)(ε/4)^m ≥ exp(−(1.1+o(1))T^.99).

Each monomial of the expansion differs in expectation from its independent version by O(N^(−.4+o(1))) uniformly in the chosen functions. The independent expectation vanishes if any column occurs once. There are at most m^m equality patterns, each surviving one with at most m/2 distinct columns. Hence

    E_rows F^m ≤ m^m K^(−m/2) + N^(−.4+o(1)) ≤ exp(−(1.5−o(1))T^.99),

a contradiction. This argument requires no union bound over U. The two core properties now give the stated Legendre and distance claims. For the latter, both costs between uniform laws on the two cores are ≥.9, and taking square roots of squared Hellinger costs gives a metric bounded above by the square root of total variation.

### Finite check and decision

A finite replay used M=2048, N=M², column primes 101,103,107,109,113,127,131,137 and indexing primes 7,11,13,17,19,23,29,31. With 318 fillers all 92 nonempty sublists of product ≤N passed the bucket capacities, the largest pair agreement product was 1321181 and no row lifted over the full list. This checks the indexing and lifting only.

Park the inference from small support defects, total collision budget and these separate projections alone. Reopen with a constraint using the same bounded integers on products exceeding N, or the occupancy information outside the sparse list.
