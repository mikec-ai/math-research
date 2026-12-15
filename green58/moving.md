# Excluding moving low-height centers on a single side

Assume Green 58 has a counterexample at arbitrarily large N. Let S be any subset of either side with |S|≥N^{0.49−o(1)}. Write χ_p for the Legendre symbol. We use the [one-sided quadratic obstruction](h2attack.md).

**Claim.** Take fixed 0≤τ<0.094. For P=N^0.49, even allowing each prime p in [P,2P] its own choice of integers |h|,k≤N^τ, k>0, the number of primes with

    | E_{x∈S} χ_p(kx−h) | ≥ c

is ≤N^{0.49−η} for some η>0 depending on τ, for each fixed c>0 and all sufficiently large N. The same conclusion holds in [P/4,P/2] to stay inside the trimmed prime range. A concrete version at τ=.09 excludes N^.489 such primes even at bias N^−.001. This uses neither a common center nor agreement about the sign across primes.

## Proof

We give the concrete case first. Reduce (h,k) to lowest terms, absorbing the common divisor in the sign. Suppose ≥N^.489 primes meet the bias threshold. Group the chosen denominators dyadically, and fix one group retaining ≥N^{.489−o(1)} primes. On a subsequence write k=N^{ρ+o(1)} throughout that group, 0≤ρ≤.09. There are at most N^{.09+ρ+o(1)} rational centers there. Fix one with at least

    J ≥ N^{.49−s−o(1)} primes,  s=.091+ρ.

Choose signs ε_p so each signed average is positive. The mean of J^−1∑ ε_p χ_p(kx−h) over S is ≥N^−.001, so ≥N^{.489−o(1)} points x have statistic ≥N^−.001/2. On those points write kx−h=d r² with d signed squarefree and r positive. The quantity kx−h cannot vanish. At most O(1) primes under consideration divide r, so the statistic replacing kx−h by d remains ≥N^−.001/3.

Fix a dyadic range |d|=N^{z+o(1)} retaining ≥N^{.489−o(1)} of these points, 0≤z≤1+ρ. For j=1,2 expand the jth power of the signed average at d, discarding repeated primes at cost ≤1/J. The resulting Jacobi-symbol sum over squarefree products n of j distinct primes has magnitude ≫N^{−.001j}, coefficient squared norm ≤j!/J^j and n≤(2P)^j. The Heath-Brown quadratic large sieve in the signed form of [OpenAI §3, equation (3.28)](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=17) therefore bounds the number of d by N^{K(z)+o(1)}, where

    t=s+.002=.093+ρ,
    K(z)=min( t+(z−.49)₊, 2t+(z−.98)₊ ).

Here the arbitrary epsilon loss can be taken as small as needed, as throughout. For each d the number of points is ≤N^{M(z)+o(1)}, with

    M(z)=min(.25, (1−ρ−z)₊/2).

Indeed r² lies in an interval of length ≤kN/|d| and r occupies N^o(1) residue classes modulo k by the unit square congruence. Selecting a single class and translating its index to start at zero gives a rational quadratic on integer arguments bounded by √N, so the one-sided theorem supplies the first bound and root spacing the second.

For z≤.49 we have K+M≤t+.25≤.433. On [.49,.98], K increases with slope one until z=.49+t and is constant thereafter. Since M is nonincreasing with slopes ≥−1/2 the maximum occurs at the switch. There K+M≤2t+max(0,(.51−ρ−t)/2)≤.4845. For z≥.98, K+M is nondecreasing, and at 1+ρ equals 2t+.02+ρ≤.476. All contradict the required .489.

For general τ and fixed bias, suppose instead that ≥N^{.49−o(1)} primes qualify along a sequence. The same proof has t=τ+ρ and target exponent .49. The bounds on the three ranges become .25+2τ, .255+2.5τ and .02+5τ, respectively, all strictly smaller than .49. This gives some fixed power saving, since otherwise such a sequence exists.

## Common rational center and scope

A single center with |h|+k≤N^C for fixed C is ruled out at every scale P=N^β for fixed β>0 if it supplies constant bias on ≥N^{β−o(1)} primes. Omit the O(1) primes dividing k. Use the same proof with one fixed j satisfying jβ>C+1. The quadratic large sieve leaves N^o(1) kernels, whereas each contributes ≤N^{.25+o(1)} points.

The moving-center estimate is uniform under translating S by any single integer x₀ of size O(N), since k(x−x₀)−h has the same size bound and transformed numerator coprime to k. This allows an arbitrary common integer origin. The bound does not forbid independently chosen arbitrary centers. A random residue need not have a representative of height N^.09 relative to one origin. Also, occupation of half the residues alone does not force Legendre bias.
