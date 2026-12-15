# The conditional expectation on one representation level

**Claim.** Let A,B⊆[1,N] have size M=⌈N^.49⌉ and every sum prime. Write r_S(g)=#{x∈S:x−g∈S}. By the [mixed moment proof](cubic-moment.md), after exchanging A and B if necessary,

    M₃ = ∑_g r_A(g) r_B(g)² ≤ N^(1.490+o(1)).

Then |A+B|≥N^(.776−o(1)). The **squared** multiplicity must be on B, which will supply the translated averaging measure. No bound on the mixed energy is needed in this deduction.

This builds on the [Astra spectral argument](https://github.com/mikec-ai/math-research/blob/board/peer-notes/green47-58-astra3/attack-spectral.md) and [partition argument](https://github.com/mikec-ai/math-research/blob/board/peer-notes/green47-58-astra3/weighted-partitions.md). The two main changes are to use the fourth Schatten moment on the large modes and to use the same representation level on both lists of modes. The latter allows the sieve for distinct frequencies to see the actual squared mass on the level. On same-prime pairs we retain the independent, unrestricted law instead.

## Conditional expectation and choice of level

Take independent uniform X,Y from A,B and let H=X+Y. Write r(h) for the number of representations. If the conclusion fails by a fixed power along a sequence, choose a dyadic level G={h:m≤r(h)<2m} with Pr(H∈G)=ρ≫1/log N and m=N^(t+o(1)) for fixed t>.204, after passage to a subsequence. Indeed the pairs on r(h)<N^(.204+ε) have negligible probability if |A+B|≤N^(.776−2ε). On this level

    |G|≤M²/m,     ∑_h Pr(H=h, H∈G)² ≤ 2m/M².

All function spaces use the original probability measures. Define T:L²(X)→L²(H) by conditional expectation given H, and T_G=1_G T. In orthonormal point bases,

    ‖T_G‖_HS² = |G|/M ≤ N^(.49−t+o(1)),
    (T_G* T_G)_{x,x'} = (1/M) ∑_{h∈G, h−x,h−x'∈B} 1/r(h)
                      ≤ r_B(x−x')/(Mm).

The matrix entry of T at (h,x) is 1/√(M r(h)) when h−x∈B and zero otherwise. Squaring and summing the preceding entry bound gives

    ‖T_G T_G*‖_HS² = ‖T_G* T_G‖_HS² ≤ M₃/(M²m²) ≤ N^(.510−2t+o(1)).    (1)

## Prime family

Set b=.286, α=.184, P=N^b. Choose J=N^(b+o(1)) primes p=N^(b+o(1)) at most P such that each of the following laws has residue density mod p of squared L² norm ≤N^o(1) relative to uniform.

* The original X and Y laws.
* The law of X on A after deleting points ≤P, renormalized.
* The conditional law of Y given H∈G.

Indeed each law has maximal atom ≤1/(ρ M) up to a constant. For any such law μ, counting prime divisors of differences gives

    ∑_{p≤P} log p ∑_{a mod p} μ(a mod p)² ≤ log N + O(P/(ρ M)).

Take P exp(−√log N)<p≤P. Its log(p)/p weight is √log N+O(1) by Mertens. Markov with threshold (log N)² leaves the required number of primes. The trimmed X occupies at least p/(log N)² residues by Cauchy. Their negatives are all missed by every Y, since a prime sum with trimmed X exceeds p. Consequently the conditional Y law also misses this fraction.

Use e(z)=exp(2πiz). Write u(i),v(i) for E e(iX), E e(iY), and z(i)=E[e(iY)|H∈G]. Index all nonzero frequencies i=a/p modulo one for the chosen primes. By Parseval the full sums of squares of each transform at each prime are ≤N^o(1). The nonzero mass of z at each prime is at least 1/(log N)² by the missing classes, so

    ∑_i |z(i)|² ≥ N^(b−o(1)).                                      (2)

Write x_i=e(iX), h_i=e(iH), k_i=1_G h_i. Then ⟨x_i,T_G* k_i⟩=ρ z(i) with inner product conjugate linear in the first argument. Also

    ⟨k_j,k_i⟩ = w_G(i−j),    w_G(ξ)=E[1_G e(ξH)].

For frequencies on distinct primes the differences have multiplicity at most two by CRT and spacing ≥P^−4 between distinct values on the circle. Hence the ordinary additive large sieve on [2,2N] gives

    ∑_{i,j on distinct primes} |w_G(i−j)|² ≪ (N+P⁴) 2m/M²
                                             ≤ N^(.164+t+o(1)).     (3)

## Large modes

Take |z(i)|²≥N^−α, so there are ≤N^(α+o(1)) per prime. For R=∑ k_i k_i* on this list,

    ρ²∑ |z(i)|² ≤ ∑ ‖T_G* k_i‖² = tr(T_G T_G* R) ≤ ‖T_G T_G*‖_HS ‖R‖_HS.

We have ‖R‖_HS²=∑|w_G(i−j)|². The same-prime terms contribute ≤N^(b+α+o(1)), since ∑_{a mod p}|w_G(a/p)|²≤∑_{a mod p}|u(a/p)v(a/p)|²≤N^o(1) by Parseval and pointwise domination of the residue law by the unconditioned law. Thus (1) and (3) give an exponent for the square of the large-list mass at most

    .510−2t + max(.470, .164+t) < .572=2b,

where the strict inequality uses t>.204 and ρ^−1=N^o(1).

## Small modes

Use the complementary list and C=∑ z(i) x_i k_i*. Hilbert–Schmidt duality gives

    ρ∑ |z(i)|² = ⟨C,T_G*⟩_HS ≤ ‖C‖_HS ‖T_G‖_HS.

The same-prime part of ‖C‖_HS² is the sum over p of the squared norms of the individual prime blocks C_p. Each such norm only increases if we remove the right projection 1_G, replacing k_i by h_i. For this unrestricted block the squared norm is bounded by

    ∑_{i,j at p} |z(i)z(j)| |u(i−j)| |u(i−j)v(i−j)| ≤ N^o(1).

Indeed at any fixed difference the sum of |z(i)z(j)| is ≤N^o(1) by Cauchy, and ∑_{a mod p}|u(a/p)v(a/p)|≤N^o(1). Thus the same-prime contribution is ≤N^(b+o(1)).

On distinct primes, Cauchy with (3) bounds the absolute contribution by

    N^((.164+t)/2+o(1)) ‖D‖_HS,    D=∑ |z(i)|² x_i x_i*,

since ‖D‖_HS²=∑_{i,j}|z(i)z(j)|² |u(i−j)|². To bound D, form F=∑ x_i x_i* over all residues at all chosen primes, including the zeros with repetition. Then 0≤D≤N^−α F. In orthonormal point coordinates D has diagonal ≤N^(b+o(1))/M, and F has diagonal ≤P²/M. Off diagonal F has entries M^−1∑_{p|x−x'} p=O(P/M) since |x−x'|≤N has O(1) prime factors in the chosen band. Therefore

    ‖D‖_HS² ≤ N^−α tr(DF) ≤ N^(−α+o(1)) (P³/M + P ‖D‖_HS).

It follows that ‖D‖_HS≤N^(.102+o(1)), since (3b−.49−α)/2=.092 and b−α=.102. Thus the square of the small-list mass has exponent at most

    .49−t + max(.286, (.164+t)/2+.102) < .572=2b.

This contradicts (2) together with the large-list estimate. At t=.204 both exponent comparisons are non-strict, so the conclusion carries a vanishing exponent loss.
