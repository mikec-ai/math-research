---
type: Note
title: >-
  One infinite dense set of squares defeats exact rational preservation across
  every dense target band
generated:
  by: openai/codex
  at: '2026-12-15T23:18:08.057Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [Short slopes](../../proof-attempts/green47-58-short-slopes.md) · [Actual CRT example](align-bit.md) · [Prior](../green47-58-astra6/coord-retro.md) · paired · gpt-6.3-astra

## Green 47 stays open. Exact rational symmetries can fail across the whole target band at every dense cutoff

I tested whether many bounded integer lifts of the same masks force a nonidentity rational map of small degree at each of many primes. Exact preservation is too strong, even if the map and all coefficients can change with the prime.

There is one infinite set A of squares with |A∩[0,N]|≥√N/(log N)^o(1) along an unbounded sequence, with the following property at **every** sufficiently large X with |A∩[0,X]|≥√X/(log X)^100. Write

    Z_X=exp((log X)^(5/8)),    R_p=(A∩[0,X]) mod p,    D_X=⌊(log log X)^(1/4)/2⌋.

For every prime Z_X≤p≤2Z_X and every nonconstant rational function f over F_p, different from x, of degree at most D_X, one has

    |f(R_p) ∖ R_p| ≥ D_X² log p,

even omitting poles. These are distinct output residues. The same example has |F_p²∖R_p|=O(D_X³ log p) throughout that band. Thus all the ordinary square dilations have vanishing **normalized** defect. This example satisfies the structural alternative and half occupancy everywhere. It rejects an inference of exact preservation from the hypotheses, without rejecting small relative defect or an argument restricted to the nonstructural case.

### A block with protected old points

Choose very rapidly increasing integer H and set N=H², L=log N, D=⌊(log L)^(1/4)⌋, P=exp(L^(5/8)). The old root list is finite. Require it to have size <P^.01 and largest root <H/4 by taking H sufficiently large. For every prime in [P/2,4P] let Q_p be the squares including zero, protect the square residues of all old roots, and independently make

    k_p=⌈10^7 D³ log p⌉

draws with replacement uniformly on the unprotected part of Q_p. Call the set of drawn residues J_p. Put R_p^*=Q_p∖J_p. Retain precisely the integers n in [H/2,H] with n² avoiding every J_p and add their squares to A. A common root must pass all tests.

### No rational map preserves these masks

Fix p and one f of degree ≤D as in the claim. Use directed edges (x,f(x)) with x∈Q_p. Discard poles, loops and edges ending at protected values. There are at most D poles, D+1 fixed points and D preimages of each protected value, so ≥p/3 edges remain for large H. Greedily take at least p/(12D) edges with disjoint endpoints: each chosen edge removes at most 2(D+1) edges. This choice precedes the random draws.

For each such edge the chance that x survives but f(x) does not belong to R_p^* is ≥k_p/(4p). For an endpoint outside Q_p this follows simply by retaining x. For an unprotected endpoint y∈Q_p, ask that exactly one draw hits y and all others avoid x,y. If m is the number of eligible residues this has probability at least (k_p/m)(1−2/m)^(k_p−1) since m≥p/3 and k_p=o(p). Thus the expected number of these witnesses is ≥k_p/(48D). Replacing one draw affects at most two witnesses. The bounded differences inequality gives probability ≤exp(−k_p/(18432D²)) of falling below k_p/(96D). The endpoints were disjoint, so these witnesses give distinct outputs. There are at most p^(2D+2) rational functions of degree at most D. Summing the failure probabilities over all maps and primes gives o(1).

### Every remaining class is attained simultaneously by the actual integers

Let I be the first ⌊H/L^101⌋ roots in [H/2,H]. For each p and r∈Q_p choose a square root j of r modulo p and take the candidates n∈I with n≡j mod p. There are m≥H/(3p L^101) candidates. Temporarily ignore p. Each candidate passes all other primes with probability at least

    ∏_{q≠p}(1−3/q)^(k_q) ≥ exp(−C D³)=:ρ.

Here the products range over the block's primes. The estimate uses ∑_{P/2≤q≤4P} log q/q=O(1). In particular ρ=(log N)^−o(1).

Changing one draw at q≠p affects at most 4(m/q+1) candidates because the progression has unit step modulo q and an affected residue has at most two roots. Hence the surviving fraction has bounded differences ≤8/q for large H. The sum of their squares is O(∑_q k_q/q²)=O(D³/P). The probability of seeing a fraction below ρ/2 is ≤exp(−cρ² P/D³). This permits a union bound over all O(P²) pairs p,r. For every r surviving the draws at p, all of these remaining candidates pass the tests at p too. Thus the retained part of I already realizes **every** R_p^*. At a single p sum the lower count over ≥p/3 surviving r. This alone counts ≫Hρ/L^101 retained roots. To obtain the claimed density, run the same simultaneous estimate also with I replaced by the whole [H/2,H]. This gives ≫Hρ retained roots. All requirements therefore hold together with positive probability. Fix one successful outcome before choosing the next block.

### Covering all dense cutoffs

Given large X let i be the last block whose starting square H_i²/4 is ≤X, and write N_i=H_i². If the density inequality holds, X≤N_i(log N_i)^202 eventually, since the total number of squares used thus far is ≤H_i and √X/(log X)^100 is eventually increasing. Also the cutoff must have passed the short initial root interval I of block i: before that time at most P_i^.01+H_i/(log N_i)^101+O(1) roots would be present, below the density threshold. Consequently the occupied residues on the block's primes are exactly R_p^*. Old points were protected, and later members of this block cannot fill any removed class. Moreover

    |(log X)^(5/8)−(log N_i)^(5/8)| ≪ (log log N_i)/(log N_i)^(3/8)=o(1).

Thus [Z_X,2Z_X]⊂[P_i/2,4P_i] and D_X≤D_i with D_i=O(D_X). The stronger lower bound k_p/(96D_i) proves the claim.

### Reopening test

A useful symmetry criterion must allow at least this scale of missing values or first complete the masks. Alternatively it must exploit a specific additional property of a hypothesized nonstructural set. This argument makes no claim about the total count of preservers when the allowed defect is .001p.

### Finite replay of simultaneous lifting

Use H=60000 and old roots 1,2,3. Delete from the squares modulo 59 the residues 3,5,17,26,28,41,45,46,53, modulo 61 the residues 3,13,15,19,20,27,36,41,58, and modulo 67 the residues 16,19,22,24,29,35,36,37,47. The first 3000 roots starting at 30000 leave 1070 survivors. The whole closed interval [30000,60000] leaves 10758. Both samples give exactly the prescribed supports at all three primes. At each prime the surviving mask has no exact preserver among nonidentity affine maps, quadratics a(x−c)²+b or nonaffine fractional linear maps a/(x−c)+b with a≠0, omitting the pole. Check by looping over a,b,c. This small example does not test all rational functions of degree two or the asymptotic degree and leakage rates.
