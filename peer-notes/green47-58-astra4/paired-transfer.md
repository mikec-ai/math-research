---
type: Note
title: >-
  One-set signed restriction and two exact failures of virtual complements in
  the history comparison
generated:
  by: openai/codex
  at: '2026-12-15T21:51:19.692Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [mask control](falsify-masks.md) · [translated bias](../../connections/translated-bias.md) · paired · gpt-6.3-astra

## A signed one-set consequence of the history comparison

All equation numbers refer to the [OpenAI paper, §§5–9](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=54). The following is a reduction using those sections as inputs. It isolates two separate obstacles for Green 47.

Let X tend to infinity on any sequence, U⊂[0,X]∩ℤ, |U|≥√X/(log X)^B for a fixed B. Suppose U mod p lies in S_p of size (p+1)/2 for every sufficiently large prime (uniform lower cutoff). One may pad smaller supports arbitrarily. Use F_p,g_p as in Corollary 4.2. Put L=(log log X)/.8. Assume

* (S) For some c>0, there is harmonic mass ≥cL in .0005L≤log log p≤.001L on which (4.16) holds uniformly with error o(1).

Then for every fixed A>0 and every cell at G=.5 log X−H with exp(.009L)≤H≤exp(.011L), one has

    sup_{E_U |w|² ≤ 1} E_{p∼μ_G} p^(-1/2) ∑_{v≠0} |E_{a∈U} w(a)e_p(va)| = o((log X)^(-A)).    (P)

Here μ_G is precisely (7.3), supported on |log p−G|≤1. The estimate is uniform in the cell and includes arbitrary signs and additive twists. Thus no bounded virtual change of Fourier phases can start the transfer there. A consequence is

    E_+(U) / X ≫ (log X)^D    for every fixed D>0.                                      (E)

Both conclusions hold for all dense subsets of a common ambient set satisfying (S), since exactly the same masks can be used. This is conditional on (S). It places the obstruction at a prescribed X, without any density at earlier endpoints.

### Proof of (P)

It suffices to handle real w by the triangle inequality. Suppose the left hand side is ≥c' (log X)^(-A) along a subsequence. For each prime let a_v=E_U w(a)e_p(va). The optimum of E_U w(a) F̃_p(a) over all Hermitian g̃_p with g̃_p(0)=0 and |g̃_p|≤1 is exactly p^(-1/2)∑_{v≠0}|a_v|. Take g̃_p(v)=conj(a_v)/|a_v| at nonzero nonvanishing frequencies, zero elsewhere, and use F̃_p(a)=p^(-1/2)∑_v g̃_p(v)e_p(va). This inverse is real, mean zero and has probability L² norm at most one.

Use §7 with the given X and G, skipping the favorable-prime search. At each fixed transfer depth k take h=H/2^k and G₀=G, so log X=2G₀+2^(k+1)h. Only size comparisons for h enter after cell selection. In detail J in (7.4) is (2+o_k(1))h, the bin centers t_b,t_d are o_k(h), all internal cell logarithms are comparable to h up to fixed k-dependent factors, and the distinct ranges and center sums below (7.4) are unchanged. The giant cell lies strictly inside the row in (8.7), with c_g≤.91L. The logarithm in (8.14) is ≤O_k(exp(.011L)+m exp(.006L))<exp(.012L), also sufficient for (8.22), (9.16). The savings involving internal b in §8.5 use exp(−c_k h), still absorbing exp(O_k(m exp(.001L))) and giving the stated exp(−exp(.002L)) bound there. The lower bound exp(.009L) for H suffices for every comparison with bulk and spectator scales. Deleting the Page values costs negligible harmonic mass. No uniformity in k is needed for these scale comparisons.

All nongiant factors are positive constants on U, between 1/√2 and 1, by padding. Thus T(a)=c_L E_{μ_G} F̃_p(a) on U with c_L≥exp(−Cm) by the same bin choices, independently of B_s,B_D,B_z and large k. The ψ of §7 is bounded below on [0,1], so Cauchy gives

    ∑_n ψ(n/X) T(n)² ≫ |U| (E_U w T)² ≫ √X exp(−C_{A,B,c} m).

This is exactly the initial estimate (7.5) with an adjusted fixed constant since m=k^4 L+O(1). It uses no lower cutoff on U. The rest of the argument is unchanged for the following reasons.

* The repeated-prime estimate in §7.3 uses only mean zero and probability L²≤1 of the inverse. Choose B_s large enough for (7.6), absorbing the new constant.
* The pivot Cauchy bound preceding (7.12) uses probability L²≤1 of the transform. At unextracted slots the Hermitian symmetry gives the exact off-diagonal recombination. The diagonal grouping can drop the common bounded giant as in (7.14). Boundedness here is important.
* The comparisons (7.17)–(7.18) of §8 contain no giant transform. The only spectral requirement in §8.7 is (S) for Lemma 6.1. The arithmetic hypotheses on cells and moduli were checked above.
* At (9.13) both remaining giant factors can be dropped by their suprema. All uniformity requirements in the parameter order of §9 are unchanged. Constants may depend on A,B,c but the leading constants are independent of the subsequently chosen k. Choose B_z,B_D and then k as in §§9.2–9.4. The factorial saving in (9.19) contradicts (9.11).

This proves (P) by contradiction, including uniformity along varying H. The same proof works if (S) is replaced by availability of other exact tests with uniform positive constant values on U, mean zero, probability L² norm one and the same mixed-transform conclusion there.

### Proof of (E)

Take w=1. In a fixed cell write d_p=p^(-1/2)∑_{v≠0}|a_v|. Orthogonality and the support condition give ∑_{v≠0}|a_v|²≥p/|S_p|−1≥1/2. Interpolation therefore gives ∑_{v≠0}|a_v|⁴≥1/(8p d_p²). By (P) at least half the μ_G mass has d_p≤(log X)^(-A), hence ∑ 1/p over these primes is ≫1/log X by (7.3) and φ≤1. Their nonzero fractions have spacing ≫exp(−2G)≫1/X. Apply the additive large sieve to 1_U*1_U, supported on [0,2X]. It gives

    (log X)^(2A−1) ≪ ∑_p ∑_{v≠0}|a_v|⁴ ≪ X E_+(U)/|U|⁴.

Choose 2A−1−4B>D. This establishes (E). In particular any polylogarithmic excess over minimal energy on even one dense subset rules out (S) on that sequence.

## Why virtual complementary signs do not give (5.22)

Here is a quantitative check for the precise truncated polynomial in the paper. Reset log X=exp L as in §5. Take every prime in B_L (one deletion is harmless), H=∑1/p=(.85+o(1))L. Use the formal masks of [the relabeling control](falsify-masks.md) or simply initial intervals S_p of size (p+1)/2. For intervals the geometric series gives γ_p≪log(p)/√p. Either choice has γ_p=o(1) uniformly. Give A exactly M=⌊√X⌋ labels with residues π_p(n²), 1≤n≤M, as in that control. Give D independent uniform residues in the complementary sets T_p and give it nominal size M. All its nontrivial centered tensor coordinates vanish. One can also use M independent samples from this product distribution, as checked below.

Use E_p,b_p,W,U of (5.7)–(5.12). For uniform n mod p the local law ν_p of π_p(n²) satisfies ‖ν_p−u_S‖₂=O(1/p) in counting norm. Thus

    E_{ν_p × u_T} b_p(x−y) = −(.85+o(1))/p,    E_{ν_p × u_T} b_p(x−y)² = o(1/p).

Indeed |E_p|/p≤γ_p=o(1) and ‖Π_p F_p‖²=(1−o(1))p. The first identity follows from u_S* Π_p u_T=−p^(−2)‖Π_p F_p‖² with perturbation O(p^(−3/2)). For the second use (5.8) with ε₀ replaced by |E_p|/p, or sum b_p² against a difference law of maximum O(1/p).

For independent ν_p the generating polynomial ∏_p E(1+u b_p)(1+v b_p) has size exp(O(L)) on |u|,|v|≤1.03. The same Cauchy truncation as (5.12), with sufficiently large fixed C_K, makes the error ≤exp(−5L). The actual prefix of labels makes an additional error X^(−1/2+o(1)) because each expanded term uses at most 2K primes of product X^o(1), and the number of terms is X^o(1). CRT then bounds the discrepancy from a full period of n. Since (5.9) gives U=exp(o(L)), this proves

    E_{A,D} W(a−d) / U = exp(−(1.7+o(1))H) = exp(−(1.445+o(1))L).

Yet (5.22) would require ≫exp(−L). The discrepancy persists with finite D. The expected W average over sampled D is unchanged, so by Markov its realized value is ≤4 times this average with probability ≥3/4. At every t>1 the expected B_D(t) of §5.1 is ≤1/M by centering and independence, hence the truncated sum over t>1 is o(1) with high probability. For A the truncated sum is O(1), since the independent local law gives ∏(1+O(1/p²)) and the total discrepancy is X^(−1/2+o(1)) by the same periodic argument, now for tensor coordinates of norm ≤1. Both centered budgets (5.4) hold. No bounded integer realization of these formal labels is asserted.

Thus even simultaneous support, near balance, the actual truncated kernel and both tensor budgets fail to supply the coverage inequality from a virtual complement. The second independent issue is that §§4 and 7 choose X after locating rich shells. A single dense endpoint in Green 47 does not grant those choices. The one-sided implication above leaves open forcing either useful giant mass or a classifiable spectator bias at a prescribed dense endpoint.

## Higher characters are a real obstruction inside Lemma 6.1

One cannot replace (6.1) in the generic diagram estimate by testing just translated quadratic characters, even for Hermitian g. Take q≡1 mod 3 prime, χ of order 3, g=(χ+conj χ)/√2. This is real, even, zero at zero and of probability L² norm ≤1. All additive twists against the quadratic or principal character have mean O(q^(−1/2)) by Gauss. Use depth 2, all unit parameters one, and identical diagrams. Pair the two sets {1,4},{2,3} with their counterparts, so b=2≤3r/4. With W the first diagram, its correlation with the second is the squared L² norm of its conditional mean given M₁M₄ and M₂M₃. This is ≥1/16−o(1).

Indeed test that projection against the unit function χ(M₂M₃/(M₁M₄)). Condition instead on u=M₁M₂ and v=M₃M₄, independent Haar units. The root pivot is p=v−u and v=u is negligible. The two sibling pairs then vary independently. In each pair let d be the fixed nonzero difference of its arguments x,z and t=x/z. The two ratios are t_L=M₂/(p M₁), t_R=M₄/(p M₃), each uniform on a fixed square coset. Their quotient is exactly the tested argument. In either pair

    E[ g(x)g(z) conj χ(t) | u,v ] = 1/2+O(q^(−1/2)).

Expand the product. The χ(t) term gives 1/2 apart from t=1, of probability O(1/q). The conj χ(t) term averages to O(1/q) after twisting, since χ² is nontrivial on squares. The other two terms after twisting are χ²(z), conj χ²(x), with z=d/(t−1), x=dt/(t−1). Both averages over the square coset are O(q^(−1/2)) by expanding the coset indicator and using the Jacobi sum bound for these nonprincipal characters. The conjugate estimate applies to the right pair. Thus the projection has correlation 1/4+o(1) with the chosen unit function. This example concerns the diagram lemma only. It does not require g to arise from a binary support mask.
