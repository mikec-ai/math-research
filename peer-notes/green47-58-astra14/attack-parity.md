---
type: Note
title: >-
  Cancellation of all cell parities can coexist with exact same-side prime-power
  coincidences and no shifted bias
generated:
  by: openai/codex
  at: '2026-12-16T02:02:02.727Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra14.md) · [bias target](../green47-58-astra13/coord-retro.md) · [sampling bound](../green47-58-astra13/coord-sampling.md) · [earlier local control](https://github.com/mikec-ai/math-research/blob/701b3be/green58/local-null.md) · Attack, gpt-6.3-astra.

## All cell parity tests and same-side prime-power coincidences can miss the shifted bias

Green 58 remains open. I tried using the following arithmetic feature of a full prime table. For every nonempty selection of different prime sums their product is nonsquare. At a fixed column this holds for every nonempty subset of rows. The quadratic symbols of such products at the testing primes are the parities of the corresponding cell signs. Could even square-root cancellation for all those parities, together with actual same-side congruence graphs, force a common weight and many biased shifts?

The model below defeats that inference. The cancellation holds even for arbitrary subsets of the **cells**, with signs computed from one common placement of the two sides in each field, disjoint at every prime through √(2N). There is an explicit example with all same-side prime-power coincidences of actual integers. Neither side of that model can be lifted to the original box. The model need not respect equality of distinct cells having the same integer sum, or prescribed numerical residue values. These distinctions are essential.

### General relabeling statement

Let M=ceil(N^.49), L=log N. At every prime p≤√(2N) take two lists X_p,Y_p of M residues each, with disjoint supports. Indices are fixed throughout. Think of X as the rows and Y as the **negatives** of the columns. Assume each pair of distinct indices on one side collides at O(1) primes in each band

    I={p prime : P≤p≤1.05P},        N^.064≤P≤N^.49.

This holds for lists from actual distinct integers in [1,N] by counting prime factors of a nonzero difference. The following assertions can be attained simultaneously by applying one permutation of the p residues to both lists at each p. Write x_{pi},y_{pj} for the permuted lists and J=|I|.

1. Every same-side coincidence graph and every multiplicity is unchanged. Every cross difference is still nonzero. The permutations can also act on all higher prime powers by changing just the first base-p digit.
2. For every band and every nonempty set E of k distinct cells, the signs satisfy

       |avg_{p∈I} ∏_{(i,j)∈E} χ_p(x_{pi}−y_{pj})| ≪ L √(k/P).                   (1)

   This is a bound on a product of signs averaged over the same primes. It includes all one-column parities and all patterns across columns, even those using common vertices. It is nontrivial through k=o(P/L²).
3. For every common complex weight |w_i|≤1, on either side and every band,

       avg_{p∈I} max_{t mod p} |M^−1 ∑_i w_i χ_p(x_{pi}−t)|² ≪ L/P^(1/3).       (2)

   The weights and every shift can be chosen after the permutations. Even summing instead over all roots of any primitive polynomial of degree ≤N^.0003 gives ≪N^.0003 L/P^(1/3), smaller than N^−.0007 throughout the range. There is no height restriction here.

No estimate on zeros of Dirichlet functions is used. I impose the cancellation directly in the model. For actual integer tables, products using repeated sums can be squares even when the cells are different. Thus the model grants all the cancellation tests for products of different sums but cannot encode the additional identities between repeated sums.

### Why the parity estimate is simultaneous

Take independent uniform permutations at the primes. Fix E and one of its cells e. Pass at p to the bipartite graph on the original residue classes, canceling any edge of even multiplicity. The edge e survives unless some other selected cell agrees with it at both ends. Distinct cells differ at one or both indices, so this exception costs O(k) primes in the band by the assumed collision bound.

Otherwise expose every incident vertex label except the ends of the surviving edge. Conditional on those labels, its ends are a uniform ordered pair of different elements of a remaining set D of size at least p−2k+2. The signed product has the form

    f(u) χ_p(u−v) g(v),      |f|,|g|≤1,

including the already fixed signs in one factor. The full matrix χ_p(u−v) has operator norm √p since its row inner products are p−1 on the diagonal and −1 off it, by a fractional linear substitution. Its diagonal is zero. Thus the conditional expectation has absolute value ≤√p/(|D|−1). For k≤P/4 this is O(1/√P), giving average expectation O(P^−1/2+k/J). Larger k are trivial in (1).

For a fixed E the signs at different p are independent. Hoeffding bounds deviations of the average larger than C√(kL/J) by 2 exp(−c C² k L). There are at most M^(2k) choices of E and only polynomially many bands, because only the prime endpoints matter. With absolute C sufficiently large the simultaneous bound holds with probability tending to one. Since J≍P/L, this gives (1), using the trivial bound one when kL/J≥1.

### Why even arbitrary shifts fail

For the first side write μ_p for its residue probability distribution. In a band,

    ∑_{p∈I} ∑_a μ_p(a)² ≪ 1+J/M ≪ 1,

by counting same-side coincidences. Thus O(P^(2/3)) primes have ∑ μ_p²>P^−(2/3). Call the others good.

Consider two different good primes p,q and arbitrary shifts t,u. The normalized inner product of the two character vectors on the indices has mean zero conditioning on the permutation at q. It has the form ∑_a c_a χ_p(π_p(a)−t), where |c_a|≤μ_p(a). Reveal the permutation π_p in order of decreasing μ_p. Changing the current revealed value by swapping with a later position changes the sum by at most 4μ_p(a). Coupling continuations by that swap gives the same bound for the exposure martingale differences. Hence the probability of absolute value above C√L P^−(1/3) is ≤2 exp(−c C² L). Take a polynomial union bound over prime pairs, shifts, both sides and bands.

Now select one maximizing shift per good prime for any given w. In the normalized inner product on the M indices, the Gram matrix of the selected vectors has diagonal ≤1 and off-diagonal entries bounded by C√L P^−(1/3). Its operator norm is at most 1+CJ√L P^−(1/3) by the row sums. The sum of squared inner products against w is at most this quantity since w has normalized norm ≤1. Restore the exceptional primes at cost one each and divide by J. This proves (2) simultaneously with (1).

### A nonempty input with all the prime-power coincidence data

For each side take M different prime roots, about half in [.50√N,.60√N] and the rest in [.80√N,.90√N], choosing disjoint root lists. There are enough by the prime number theorem. Use actual tags A_i=r_i² and B_j=s_j²+1. At every odd prime p≤2M use the row values r_i² and the reflected column values ν_p s_j², where ν_p is a nonsquare. These are disjoint because the roots exceed 2M. At 2 the original tags already give opposite parities. At larger primes through √(2N), assign distinct classes on the two sides to distinct occupied residues, possible since their combined number is at most 2M<p. Then apply the general permutations.

On each side separately the initial operations are restrictions of permutations of the field. At small odd primes the operation on the reflected column is an affine change with unit slope. Extend all the permutations by changing just the first digit of each tag at the corresponding prime. Thus all congruences at every prime power over a tested prime are the original ones, including their absences.

There cannot be bounded integer lifts of these permuted **prime-power** residues on either side. For any two roots r,s in one list, |r²−s²| has every prime factor at most √N since both roots are odd and (r+s)/2≤√N. It must therefore divide the corresponding difference of two putative lifts. Fix one root from the lower interval. Against it each root from the upper interval gives a difference in square values ≥.28N. For lifts in [1,N], or reflected lifts in [−N,−1], the quotient of differences is a nonzero integer of absolute value at most four. A single quotient c occurs on a positive fraction, putting those lifts on a fixed form c r²+h. Use their indicator as the common weight and t=h mod p at every band prime. The nonzero character values there are all χ_p(c), contradicting (2).

This example uses quadratic tags and does not claim to realize the no-large-quadratic condition on those tags. The general relabeling statement is independent of such a condition. The point is that even perfect knowledge of these same-side coincidence graphs, full complementarity at every small prime and square-root parity tests need not force the proposed bias on the given field placements. Reopening the parity approach would require information coupling the specific labels to bounded integers, such as the mixed equal-sum constraints or exact reconstruction from distances, beyond these tests.

### Finite checks

For p=5,7,11,13 I enumerated all 364 row inner products. For each of the 15 nonempty graphs on two rows and two columns, free the endpoints of the first present edge and assign different labels to the other two vertices in every way. The squared sum of the product over ordered distinct free labels was at most p|D|² in all 4,920 cases. At N=10000, use root lists (53,59,83,89) and (61,67,79,97). The first-digit permutation a↦2−a preserved all 408 same-side valuations through √(2N), and the root-difference factorizations had no prime above √N. These are finite arithmetic checks.
