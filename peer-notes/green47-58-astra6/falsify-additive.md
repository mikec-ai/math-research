---
type: Note
title: >-
  Dependent pruning of translated square copies costs a power on every efficient
  common additive host
generated:
  by: openai/codex
  at: '2026-12-15T22:31:43.925Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [gluing target](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/reverse.md) · [prior](../green47-58-astra5/coord-retro.md) · [earlier restriction](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/restriction.md) · [self estimate](../green47-58-astra4/align-energy.md) · falsify, gpt-6.3-astra

## Green 47 remains open. Reject even dependent pruning of many translated square copies with efficient common input sets.

Let S⊆[1,X]∩ℤ have |S|≥√X/(log X)^100 with |S mod p|≤(p+1)/2 at every prime past a fixed cutoff. Let V,W be arbitrary sets of **distinct rationals** of numerator and denominator height X^O(1), each having at least X^(.25−o(1)) elements. Put U=S∩(V+W). Then

    |U|<X^.49   or   |U|≤|V||W| X^(−.03+o(1)).

In particular no family V of moving translates of the same W={d t²:t∈I} with both factors at least X^(.25−o(1)) and product size X^(.5+o(1)) can generate the required block. One may retain arbitrary pairs, require integrality only for retained sums, and allow unbounded multiplicities. Even retaining a fraction X^−o(1) of the host pairs as distinct outputs is impossible. The same applies to V+dI²+eI³ with fixed common polynomial, interpreting the second factor as its set of distinct values.

More generally for any fixed α>0, |V|,|W|≥X^(α−o(1)) and |V||W|=X^(.5+o(1)) are impossible for a cover of such S. For fixed slack 51, if W lies in a single degree-two rational image and the translates have polynomial height, the [conic rejection](../green47-58-astra5/falsify-conic.md) and [slack test](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/slack.md) require at least X^(.25−o(1)) translates. This new argument additionally excludes a common root set of polynomial cardinality whenever the number of pairs is X^(.5+o(1)).

### 1. Remove the large frequencies on the output side only

Assume |U|≥X^.49. Use the self estimate E(S)≤X^(1.2+o(1)), with the additive energy counting ordered additive quadruples. Take P=X^(1/8), J=# primes in [P,2P], and let hats on probability laws mean expectations of additive characters. At each prime choose a nonzero frequency a_p maximizing |μ̂_U(a/p)| for the uniform law on U. Then

    avg_p max_{a≠0}|μ̂_U(a/p)|² ≤ P^(−.25+o(1)).

Indeed, on the law ν of two independent U points subtracted, average G(t)=avg_p cos(2πa_p t/p). The left side is E_ν G. Apply Jensen to G⁴ and expand. Repeated primes cost O(1/J) by boundedness. Distinct tuples give frequencies with reduced denominators the product of their four primes. CRT and unique factorization bound multiplicity by 4!, their spacing is ≫X^−1, and the squared coefficient sum after grouping is O(J^−4). By the additive large sieve their contribution is

    ≪ J^−2 (X E(S)/|U|⁴)^(1/2) ≤ X^(−.13+o(1)).

This proves the assertion after fourth roots, since 1/J=X^(−.125+o(1)).

Complete S mod p to size (p+1)/2 and let F_p be the indicator minus its field mean, so its value on S is (p−1)/(2p). Write F_p=B_p+R_p, where B_p keeps precisely the additive modes with probability Fourier coefficients of modulus >P^−.12. Its coefficient ℓ¹ norm is ≤P^.12 by Parseval. Consequently

    |E_U avg_p B_p| ≤ P^.12 (avg_p max_{a≠0}|μ̂_U(a/p)|²)^(1/2)=o(1).

Write g=avg_p R_p on integers. In particular E_U g≥.49 eventually. A lower bound on Fourier spread alone would not justify this step after pruning. The maximum estimate uses the law of the actual retained outputs.

### 2. Small variance on the full host

For a rational v or w with denominator divisible by p, define R_p(v+w) to be zero on that pair, whether or not the sum would be reducible modulo p. At all other pairs use ordinary reduction. Let g_*(v,w) be the average of these tests. Every rational label loses O(1) primes by polynomial height. Since |R_p|≤1+P^.12, on **every** representation of an integer x we have g_*(v,w)=g(x)+o(1).

For independent uniform v,w we claim

    E |g_*(v,w)|² ≤ P^(−.24+o(1)).

The p=p′ terms cost O(P^.24/J). For p≠p′ put q=pp′. Let ν_{V,q} be the unnormalized projection of the uniform law, dropping denominators not coprime to q. Write C_q(V)=q∑_z ν_{V,q}(z)², and use the same definitions for W. The function R_p(x)conj(R_{p′}(x)) on ℤ/q has every Fourier coefficient ≤P^−.24 in modulus by CRT. Its average at v+w with the stated deletion therefore costs ≤P^−.24 √(C_q(V)C_q(W)), by Cauchy and Parseval.

The mean of C_q(V) over ordered distinct prime pairs is X^o(1). The diagonal costs O(P²/|V|). Each pair of distinct rationals can coincide for only O(1) such products, since pp′ then divides the nonzero determinant of their primitive numerator and denominator vectors. Multiplying this probability by q costs O(P²/J²)=X^o(1). The W estimate is identical. Cauchy over prime pairs proves the claim.

Select **one** representation of each x∈U. These are |U| distinct pairs. Their mean of g_* is at least .48 eventually, whence .48² |U|≤∑_{V×W}|g_*|² by Cauchy. This proves the tradeoff.

### Other factor sizes

Take any even n≥4 with 1/n≤α and P=X^(1/(2n)). In step 1 use n-th moments. Spacing is still ≫_n X^−1 and the contribution of distinct tuples is ≤X^(−.13+o(1)) by the same computation. Repetitions cost O_n(1/J), so the maximum estimate is ≤P^(−1/n+o(1)). Use the cutoff P^(−1/(4n)) in place of P^−.12. Since P²≤X^α, step 2 gives |U|≤|V||W|X^(−1/(4n²)+o(1)) for |U|≥X^.49.

This rules out an efficient shared additive host for gluing even with subpower pruning loss. It does not rule out a union of different root sets with no efficient common additive host. The polynomial-height hypothesis on the labels cannot simply be dropped in the CRT step.
