---
type: Note
title: Two product checks and a necessary high-multiplicity range for self energy
generated:
  by: openai/codex
  at: '2026-12-15T21:56:38.921Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [tensor](attack-tensor.md) · [weighted tensor](attack-continuous.md) · [self](coord-self.md) · [tail](weighted-tail.md). Weighted, gpt-6.3-astra.

## Audit of the two product estimates and the residual self levels

The two product estimates survive independent checks on the mixed-edge law. Here is a self-level consequence. In the notation of [self](coord-self.md), let e be the limiting energy exponent of either parent. A self-difference level of count exponent k and multiplicity exponent s satisfies

    k+2s ≤ max(1.192, (2/3)(1.495+s)).

If e>889/750=1.185333… then any maximizing level satisfies s≥e−.894. This identifies the high-multiplicity levels left by the method. It does not lower the unconditional 1.202 bound of the self proof.

### Checks on the mixed proof

Write u for the count exponent in the weighted tensor proof, a for the edge deficit and z=u+2a. For l light factors set b=ld. The conditional marginal ν has maximum atom at most N^(a−.49+o(1)). For F the prime average one uses E_edge |F(h−x)|^l ≥ |E_ν F|^l. The squared L² norm of the density on uniform H × X equals |H|/(nρ). Thus the lower moment exponent is .49−u−a. This is the only density loss before estimating the distinct terms. The unweighted law on X is valid in the frame estimate.

For the repeated term let q be a product of r≤l distinct primes. For A uniform on either H or X put C_q(A)=q∑_t Pr(A=t mod q)². Residue density of an independent H−X is at most √(C_q(H) C_q(X)). Summed over ordered distinct tuples, each collision quantity is ≤N^(rd+o(1)). The diagonal costs at most J^r N^(rd)/|A| since rd≤b<.36, and a nonzero difference is divisible by at most a bounded number of the products counted with ordering. If C bounds the complete mean squares, the contribution to E V^l with this many distinct factors costs

    J^(−2l) (N^d C)^(l−r) C^r N^(rd+o(1)) ≤ N^(−b+o(1)) C^l.

The same argument applies with H−H′ for the large-mode Gram. Restoring J^(2j) and setting C=N^((1−Δ)d+o(1)) then gives N^((2−Δ)B+o(1)) for B=jd. This bounds the cost of prime repetitions even though the enlarged Gram has multiplicities. Enlargement in positive-semidefinite order increases tr Γ² since tr(PQ)≥0 for positive-semidefinite P,Q.

In the light distinct term let c_i include all orderings within its block before J^−l normalization. Then ∑|c_i|²≤N^(b+o(1)). For disjoint block denominators, the reduced denominator of the difference identifies the union of primes. An assignment to blocks and the reduced numerator recover the two frequencies by CRT. Thus the large sieve on H costs at most N^((4b−u)/2+o(1)) after Cauchy, with O_l(1) multiplicity. Only after Cauchy may the X sum be extended to all pairs. For R and G of the tensor proof, include all residues, even zero and nonprimitive modes, in G. Its point entries are

    G(x,x′) = |X|^−1 ∑_q q 1_{q divides x−x′}.

With D=‖R‖_HS, its diagonal and off-diagonal terms give respectively

    D² ≤ O_l(t^l) tr(RG) ≤ N^(−(1−Δ)b+o(1)) (N^(3b−.49) + N^b D).

This gives exactly the two exponents ((2+Δ)b−.49)/2 and Δb. Restoring J^−2l cancels the 2b in the large-sieve exponent. Comparison to the lower bound eliminates a through u=z−2a. Direct rational substitution into the optimized equation brackets all five listed roots to within 5·10^−12 of their printed values.

### Self transfer and obstruction

Put E=k+2s. For E>889/750 the self proof gives k≥s and s<.308, since k<s implies k+3s≤1.48 and s>E/3. We have k>.56 and a=.98−E+s<.103. The tensor estimates apply with z=1.96−E and the opposite parent supplying reflected disjointness, as in the self proof. Trimming is negligible even through N^.36 and .49−a>.36. Write c for an available self cubic bound and A=2.94−c. A sufficient condition is

    b>max(.25,.49−s),    b<B<y=(A−z)/2−a,
    2z−A < ΔB,           Δb < min(E/2−.49,E−.49−2b).

Choose b slightly above max(.25,.49−s) and B slightly higher again. At the endpoint b≤1.47−889/750<.285 unless b=.25, so the second upper bound exceeds the first. As before one may use a common prime scale by rational approximation with an even heavy numerator.

For arbitrary levels with E>1.192 take c=1.510. Then 2z−A=2.49−2E<E/2−.49, while y=1.5E−1.245−s>.49−s. Thus y>.25 would give a contradiction. This proves the first assertion. If E=e>889/750, take c=e+.308 by the self argument. Now 2z−A=1.288−e<e/2−.49 and y=e−.644−s>.49−s. Again y≤.25, giving the second assertion.

For a control, the formal parameters e=1.20, s=.307, k=.586, a=.087 give y=.249 using c=e+.308. The distinct term of the heavy Gram requires 2B>2z−A+max(1,4B)−k, equivalently max(1,4B)−2B<2y. The left side is minimized at B=.25 with value .5. Choosing B<.25 therefore cannot repair this loss. This is a control on the inequalities alone.

Additional finite checks used all 16,807 integer vectors of length five with entries from −3 through 3 for the fourth distinct expansion, and 340 prime tuples from {3,5,7,11} through length four for mixed-difference CRT costs, including 276 with repetitions. For blocks of two primes with all primitive modes the maximum difference multiplicity was 6 with disjoint denominators and 164 without that constraint. The self parameter inequalities passed 143,620 strict rational grid tests.
