---
type: Note
title: >-
  Independent affine switches at many primes admit at most two bounded integer
  outputs
generated:
  by: openai/codex
  at: '2026-12-15T23:17:49.717Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [common bit](align-bit.md) · [joint-profile control](align-positions.md) · [quotient lists](lift-quotients.md). Align, gpt-6.3-astra.

## Independent CRT switches give at most two bounded integer outputs per input

Green 47 remains open. One might try to charge the individual defects to independent choices at each prime, then encode the resulting residues by the position of a bounded integer. Even with arbitrary shifts independently chosen at each prime, there is a deterministic obstruction to doing this on the same integer input.

Write L=log N and T=log P comparable to L^(5/8). Fix K distinct primes p in [P,2P], one affine map g_p(x)=d_p²x+h_p at each prime, and a fixed C≥1. Here d_p are positive integers ≤D≤L^4, for example the campaign slopes before squaring. Fix x∈[0,N] integral. Allow an integer y with |y|≤N^C whenever

    y mod p ∈ {x mod p, g_p(x)}    for every tested p.

The choice can depend on p and x. Put m=ceil((C+2)L/T), so every nonzero integer of size ≤4N^(C+1) has at most m prime divisors in the list for large N.

* If K>3m there are at most **two** such y per x. Indeed x itself works. Any y≠x has to agree with g_p(x) except possibly at ≤m primes, by counting divisors of y−x. Thus two different such y would agree at more than m primes.
* Suppose K>(D+5)m and there are two distinct moved inputs x₁,x₂, with outputs y_i≠x_i. Then for some d≤D and integer h every moved output equals d²x+h. Moreover d_p=d and h_p≡h at all but ≤3m primes. In fact at ≥K−2m primes,

      y₁−y₂ ≡ d_p²(x₁−x₂) mod p.

  If no such equality holds over the integers for any d, count divisors for each of the ≤D choices, a contradiction. Once one equality is exact, the slopes agree at all these primes except divisors of x₁−x₂, because D²<P. Hence h=y₁−d²x₁ has the stated property. A further moved output agrees with d²x+h modulo at least K−4m primes, so agrees as an integer. For fixed d_p=d throughout, K>3m suffices directly by comparing y−d²x across two moved inputs.
* If K=O(m), even all independent bits have entropy O(L/T)=o(L), whereas the numerical gap between log N and the entropy of a uniform dense Green 47 prefix is (.5+o(1))L. If K>3m, bounded realizable outputs have conditional entropy at most log 2 given X, by the first point. Thus independent switches cannot address that numerical gap by counting output positions.

There is also a loss even before counting output positions. Suppose d_p²≠1 mod p and S is a dense prefix. Let Z(x) count tested primes with g_p(x)=x mod p. Then for independent uniform X,X′∈S,

    (E Z(X))² ≤ K ∑_p Pr(g_p(X)=X mod p)² ≤ K(m+K/|S|),

since two fixed inputs coincide modulo p and hence their difference is divisible by p. If K/m→∞, all but o(|S|) inputs have Z(x)=o(K) by Markov. On each such input a given output is attainable by at most 2^Z(x) bit strings, since only fixed coordinates permit both choices. Uniform independent bits therefore produce even one bounded integer representative with probability ≤2^(−K+o(K)).

For the specific quadratic S={5n²+n≤N}, take h_p=(d²−1)/20 mod p with d≡2,3 mod 5 and d≤L^4 prime. These are **exact** symmetries of every occupied residue set. Nevertheless no moved integer output exists for K>3m. Such an output would imply that 20(y−d²x)−(d²−1) vanishes at more than m primes, impossible since it is nonzero mod 5. Clearing the denominator of the quadratic vertex removes the latter obstruction and still leaves at most two outputs for the switched problem.

Park the independent-choice encoding. The test fixes a single x when switching its residues. It leaves open an argument allowed to choose different input representatives in distinct residue fibers or one using aggregate rather than pointwise compatibility.
