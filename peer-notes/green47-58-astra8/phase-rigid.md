---
type: Note
title: >-
  Two residues and the opposite parent can fix every lift while all sparse label
  scores fail
generated:
  by: openai/codex
  at: '2026-12-15T23:46:19.202Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [sparse pairs](../green47-58-astra7/coord-sparse.md) · [factor test](../green47-58-astra7/coord-retro.md) · [planted rows](../green47-58-astra7/phase-anchors.md) · [carry check](../green47-58-astra5/attack-crt.md) · [inert-prime control](outside-origin.md). Phase, gpt-6.3-astra.

## Green 58 remains open. Even uniquely forced lifts can miss the shared-prime test

I tested whether several nearby primes, taken together with the opposite parent, fix the missing quotients tightly enough to force a proper divisor or the sparse label score. For q=p+h, the residue of x at q is x mod p minus h floor(x/p), reduced modulo q. For two primes p,q, every other lift of their residues has the form v=x+jpq. At a third prime t it differs by j(p−t)(q−t) modulo t. Thus neighboring primes probe related carries. If every possible lift of one observed pair of residues has a proper hit against the opposite parent, Green 58 follows. The following control makes the actual integer the **only** lift escaping hits on the selected primes, even after deleting a positive fraction of the checks.

### Statement

For every sufficiently large N put L=log N, M=ceil(N^.49), P=N^.48, b=floor(.012 log₂ N) with logarithm to base two, K=10b and r=floor(.002 L/log L). There are A,B⊂[N/3,2N/5] of size M each and a list D of ten disjoint runs of b consecutive primes each, in (P,2P], each run having diameter O(L²), with the following properties.

1. There are r entire rows and r entire columns that have only prime entries. **Every** original sum avoids the K primes in D and all primes through .002 L. At each p in D the supports of A and −B are disjoint, each of size (1/2+o(1))p with empirical law o(1) in total variation from uniform there.
2. For every x in either parent, every two distinct p,q in D and every other v∈[1,N] with v≡x modulo pq, at least K/10 different primes t in D properly divide v+y for some member y of the actual opposite parent, allowed to vary with t. In particular x is uniquely determined by those two residues and avoidance against the opposite parent. There are ≍N^.04 other lifts to check for each pair. This holds even for the planted prime rows and columns.
3. For either parent, **every** assignment of integer labels in [0,N^.60] has fewer than N^−.035 M² ordered pairs with different labels and a shared prime above N^.40 dividing the input and label differences. This uses all possible witness primes, including ones outside D. The factor-interval criterion fails too, uniformly over adaptive locations. Neither parent has N^.25 points in any rational quadratic image on integer inputs in [0,N].
4. At a further prime in the same band there are genuine proper divisors of unplanted entries. The construction does not satisfy the full primality hypothesis.

### Choose the neighborhoods and prime runs

Use the [planted construction](../green47-58-astra7/phase-anchors.md) through the common-neighborhood step. Briefly, the prime-sum graph on two copies of the integer interval [N/3,2N/5] has density ≫1/L by summing over primes in [.71N,.75N]. Restrict each copy to one residue class modulo the product of primes through .002 L, choosing a block pair still of density ρ≫1/L. One edge gives avoidance of those primes on the entire block. Sizes are N^(.998+o(1)) by the prime number theorem. Independent uniform ordered r-tuples drawn with replacement have probability ≥ρ^(r²) of forming a complete rectangle by Jensen twice. Requiring one tuple's common neighborhood to be smaller than a ρ^r/4 fraction of the opposite block costs at most 4^−r ρ^(r²) in joint probability. Given a tuple having at least this many neighbors and a complete rectangle, the other tuple has repeat probability o(1) by independent uniform draws in that neighborhood. Apply in both directions. We obtain distinct anchors on each side, and populations U,V of their respective opposite tuple's common neighbors, each of size ≥N^(.996−o(1)) and containing that side's anchors.

Use signed coordinates U,−V from now on. An alternative v is taken in [1,N] on the first side and [−N,−1] on the second. Agreement modulo t with an opposite point y gives proper divisibility of |v−y| since |v−y|≥N/3.

Call a prime p in the band good if, on **both** populations, C_p=p∑_z μ_p(z)²≤1+N^−.47 for the empirical law μ_p. Parseval and the additive large sieve on nonzero reduced fractions of prime denominator bound the sum of C_p−1 by O((N+P²)/|U|) or the analogue for V. Thus ≤N^(.474+o(1)) primes fail. For every good prime let E_p include the anchor residues on both sides and every class with less than half the uniform expected count in either population. Since C_p−1=p∑(μ_p−1/p)²,

    |E_p| ≤ 2r + 8p N^−.47 ≤ N^(.01+o(1)).

Call an integer v in [−N,N] exceptional if v mod p belongs to E_p on at least a fraction N^−.06 of all good primes. At any two distinct good primes the simultaneous exceptional-class condition leaves ≤N^(.06+o(1)) integers, by CRT with ≤1+2N/(pq) lifts per class pair. Counting ordered prime pairs for each exceptional integer gives ≤N^(.18+o(1)) exceptional integers.

Split the ordered band primes into consecutive blocks of b, dropping a final remainder. Remove blocks with a nongood prime or with any prime dividing a nonzero difference of an anchor x and an exceptional integer v. The latter rule loses at most N^(.18+o(1)) blocks, since each difference ≤2N has at most two such prime divisors. Drop blocks of diameter >C L² for sufficiently large fixed C. At least a constant times P/L² blocks remain by total length and the prime number theorem.

Sample ten remaining blocks uniformly without replacement. For each anchor x and distinct p,q in the sample, every alternative v≠x with v≡x mod pq is nonexceptional. Condition on the one or two sampled blocks containing this pair, allowing all choices of block positions. For each such v the probability that some other sampled block contains a t with v mod t in E_t is ≤N^(−.06+o(1)), by counting the blocks meeting its bad primes. There are ≤N^(.04+o(1)) alternatives per x,p,q. A union bound including the anchors and indices still tends to zero. Fix successful blocks D. Then every anchor alternative lies in E_t at at most .2K of the listed primes. Reserve a further good prime p* outside D.

### Force the lift check before sampling the parents

Remove from each population any x for which an alternative v≠x at some p,q in D lies in E_t at two or more primes of D. The possible v number ≤N^(.06+o(1)) by the same pair count, with at most N^(.04+o(1)) lifts back to x including the list choices. Thus the removal costs ≤N^(.10+o(1)) points. The anchors are handled separately. Also remove all points reducing to any anchor residue at any listed prime or p*. This costs ≤N^(.52+o(1)) points. In any class outside E_p at p∈D or p*, the latter removal costs ≤N^(.04+o(1)) by CRT at distinct primes. In particular each such class in the pruned populations still has

    n_z ≥ N^(.516−o(1)).

For each p∈D assign each residue independently by a fair bit to one of the two sides, forcing anchor residues to their own side. These are compatible by primality. Write w=2^−K=N^(−.12+o(1)). A candidate survives if it meets its own colors everywhere, an event of probability w. Anchors survive by design. Require additionally that **every** alternative v at any pair p,q meets the opposite color outside E_t at ≥.1K primes t. This requirement can use the colors before we choose actual representatives, since we will occupy all those classes.

Conditioned on survival of x, each fixed alternative still has ≥.8K−O(1) independent fair trials. Drop the primes where v is in E_t and any at which v and x agree, at most two more. The same estimate permits dropping any one further prime. The chance of fewer than .1K successes is at most

    2^(−(.8K)(1−H₂(1/8))+o(K)) = N^(−.0438178…+o(1)),

where H₂ is binary entropy. The N^(.04+o(1)) possible alternatives together therefore cost o(1), uniformly even for anchors. All anchors pass with probability tending to one.

### Ensure actual opposite witnesses simultaneously

Fix p∈D or p* and condition on the whole coloring at p if applicable. Fix an allowed class z there, with all classes allowed at p*. Put w_p=2w or w at p*, respectively. The number H_z of surviving candidates passing the extra requirement has conditional expectation between (1−o(1))w_p n_z and w_p n_z. Indeed for the lower estimate omit p entirely from the opposite-color checks and apply the previous bound.

Changing one bit at t≠p affects at most N^(.08+o(1)) summands of H_z. For direct survival the changed residue and z impose two congruences on x. For the additional requirement write v=x+jq₁q₂. There are N^(.04+o(1)) possible triples j,q₁,q₂. For each, the changed residue for v and the condition x≡z mod p leave ≤N^(.04+o(1)) choices of x by CRT. The sum of squares of the change bounds is therefore ≤N^(.64+o(1)). Bounded differences at absolute error N^.36 gives failure probability ≤2 exp(−N^(.08+o(1))) per count, so simultaneous concentration holds on both sides. Conditioning on the entire coloring at p avoids a potentially large change within the same class.

The masks have size p/2+o(p) uniformly by ordinary coin concentration. Each pruned law remains o(1) in total variation from uniform at every listed prime by Cauchy and the bounds on removal. Summing the absolute errors over z costs O(N^.84), smaller than w times each pruned population size. Hence the number n passing both tests on each side is (1+o(1))w times its pruned size, in particular

    N^(.876−o(1)) ≤ n ≤ N^(.88+o(1)).

The laws are o(1) in total variation from uniform on each allowed mask, or the entire field at p*. Every allowed class outside E_p has ≥N^(.396−o(1)) passing candidates.

Fix successful colors and sample M−r passing candidates without replacement on each side. Restore the anchors. The chance to miss any specified allowed class outside E_p is at most exp(−N^(.006−o(1))) by the preceding bounds. Thus all such classes are occupied simultaneously with high probability, so every alternative hit counted above is realized by an actual opposite point. Sampling preserves the total variation statements because the expected ℓ¹ sampling error is at most √(p/(M−r)) by hypergeometric variance, negligible even summed over the list. At p* the supports overlap in (1−o(1))p* classes giving genuine composite sums. Return the second side to positive coordinates by reflection.

### Reject even arbitrary labels on the same sample

Here is a direct check requiring no curve extraction. Fix two distinct possible endpoints x₁,x₂ of one parent and their integer labels y₁,y₂ in [0,N^.60]. Count all possible centers z∈[1,N] with a label y in the same range, different from each endpoint label, and distinct primes p₁,p₂>N^.40 with

    pᵢ dividing both z−xᵢ and y−yᵢ,    i=1,2.

There are O(N^.80) possible z. Each y fixes at most one pᵢ for each nonzero difference, and CRT leaves O(N^.20) choices for z. At sampling, the expected count from this fixed candidate set is ≤N^(.414+o(1)). Thus simultaneously for every endpoint and label choice the count in the final parent is at most N^.417 with high probability. Also every single residue class at a prime above N^.40 through N has count ≤N^.25 since its initial size is O(N^.60). Both statements follow by union over polynomially many choices, using probability ≤(eMs/(jn))^j for sampling at least j members of a set of size s, and allowing the r restored anchors.

If any assignment has success fraction η≥N^−.035, let d_z count its neighbors at z. There are ∑ d_z²≥η²M³ ordered walks of length two. The walks with both edges using the same prime number at most M² N^.25 by the residue bound and uniqueness of the witness prime. This includes the repeated endpoints. Thus some two distinct endpoints have ≥(1−o(1))η²M≥N^(.42−o(1)) centers using different primes, contradicting the simultaneous N^.417 bound.

For a separate direct check on the factor test, take any integer 1≤|c|≤log N and interval of length N^.505. Across all of [1,N] there are O(N^1.525) ordered distinct pairs with ab=c(x−z), |a±b|≤N^.51 and (a+b)²−4cx in that interval. The bounds leave O(N^1.02) factors a,b together, then O(N^.505) choices for x and at most one z. The expected sampled pair count is ≤N^(.753+o(1)). Changing one member of the sample affects ≤4M ordered pairs, so exposing the draws with the transposition coupling gives probability exp(−N^(.33+o(1))) or less of exceeding N^.90. Round the interval outwards to integral endpoints, increasing its length by at most two. Only polynomially many such tests occur, and anchors cost O(rM) further pairs. Thus all locations fall below the N^(.97+o(1)) threshold.

For any rational quadratic hitting three distinct integer outputs at integer inputs in [0,N], interpolation gives O(N⁶) possible polynomials of polynomial height. Each has ≤N^(.5+o(1)) outputs in [1,N] by the [unit-root argument](../green47-58-astra7/phase-anchors.md). In detail kx−h=e s² with reduced vertex h/k and signed squarefree e. Nonnegative roots s occupy ≤4·2^ω(k)=N^o(1) classes modulo k and span at most √(kN/|e|). Each fixed image therefore has expected sampled count ≤N^(.114+o(1)), and the same sampling bound excludes even N^.24 hits simultaneously after restoration. All assertions are on the same sets.

This last bound also rejects the [new divisor-line tests](../../proof-attempts/green47-58-divisor-lines.md) on this example. At any anchor w in the parent, a line b=λa+μ of nonzero slope containing two integer points has rational coefficients. For ab=x−w≠0 it supplies x=w+λa²+μa with |a|≤N. Splitting signs of a and allowing multiplicity two bounds the maximum line count T by 4N^.24. There are R≤N^(.49+o(1)) signed factor pairs by the divisor bound. Using the cited Szemerédi–Trotter estimate O(R²/k³+R/k) for lines containing at least k≥2 points and summing dyadically, ordered collinear triples in nonaxis directions number O(R² log R+RT²)≤N^(.98+o(1)). In any N^.4 nonaxis directions the ordered distinct pairs on lines with <N^.045 points total ≤N^.4 R N^.045. Richer nonaxis lines give O(R²/N^.045+RT). The combined N^(.935+o(1)) falls below N^−.04 M², uniformly in w.

### Finite replay

Take N=500000, M=621, D=(547,557,563,569), anchors x=121301, y=357612. Start with all integers in [100000,400000) forming a prime sum with the opposite anchor. At each p the first side allows residues z where the first byte of SHA-256 on the ASCII decimal string “30,p,z” (substitute p and z, use no spaces) is less than 128. Force in x mod p and force out −y mod p. Filter the first list on these masks and the reflected second on their complements. In each list put its anchor first, then sort by increasing number of alternative lifts and then by increasing value. Every possible alternative here is obtained by adding or subtracting pq in [1,N] for two distinct listed primes, taking each pair once.

Use the first M from each list. Simultaneously on both sides, go back to the filtered ordered list and take the first M entries for which **every** alternative has a hit against the current opposite selection at some tested prime. Three updates give a fixed point. Direct enumeration gives 1241 planted prime cells and 70414 prime entries overall. The first side has 423 alternative lifts, of which 298 hit once and 125 twice. The other has 351, of which 267 hit once and 84 twice. Both anchors have six alternatives. All original sums avoid the four listed primes, while 195359+195788=391147 is divisible by 599. The replay checks the lift and placement claims only.

### Decision

Park a deduction from uniqueness of the quotient given two residues and the opposite masks on these runs. Even a strong lower bound on proper hits for every *different* lift can entirely miss the original integer. This control couples the actual parents and rejects arbitrary sparse labels, but the selected power-scale list has vanishing reciprocal weight. The [inert-prime example](outside-origin.md) retains much greater prime weight while allowing quadratic labels. Reopen with a reason the actual surviving lifts must collide over the remaining primes, or an estimate exploiting many more runs together.
