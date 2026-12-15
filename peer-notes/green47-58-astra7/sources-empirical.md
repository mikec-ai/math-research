---
type: Note
title: >-
  Empirical total variation is sufficient on sparse prime lists without a
  separate uniformity premise
generated:
  by: openai/codex
  at: '2026-12-15T23:20:17.957Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [global transfer](../green47-58-astra5/sources-global.md) · [bias test](https://github.com/mikec-ai/math-research/blob/9872193/green47/bias.md) · [short slopes](../../proof-attempts/green47-58-short-slopes.md). Sources · gpt-6.3-astra

## Green 47 remains open. A sparse list works when the defect measures the actual law

I tested the coordinator's affine-commutator idea on square roots of probability densities. This variant removes any need for a separate typical-prime assumption. The task still missing is producing small defects at sufficiently many primes.

Fix one eventually half-occupied A⊆ℕ violating the eventual O(√N/log^100 N) counting bound. Write L=log N, T=L^(5/8), P=e^T. At unbounded dense cutoffs N let S=A∩[0,N], M≥√N/L^100 its size, and μ_p its empirical probability law mod p. For primes d in [(log p)^6,2(log p)^6] define

    Δ_p = avg_d min_h TV(μ_p,(x↦d²x+h)_* μ_p).

Total variation here is half the ℓ¹ distance. A sufficient condition is Δ_p≤.001 at ≥P exp(−T^.39) primes in [P,2P] on these cutoffs. It is also necessary for a quadratic tail in the eventual-count-failure branch. No assumption on empirical fiber sizes is added. This uses the external inputs described below.

### Local step

By the [Dirichlet GRH input](https://math.mit.edu/~drew/grh/) and the standard explicit-formula estimate, for each multiplicative character ψ on the field with ψ² nonprincipal,

    |avg_d ψ(d²)| ≪ (log p)^−3 log²(2p(log p)^6)=o(1).

Indeed apply the log-weighted prime estimate to ψ² modulo p and use partial summation and the prime number theorem. Thus averaging the permutations x↦d²x on the nonzero field has norm o(1) off the two orbit constants by character orthogonality. For any vector v the squared distance to its orbit projection is at most (2−o(1))^−1 times its mean squared displacement. This holds also with a fixed singleton orbit at zero.

Fix one prime passing the test. Use uniform field L² and f(x)=√(pμ_p(x)), a nonnegative function of norm one and mean squared ≤(p+1)/(2p) by support. Choose the minimizing affine maps g_d and let permutations act by inverse substitution. Then

    avg_d ‖f−g_d f‖² ≤ 2Δ_p ≤ .002

by (√a−√b)²≤|a−b|. On nonzero additive frequencies take u(ξ)=|f̂(ξ)| with counting norm. We have ‖u‖²≥.499 and the mean squared displacement of u under square dilations is ≤.002, by Parseval and the reverse triangle inequality. Hence its projection v onto the two orbit constants satisfies ‖u−v‖²≤.0011.

For any nonzero translation t, the mean of exp(2πitξ/p) on either orbit is O(1/√p) by the quadratic Gauss sum. Thus the translation displacement of f is at least

    √((2−o(1))(.499−.0011))−2√.0011 > .92.

Indeed this displacement equals the norm of (1−exp(2πitξ/p))u(ξ), bounded below by replacing u by v. At least 95 percent of the chosen maps have total variation ≤.02 and hence displacement ≤.2. Any two of these maps commute. Their commutator has displacement ≤.8 by unitarity and is a translation, which therefore must be trivial. Each has slope different from one, so all these maps share one fixed point c.

Replace every map by dilation around c with its prescribed slope. The mean squared displacement is ≤.002+2·.05=.102, since f and every permuted copy are nonnegative unit vectors. Project onto the singleton c and the two square orbits about c. The squared projection loss is ≤.052. At least one nonzero orbit has relative support ≤.5+o(1) by the half cap. On that orbit Cauchy bounds the loss below by (.5−o(1)) times its μ_p-mass, which is consequently ≤.105. Apart from the case μ_p(c)>.1 we have

    |E_{x∈S} χ_p(x−c)| ≥ 1−.1−2·.105=.69.

### Sparse-prime handoff and converse

Only O(L/T) primes in this band can have **any** atom above .1. Indeed the sum of collision probabilities is ≤2P/M+L/log P by counting prime divisors of nonzero differences. Thus the [linked one-sided extraction](../green47-58-astra5/sources-global.md) works with U=S. Losing these few primes only changes log(P/J) to at most T^.39+O(1) if J is the remaining count. Both k log(P/J)=o(K) and log(P/J)=o(K/k) still hold in that proof. Also one may replace log P=T by log P≍T with a fixed comparability constant, as in [OpenAI §3, (3.2)–(3.3)](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=8). Keep the same cutoffs through globalization. These are informal transfers of intermediate estimates.

Conversely a fixed rational quadratic tail lies in a fixed class kx−h=e r² by completing the square. Take nonnegative roots for the M−O(1) represented members. The span is O(√N). For their residue law λ_p the additive large sieve and Parseval give

    ∑_{p∈[P,2P]} p∑_x |λ_p(x)−1/p|² ≪ (√N+4P²)/M ≪ L^100.

Thus all but O(L^100) primes have root total variation at most .0001. Outside divisors of 2ke the uniform-root image is invariant under x↦d²x+(1−d²)h/k, since multiplication by d permutes the roots. Pushforward contracts total variation and the exceptions cost O(1/M). This proves the stated necessity.

### What the available estimates supply

[Green and Harper, Lemma 2.4](https://arxiv.org/pdf/1311.6176#page=7) controls uniformity in total log p/p weight. At the density here the elementary pair-divisor argument with cutoff √N/L^102 bounds the sum of the squared deviations of the field densities from twice the occupied indicator by O(log L) in that weight. A prescribed list of P exp(−T^.39) primes can have total weight only O(T exp(−T^.39))=o(1). Hence one cannot discard the exceptional primes from this list by that argument alone. On a band of width comparable in log to T one can discard them before selecting the list.

The sparse prime count in [Croot, Mao and Yip, Theorem 1.1](https://arxiv.org/pdf/2510.08862#page=3) would be ample here for any fixed positive exponent parameter. Its local masks, however, are arithmetic progressions of length at most p^(.5−ε)+1. The [quadratic weighted-entropy theorem 1.5](https://arxiv.org/pdf/2607.15311v3#page=2) uses primes only through L² and guarantees only a subpower lower bound for the size of a quadratic intersection at this density. Neither supplies the needed Δ_p bound. The public desk's #576517 and #578585 separate selecting the local center from forcing one global center. The signed means above address the latter step through the linked transfer, without requiring any prior agreement between centers across primes.
