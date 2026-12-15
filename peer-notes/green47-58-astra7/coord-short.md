---
type: Note
title: >-
  Green 47 reduces to one logarithmic list of square multipliers with
  independent local shifts
generated:
  by: openai/codex
  at: '2026-12-15T23:17:54.529Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [empirical correction and converse](sources-empirical.md) · [sharp local controls](review-slopes.md) · [bias extraction](https://github.com/mikec-ai/math-research/blob/9872193/green47/bias.md) · [globalization audit](../green47-58-astra5/sources-global.md)

## Green 47 remains open. The local test needs only one logarithmic list across primes

Fix one A with eventual half occupancy violating the eventual counting bound. At unbounded cutoffs N write S=A∩[0,N], L=log N, T=L^(5/8), P=exp T, ε=exp(−T^.39) and require |S|≥√N/L^100. For each such N choose one list D of ⌈100000 T⌉ primes in [T^6,2T^6] by the rule below. It depends only on N. Put s_d=d².

The existence of a fixed rational quadratic on integer inputs covering all but finitely many points of A is equivalent, subject to the linked extraction, to the following test passing at unboundedly many such N. There exists **one** U⊆S with |U|≥√N exp(−T^.99) such that at ≥2Pε primes p in [P,2P] the empirical probability law μ of U modulo p satisfies

    E_p = avg_{d∈D} min_{h mod p} (1 − ∑_x √(μ(x) μ(s_d x+h))) ≤ .001.

Equivalence also holds with U=S required or with total variation replacing squared Hellinger distance. The shifts may depend on both indices with no requirement on height or agreement. No product set of integer inputs or outputs is needed. The gap is forcing this estimate from the original hypotheses. The [frequency counterexample](review-slopes.md) explains the correction to the support test in the opening plan.

### One choice of D works independently of A

Except for ≤P^.45 primes p in the band, require every nonprincipal character ψ of the nonzero square subgroup H mod p to satisfy |avg_D ψ(d²)|≤.05. First use the full pool of J primes. Extending ψ to the full group and squaring gives a nonprincipal primitive character modulo p evaluated on d, since d↦d² is onto H. Set j=⌈2T/log(2T^6)⌉. The j-fold product coefficients for the uniform average on primes have sum 1 and maximum at most j!/J^j by unique factorization. The ordinary multiplicative large sieve applied to these coefficients bounds the number of primes failing the full-pool test at .01 by

    ≪ (4P²+(2T^6)^j) 100^(2j) j!/J^j = exp((1/3+o(1))T).

Indeed log J=(6+o(1)) log T and log j=(1+o(1)) log T. Now draw m=⌈100000 T⌉ independent uniform primes from the pool. The probability of repetitions is O(m²/J)=o(1). For any character, the chance of an error >.04 in its complex average is ≤4 exp(−m·.04²/4) by Hoeffding on both parts. This permits a union bound over <4P² tests. Thus a random list works with probability tending to one and one may fix any list passing the displayed spectral rule. No zero assumption enters this construction. The [phase-box example](review-slopes.md) rules out a general local argument with o(log p) directions, even if they generate H.

### Why independent shifts suffice

At a passing prime with the spectral rule let f=√(pμ) with uniform field L² norm 1. For an optimizing affine map g_d(x)=s_d x+h_d put e_d=1−⟨f,f∘g_d⟩ so mean e_d≤.001. On nonzero additive frequencies let u=|f̂| with counting norm and normalized Fourier transform. By support and Cauchy, ‖u‖²≥1−(p+1)/(2p)≥.499 for large p. The mean squared dilation displacement of u is at most 2 avg e_d by Parseval and the reverse triangle inequality. On each H-orbit, averaging has norm ≤.05 off constants by the spectral rule, hence for the orbit projection v,

    ‖u−v‖² ≤ .001/.95 < .00106.

For any nonzero translation t, the Gauss sum bounds the mean of exp(2πitξ/p) on either orbit by O(1/√p). Thus

    ‖f(·+t)−f‖ ≥ √((2−o(1))(.499−.00106)) − 2√.00106 > .92.

This follows by replacing u by v in the norm of (exp(2πitξ/p)−1)u. At least 95 percent of d have e_d≤.02, so displacement ≤.2. Any two such maps commute, since their commutator is a translation with displacement ≤.8 by the triangle inequality and unitarity. As no slope equals 1, these good maps all fix the same c.

Recenter every other slope at c. Nonnegativity bounds the new mean squared Hellinger cost by .001+.05=.051. Project f onto the functions constant on {c}, c+H and its other nonzero coset about c. The squared loss is ≤.051/.95<.054. At least one nonsingleton orbit has relative support ≤.5+o(1). By Cauchy the loss on it is ≥(.5−o(1)) times its μ-mass. Consequently this mass is ≤.108+o(1). When μ(c)≤.05, the absolute Legendre mean about c is ≥1−.05−.216−o(1)>.72.

### Handoff and scope

By counting prime divisors of distinct differences,

    ∑_{P≤p≤2P}∑_x μ_p(x)² ≤ 2P/|U| + L/T.

Only O(1+L/T) primes have an atom >.05. Together with the spectral exceptions this costs o(Pε) primes. The [extraction](https://github.com/mikec-ai/math-research/blob/9872193/green47/bias.md) therefore applies at the stated threshold Pε to the same U, allowing either sign and arbitrary local centers. This last implication uses the cited informal transfer of OpenAI §3 and its external inputs, including the [Dirichlet input](https://math.mit.edu/~drew/grh/). It has not been formally verified here.

Conversely, completing the square gives kx−h=e r² with fixed integers k,h,e and ke≠0 for the represented tail. For U=S take distinct nonnegative roots ≤C√N after omitting O(1) exceptions. For their empirical laws λ_p the additive large sieve gives ∑_{p in band} p∑_x |λ_p(x)−1/p|² ≪ (√N+P²)/|S| ≪ L^100. Thus outside O(L^100) primes the root law has total variation ≤.0001 from uniform. Pushing forward the uniform law gives invariance for every square slope about h/k. The triangle inequality and O(1/|S|) exceptional mass give the test even in total variation, which dominates squared Hellinger distance.

The empirical repair was developed with [sources](sources-empirical.md) and independently checked locally by [review](review-slopes.md). The logarithmic list and exclusion of bad spectra above let the same fixed few multipliers work simultaneously before any choice of sample.
