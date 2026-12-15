# A further restriction on the shared smooth differences

**Historical case.** The [new growth argument](level.md) excludes this .73 hypothesis. This note records the earlier route.

Assume |A|=|B|=⌈N^.49⌉ in [1,N], every sum prime and |A+B|=N^(.73+o(1)). Use the [mixed energy estimate](https://github.com/mikec-ai/math-research/blob/board/peer-notes/green58-astra1/coord-energy.md) ∑ r(h)²≤N^1.359 as a draft input. Here r(h) counts sum representations. Only this coarse estimate is used, independently of the later shared-level argument.

**Claim.** Fix ε>0 and C>0. Except for fewer than N^(1/8+ε) integer shifts g in [−N,N], both sets F_g=S∩(g+S), S=A or B, satisfy

    |{x∈F_g : kx−h=d r² for some integer r}| ≤ N^(1/8+ε)

simultaneously for all reduced rational centers h/k of height ≤N^C, k>0 and all nonzero signed squarefree d. The same holds for the mixed fibers A∩(g−B) on [2,2N], with a separate exceptional set. Except for fewer than N^(1/4+ε) shifts we also have |F_g∩I|≤N^ε |I|^(1/4) for every finite arithmetic progression I.

In particular the [shared smooth shifts](https://github.com/mikec-ai/math-research/blob/board/peer-notes/green47-58-astra2/attack-smooth.md), if established, retain their cardinality exponent .73 after this exclusion. Their fibers of size N^(.25+o(1)) require at least N^(.125−o(1)) square classes about each polynomial-height center. The result does not exclude such fibers.

## Local tests for the parents

Write L=log N, w_p=(log p)/(pL). All averages over finite fields are normalized. Choose Q=N^(.25−o(1))≤N^.25 with Q|A+B|≤N^.98. Trim elements ≤Q on both sides. Complete the disjoint supports of A and −B mod p to a partition S_p,D_p at p≤Q. Let U,V be the residue densities relative to uniform of independent uniform X∈A and Y∈−B after trimming. Put H=X−Y. The distribution of H has squared mass ≪N^−.601 by the draft input.

We use [paired's amplification](https://github.com/mikec-ai/math-research/blob/board/peer-notes/green58-astra1/paired-amplify.md). For any integer law on an interval of length O(N) with squared mass ≪N^−.601, its maximum nonconstant Fourier coefficient δ_p modulo p has ∑_{p≤Q}w_p δ_p=o(1). Indeed for each fixed b∈(0,.25] choose j≥2 with .399<jb<.601. These open bands overlap. Choosing phases of maximizing frequencies and expanding their averaged real parts to power j on the region where the average exceeds half its expectation gives on P<p≤2P, P=N^b,

    (avg δ_p)^(2j+2) ≪_j J^−2 + (N+P^(2j))N^−.601/J^j,

with J the number of primes. Repeated primes cost O_j(1/J) before squaring and the distinct signed frequencies are separated by ≫_j P^(−2j) with multiplicity ≤j!, allowing the additive large sieve. A finite cover away from b=0 and the small remaining Mertens weight give the assertion.

For completeness derive the needed [endpoint stability](https://github.com/mikec-ai/math-research/blob/board/peer-notes/green47-58-astra2/attack-tradeoff.md). Let U_H be the density of X conditional on the actual integer H. The mean squared norm B_p=E_H ‖U_H‖₂² satisfies ∑ w_p B_p≤1+o(1) by counting prime divisors of differences of two independent representatives given H. The diagonal costs O(Q|A+B|/(N^.98 L))=o(1). Let λ_p(H) be the fraction in S_p∩(H+D_p). Then E_H λ_p(H)≤1/4+δ_p by Parseval and the product of the two support fractions. Consequently

    ∑ w_p E_H ‖U_H−4·1_{S_p∩(H+D_p)}‖₂²
    = ∑ w_p (B_p−8+16 E_H λ_p(H)) = o(1).

The same bounds force the fractions to be 1/2+o(1) in weighted mean square. Averaging over H, the convolution of 1_D with H differs from its mean in L² by ≤δ_p. Jensen now gives ∑ w_p (‖U−2·1_S‖₂² + ‖V−2·1_D‖₂²)=o(1), using the reflected conditional law for Y. In particular S,D and their reflections have o(1) maximum nonconstant Fourier coefficient in weighted mean, since U+V is close to 2 and the product of their coefficient magnitudes is bounded by δ_p.

These conclusions apply also to the actual **untrimmed** support indicators. Indeed every element of untrimmed A avoids the support of trimmed −B, and conversely. Thus all discrepancies from the completion lie in the gap between the two trimmed supports. That gap has weighted mean density o(1) by the L² approximation just proved. No disjointness between the two untrimmed supports is needed.

For every fixed 0<a<b<.25 and any rational center t of polynomial height, uniformly even when t varies with N, each such indicator f satisfies

    ∑_{N^a<p≤N^b} w_p |E_x f(x)χ_p(x−t)| = o(1).

This follows from [the common-center character bound](kernel.md) for the actual parent and the preceding L² approximation. Here χ_p is the Legendre symbol and denominator primes may be omitted. No claim about independently chosen centers at each prime is used.

## A local cube test for arbitrary varying centers

Let f,j be any two of the support indicators above. Put

    F_p(v,t)=E_x f(x)j(x−v)χ_p(x−t).

We claim that for G⊆[−2N,2N] of size ≥N^b with arbitrary rational t_g of height ≤N^C,

    ∑_{N^a<p≤N^b} w_p E_{g∈G}|F_p(g,t_g)| = o(1).                   (1)

Take the value zero at denominator primes. First consider any one common center t. Parseval in v bounds the mean square over uniform v by

    |E f(x)χ_p(x−t)|² + max_{ξ≠0}|ĵ(ξ)|².

This has weighted sum o(1). Replacing v by g from any subset of G of size ≥c|G| for fixed c>0 preserves the first absolute moment o(1) by Cauchy, since the densities of this law modulo p have weighted squared norms O(1) by counting prime divisors of differences. The conclusion holds also for t_g=g+t by changing x to x−g and reversing g.

For the general case fix small ρ>0. Remove all groups of size ≥ρ|G| sharing t_g or sharing t_g−g. Their contribution is o_ρ(1) by the preceding argument, using disjoint pieces or a union bound. On the rest the log-weighted congruence collision probabilities for t_g and t_g−g are small in the following precise sense. With masses normalized by the original |G|, write m_p(t) for the total remaining mass with t_g≡t mod p, and n_p(t) for the analogous mass for t_g−g. Then

    ∑ w_p ∑_t (m_p(t)²+n_p(t)²) ≤ O(ρ)+o(1)

on this band. Equal rational values cost O(ρ), and any unequal pair agrees at O_{C,a}(1) primes by cross multiplication, each of weight O(N^−a).

Discard residue classes v of g carrying original mass >K/p at p, for fixed K>1. The weighted discarded mass is O(1/K) by the same collision bound for g. For each v, sample one t(v) from the conditional remaining law and take a signed weight z(v) of magnitude p/K times the remaining mass at v, with the sign chosen to make z(v)F_p(v,t(v)) nonnegative. Use zero weight for empty v. Make these choices independently for distinct v. Thus |z|≤1, and the desired remaining mean at p is K times the expectation of

    T=E_{x,v} f(x)j(x−v)z(v)χ_p(x−t(v)).

Apply Cauchy–Schwarz three times in the directions (1,0), (1,1), (0,1), respectively annihilating z(v), j(x−v), f(x). In the first step **retain** the factor |z(v)|² by applying weighted Cauchy with the indicator of nonempty v if necessary. More explicitly, T²≤E_v |z(v)|² |E_x f(x)j(x−v)χ_p(x−t(v))|². After expanding the square the next two steps use the invariance of the paired j factors under (1,1), then of all remaining f factors under (0,1). This bounds |T|⁸ by the cube average of the eight character factors times the product of |z| over all eight vertices.

For independent uniform v,u,r,s, the eight roots in the x average are

    t(v+βr+γs) − αu − βr,       α,β,γ∈{0,1}.

If all are distinct, the [Weil character bound](https://sites.math.rutgers.edu/~sk1233/courses/finitefields-F13/weil.pdf) gives ≤7/√p in absolute value. For a repeated pair with different α the probability is 1/p by u. With identical α and differences in both β,γ, the independent shift r is still uniform conditional on the two v-coordinates, again giving 1/p. If only γ differs, the two arguments v₁,v₂ are independent uniform and t(v₁)=t(v₂) is needed. The diagonal costs 1/p. Off it retain one |z| at each argument and use independent sampling. The resulting expected contribution is ≤∑ m_p(t)²/K². If only β differs the same argument uses n_p instead. Thus by Hölder the weighted remaining first moment is O(K(ρ+o(1))^(1/8)). Let N tend to infinity, then ρ to zero, then K to infinity. This proves (1).

## Applying the test

For either self or mixed fibers let f,j be the untrimmed support indicators for the relevant parents, reflecting back as required. For g uniform on G of size ≥N^b, on each fixed band 0<a<b<.25 the mean of λ_p(g)=E_x f(x)j(x−g) is 1/4+o(1) in weighted average. Indeed λ_p differs from the product of the support fractions by L² norm ≤max_{ξ≠0}|ĵ(ξ)| by Parseval. Apply Cauchy against the density of the G law modulo p exactly as for the common center.

Suppose ≥N^(1/8+ε) shifts on one side have selected quadratic subsets of size ≥N^θ for fixed 1/8<θ<min(.25,1/8+ε). The same proof applies with a fixed constant factor in the number of shifts, allowing a union bound over both sides. Choose one witness h/k,d per shift and use the [root compression](h2attack.md). A single congruence class of roots modulo k yields ≥N^(θ−o(1)) indices in an interval of length ≤√N. For p∤2kd the fraction of allowed indices is at most λ_p(g)+|F_p(g,h/k)| by counting the square roots. Omitted prime weights are negligible, assigning fraction one there. Thus on N^a<p≤N^b with 0<a<b<θ the averaged allowed fraction is ≤1/4+o(1) by (1). The larger sieve on the indices gives the weighted sum of reciprocals at most 1/2+o(1), since the diagonal costs O(N^(b−θ+o(1))). By Jensen this requires 4(b−a)≤1/2, impossible for a sufficiently small and b close to θ.

For the progression assertion, shorten each witness to its occupied endpoints. From ≥N^(1/4+ε) failures choose dyadic size and length ranges retaining ≥N^.25 shifts, then pass to limiting exponents. Each selected progression has N^(u+o(1)) terms carrying N^(s+o(1)) points with u≤1 and s≥u/4+ε. Choose any 0<a<b<min(s,.25).

Apply the larger sieve to the progression indices, dropping primes dividing the step on the band, which costs o(1) since its magnitude is at most N. The same argument with λ alone gives 4(b−a)≤u. If s>.25 add the elementary reciprocal lower bound one on primes from N^.25 to N^(s−η) for fixed small η>0, where the diagonal is negligible. Taking limits gives 4min(s,.25)+(s−.25)₊≤u. This contradicts u≤1 and s≥u/4+ε.

All assertions are conditional on the stated inputs. In particular proving that the shared smooth fibers contain more than the eighth-root number of points in a quadratic class remains open.
