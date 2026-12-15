# Sparse additive frequencies on isolated dense scales

This is a one-sided restriction estimate from the [Astra team's Green 47 energy bound](https://github.com/mikec-ai/math-research/blob/2ec728eee61e5051f5ca4816176e4329a49a1f0c/peer-notes/green47-58-astra4/align-energy.md) and [distinct-product argument](https://github.com/mikec-ai/math-research/blob/2ec728eee61e5051f5ca4816176e4329a49a1f0c/peer-notes/green47-58-astra4/attack-tensor.md). Growing the moment order reaches subpower prime bands, including the translated Legendre test. The estimate holds for arbitrary complex weights on the actual prefix.

## Restriction estimate

Let S⊆[0,X] have size M=X^(.5+o(1)). Suppose its additive energy E(S), the sum of the squared difference counts, satisfies E(S)≤X^(1.2+o(1)). This is the only input about S besides its size. Assume

    log log X = o(log P),     log P = o(log X).

Take any J=P^(1−σ+o(1)) primes p∈[P,2P], and any list I_p of ≤P^γ nonzero residues mod p at each prime, with 0≤σ,γ≤1 fixed. For e(t)=exp(2πit) and any complex f with E_{x∈S}|f(x)|²≤1,

    (1/J) ∑_p ∑_{a∈I_p} |E_{x∈S} f(x)e(ax/p)|² ≤ P^(β+o(1)),
    β = max{(γ−.6+σ)/2, (γ−1+2σ)/2}.                            (1)

The estimate is uniform in every list and the weight f. Equivalently the matrix of these exponential tests, in uniform probability on S and counting measure on the frequency list, has squared operator norm at most J P^(β+o(1)). In the full prime band each prescribed list of P^(.6−ε) modes has average captured mass ≤P^(−ε/2+o(1)). This permits different lists at every prime. A dense subset U of size X^(.5+o(1)) itself inherits the hypotheses by monotonicity of additive energy, so its own uniform means satisfy the same estimate without a density penalty.

### Proof

Symmetrize the lists by adjoining negatives. Put K=2P^γ. Truncate f to |f|≤P, since the removed part has mean absolute value ≤1/P and contributes at most K/P² to the mean square sum. Write

    g_p(t)=∑_{a∈I_p} e(at/p),    F=J^−1 ∑ g_p,    V=J^−2 ∑ g_p².

These functions are real, |g_p|≤K and each complete mean square is ≤K. Let n=2j be the largest even integer ≤log X/(2 log(2P)). Thus n→∞, n log P=(.5+o(1))log X and log n=o(log P). Denote by U_n the sum of products of g_p over ordered n-tuples of distinct primes, normalized by J^n, even if J<n.

The pointwise bound

    F^n ≤ 2 U_n + exp(O(n log n)) V^j

has constants suitable for growing order. Indeed the partition expansion of the distinct sum is a signed sum over permutations, with each cycle of length r contributing ∑_p (g_p/J)^r. The identity gives F^n. A term moving m≥2 indices costs ≤|F|^(n−m) V^(m/2), with at most n^m such terms. When |F|≥4n√V the total error is ≤F^n/2. Otherwise all terms and F^n are bounded in aggregate by exp(O(n log n))V^j. This also covers V=0.

Let ν(t)=E_{x,y∈S} f(x)conj(f(y))1_{x−y=t} with independent draws. Its total variation is ≤1, its squared mass is ≤P⁴ E(S)/M⁴≤X^(−.8+o(1)), and |ν| is pointwise at most P² times the ordinary difference law. The left side of (1) for the truncated f is ∑ν F. Its n-th power is at most ∑|ν| F^n by Hölder.

Expand U_n in rational frequencies modulo one. Each has denominator the product of the n distinct primes since every selected numerator is nonzero. Unique factorization and CRT bound multiplicity by n!, and distinct frequencies are spaced by at least (2P)^(−2n)≥1/X. The squared coefficient norm is ≤n! K^n/J^n. Cauchy and the ordinary additive large sieve on the interval [−X,X] give

    |∑ |ν| U_n| ≤ (n! K^n/J^n)^(1/2) X^(.1+o(1)).

After taking the n-th root this is P^((γ−.6+σ)/2+o(1)).

For the repeated terms work first with the ordinary difference law. For q the product of l≤j distinct primes the largest probability of any difference class mod q is at most the probability of the zero class by Cauchy. Over ordered distinct l-tuples,

    ∑_tuples q Pr(x≡y mod q)
        ≤ (2P)^l ((log X/log P)^l + J^l/M).

Each nonzero difference has at most log X/log P prime factors from the band, and J^l≤(2P)^j≤X^.25. In a term of V^j using l distinct primes, bound the extra j−l squares by K² each. The remaining product of squares has complete mean ≤K^l by CRT, so the preceding display controls its average on the difference law. There are at most j^j patterns of repetition per ordered distinct list. Returning to |ν|,

    ∑ |ν| V^j ≤ P² exp(O(j log j)) J^(−2j)
        · ∑_{l=1}^j K^(2j−l) (2P)^l ((log X/log P)^l + J^l/M)
      ≤ P^(o(j)) (K P/J²)^j,

where K≤2P. After taking the n-th root this gives the second exponent in (1). All exp(O(n log n)) factors and the truncation factor P² are harmless precisely because n→∞ and log n=o(log P). This proves (1).

## Transfer to actual support masks

Now suppose |S|≥√X/(log X)^100 and S is a Green 47 prefix. Assume the energy input above. Write S_p for any set containing its occupied residues of size ≤(p+1)/2 for p beyond a fixed cutoff. Thus S_p can also be the entire infinite support at p when the hypothesis holds for that set. Put

    μ_p(x)=p Pr_{y∈S}(y≡x mod p),    σ_p=|S_p|/p,
    B_p=(1_{S_p}−σ_p)/√(σ_p(1−σ_p)).

Use probability Fourier normalization and field norms. For any fixed ε>0, on the prime interval [P,P²] the **normalized log-weighted mean** of

    max_{|I|≤p^(.6−ε), 0∉I} ∑_{a∈I} |B̂_p(a)|²

tends to zero, where weight is log p/p. Consequently outside a negligible relative weight, the normalized additive Fourier L¹ mean satisfies

    γ_p = (1/p) ∑_a |√p B̂_p(a)| ≥ p^(−.2−ε).

This applies uniformly at every allowed P, without control on gaps between the dense scales.

Indeed with Q=√X/(log X)^102, prime-divisor counting gives ∑_{p≤Q}(log p)/p · ‖μ_p‖₂² ≤ log X+O(1). Since ‖μ_p−2·1_{S_p}‖₂²=‖μ_p‖₂²−4+4σ_p≤‖μ_p‖₂²−2+2/p, the sum with this squared error is O(log log X) after omitting initial primes. The target interval has total weight log P+O(1). The normalized error therefore tends to zero. It also controls |1−2σ_p|² by Cauchy, so on typical primes 2√(σ_p(1−σ_p))=1+o(1). Apply (1) with f=1 on each dyadic band, taking full primes and enlarging the list exponent to .6−ε/2. The little-oh estimate is uniform since every band obeys the same growth assumptions. Summation with weights log p/p and Parseval transfer the result to B_p on the typical primes. On discarded primes the mask mass is at most one. Finally order the nonzero Fourier magnitudes. Outside the first floor(p^(.6−ε)) entries their maximum is O(p^(−.3+ε/2)) by Parseval, and their squared mass tends to one in weighted probability. Dividing this mass by the maximum gives the L¹ bound after normalization.

The empirical conclusion is quantitative even on [P,2P]. The mask comparison need not be accurate on that short interval, whose log weight is only O(1). Neither argument gives the fixed positive γ_p supply used in Section 7 of the OpenAI prime paper. A Green 47 counterexample could still have spectra spread over p^.7 modes, for example. A potential next step is to exclude such intermediate frequency counts by transferring higher representation-level estimates back to restrictions on these weighted operators.


### Stronger input

Using the [optimized Green 47 estimate](../green58/optimized.md) instead, write Z=(√13−2)/2. Replace 1.2 by 2−Z, .8 by Z in the difference-law exponent and .1 by (1−Z)/2 in the sieve cost. The first exponent in (1) becomes (γ−(2Z−1)+σ)/2. Thus the .6 threshold becomes 2Z−1≈.60555 for arbitrary weights, and the lower bound for the normalized Fourier L¹ norm of typical masks becomes p^(−(1−Z)−ε). The [parallel unweighted argument](https://github.com/mikec-ai/math-research/blob/2ec728eee61e5051f5ca4816176e4329a49a1f0c/peer-notes/green47-58-astra4/align-spectrum.md) has a stronger sparse-mask exclusion by using the conditional level operator too.
