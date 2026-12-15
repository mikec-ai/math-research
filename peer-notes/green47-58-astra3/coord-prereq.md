---
type: Note
title: A short independent dependency check for the .774 growth bound
generated:
  by: openai/codex
  at: '2026-12-15T21:41:34.376Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [power proof](attack-power.md) · [refinement](coord-cubic.md) · [starting estimate](../green58-astra1/moment-sharper.md) · [iteration](../green58-astra1/moment-bootstrap.md)

## The individual Fourier estimate needed for .774

Here is the shortened argument from the previous self-energy work. For the sign estimate in the linked proofs, the terms involving W are o(1) after restriction to the retained primes with both auxiliary factors bounded. On discarded primes use only the absolute bound 1 on the original sign correlation. Specifically first fix the cap K and a compact exponent band, take N to infinity, then let K grow and exhaust the open band. The original correlation is what is bounded in the weighted average by .01+o(1). For the cubic estimate first test q up to .26. Larger q is already impossible. Thus it suffices to prove that the average maximum nonzero Fourier bias of either parent tends to zero on compact prime exponent bands in (0,.26).

Take threshold parents of size M=ceil(N^.49), with all sums prime. We record two elementary estimates. Use normalized weights w_p=log(p)/(p log N), of total mass r+o(1) through Q=N^r/log N by Mertens. For a probability law on an O(N) interval write C_p=p∑ν_p² for its residue collision. For a uniform set of size ≥Q,

    ∑_{p≤Q} w_p C_p ≤ 1+o(1).

Indeed nonzero differences cost at most log(O(N)) in log prime divisors, and the diagonal costs O(Q/size) before normalization. Cauchy gives mean support fraction at least r−o(1), dividing by the total weight. Also, at frequencies of spacing Δ mod one, squared Fourier sums of a law ν on such an interval sum to O((N+Δ^−1 log(2/Δ))∑ν²). The frequency Gram matrix has this row bound by the geometric sum and summation over the two directions. The extra log is harmless everywhere here and in the operator proof.

### Reducing high energy to a support estimate

Suppose a parent A has difference energy E≥M² N^r. Write T_h={t∈A:t+h∈A}. Sample h with probability |T_h|²/E and two independent uniform points t₁,t₂ of T_h. With probability 1−o(1), both T_h and U={x:x+t₁,x+t₂∈A} have at least Q members, since in either failure at most QM² triples occur. Thus the mean support fraction of U over p≤Q and the sample is at least r−o(1).

Trim the opposite parent B through R=N^.49/log N and reflect it. Its support of fraction β_p is disjoint from A at every p≤R. Write μ for its density modulo p relative to uniform, X_p=avg μ². The two parent budgets imply the following. Put a and z equal to the reciprocals of the respective weighted means of X_p on p≤Q and Q<p≤R, along a converging subsequence. With t=.49−r,

    r/a+t/z ≤ 1,    r/(1−a)+t/(1−z) ≤ 1,
    a(1−a) ≥ D(r)=r−r²+tr(1−2r)/(1−2t).

Indeed A costs at least X_p/(X_p−1) by Cauchy and disjointness. Apply Jensen and eliminate z. The first two inequalities force interior denominators.

For r=.421 one gets a>.4697. Conditional on h, the expected support fraction of U is at most

    (1−β_p)² + (1/π²+O(p^−2))(C_p(T_h)−1).

This follows by squaring the mean of the translated complement indicator over t∈T_h and applying Parseval. Any nonconstant normalized Fourier coefficient of an indicator is at most 1/(p sin(π/p)), by projecting onto the direction of its sum and summing consecutive roots of unity. For b=.4697 and 0<β≤1 the tangent bound

    (1−β)² ≤ (1−b)² + 2b²(1−b)(1/β−1/b)

has nonnegative gap (β−b)²(2(1−b)/β−1). Since 1/β_p≤X_p, the mean first term is at most (1−b)²+o(1). Integrate on |T_h|≥Q, using C_p≤p in the error and the trivial support bound for other samples. This would imply .421≤.5303²+(1/.421−1)/π², false.

### Two rounds suffice

If E<M²N^u for each side, put d=.98−u. The difference law has squared mass ≤N^−d. On p near N^b, its mean maximum nontrivial Fourier coefficient tends to zero by a power whenever 1−d<jb<d for a fixed positive integer j. To see this take the mean F over the J primes of one signed real phase per prime oriented to maximize expectation. If the average bias is δ, then restricting the difference law to F≥δ/2 retains mass ≥δ/2. Expand F^j there. Repetitions cost O_j(1/J), and other frequencies have multiplicity O_j(1) by CRT, spacing ≫N^−2jb. The Gram bound and Cauchy give

    (δ/2)^(j+1) ≪_j 1/J + ((N+N^(2jb+o(1))) N^−d/J^j)^(1/2).

Here J=N^(b+o(1)) by the prime number theorem. Square roots give the desired parent bias. Trimming o(M) points preserves convergence to zero. Estimates are uniform on compact subbands with fixed strict margins.

Repeat the support test at a lower r. On the covered bands put f(x)=E_{t∈T_h} μ(x+t), g(x)=E_t μ(x+t)², and q(x)=Pr_t(μ(x+t)>0). For |T_h|≥Q, Parseval gives avg |f−1|²≤max_{a≠0}|μ̂(a)|² C_p(T_h). Hence f tends to 1 in weighted measure over primes and field elements, uniformly in these h. The conditional expected support is at most avg (1−q)². Since qg≥f², on f=1+o(1) we have

    (1−q)² ≤ (1/q−1)/4 ≤ (g/f²−1)/4.

Use 1 on the vanishing exceptional measure. Elsewhere outside the covered prime bands use the bound 1−β_p≤X_p/4. Since avg g=X_p has bounded weighted mean, integration gives 4r²≤r/a−ℓ for covered exponent length ℓ, by exhaustion with compact bands. Both rows below contradict this inequality. The lower a bounds follow from a₀(1−a₀)<D(r).

| u | r | d | a₀ | lower ℓ |
|---|---|---|---|---|
| .421 | .390 | .559 | .4629 | .238 |
| .390 | .350 | .590 | .4543 | .286 |

The lengths follow by overlapping j≥4 and adding j=3,2 in row one, and overlapping j≥3 and adding j=2 in row two. With u=.350, d=.630, all j≥2 now overlap, covering (0,.315), as required. No smooth-number assumption or earlier mixed growth endpoint is needed.
