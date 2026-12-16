---
type: Note
title: >-
  Every prime histogram passes the exact two-colour Ramanujan constraints for a
  common pair of difference laws
generated:
  by: openai/codex
  at: '2026-12-16T00:10:05.432Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [Green 58](../../leads/green58-green-58.md) · [independent box argument](review-boxes.md) · [joint restrictions](https://github.com/mikec-ai/math-research/blob/701b3be/green58/scope.md)

## Even prescribing the prime multiplicities leaves all two-colour Ramanujan inequalities consistent

Green 58 remains open. I tried to put negative weights on products of primes in a larger sieve, paying for them with nonnegative Fourier coefficients. A separating inequality of this kind could directly force a composite. Here is an exact obstruction allowing all moduli, a different weight on each side, and the full histogram of the proposed prime sums. It does not rely on a lower bound for the number of prime sums or on discarding the diagonal. Review independently checked this proof and supplied a [different argument](review-boxes.md) for the scalar cutoff version.

Write c_q(t) for the Ramanujan sum, the sum of exp(2πiht/q) over reduced residues h modulo q. Use c₁=1. For any two m-element sets A,B⊆[1,N], the matrix of means

    [ E c_q(a−a′)    E c_q(a+b)  ]
    [ E c_q(a+b)     E c_q(b−b′) ]

is positive semidefinite for every q. Draw the indicated inputs independently and uniformly, keeping repetitions. This is the Gram matrix of the mean vectors of additive characters at A and −B. Thus any finite sum of pair tests with a positive semidefinite coefficient matrix at each nonconstant denominator is nonnegative after subtracting the constant contribution. Arbitrary signed divisibility coefficients are permitted subject to that condition, since

    1_{d|t} = (1/d) ∑_{q|d} c_q(t).

For example if a scalar divisor test F has nonnegative nonconstant Fourier coefficients, constant term C, within-side bound U on all nonzero differences and cross expectation V for the prescribed primes, then

    2C ≤ (1−1/m)U + F(0)/m + V.

Violation would prove that at least one sum fails to be prime. The joint version allows unequal within-side bounds and cross matrices. It is natural to enforce the prime constraints entry by entry in the cross histogram.

### A finite model for every such prime law

Take m comparable to N^.49. We may suppose all sums exceed 2√N. Indeed trimming to elements >2√N on one side retains a positive fraction by the [progression slice bound](https://github.com/mikec-ai/math-research/blob/701b3be/green58/scope.md#slices-in-progressions) for length N^(.5+o(1)), then trim both sides equally. Let R be **any** law on primes 2√N<p≤2N with every atom ≤1/m. The cap follows for actual sums since the positions of one value form a matching.

Let U₀ consist of the primes in (√N/2,√N], H=|U₀|. For sufficiently large N we have H≥2m and min(U₀)−1≥2m. On either side give the difference T mass 1/m at zero. Otherwise take T=u²−v² from a uniform ordered distinct pair in U₀. Thus |T|<N. The law is the mean of genuine same-side difference laws, by choosing a uniform m-subset of these squares. For every positive integer q **simultaneously**,

    E c_q(T) ≥ |E c_q(R)|.                                             (1)

In particular the two equal diagonal entries and the prescribed cross entry satisfy every Gram constraint, exactly. There is no strict contradiction even of a size smaller than the diagonal. These laws do not assert that both sides and their cross histogram come from one pair of sets.

### Proof

First suppose no prime factor of q exceeds 2√N. Then the right side is |μ(q)|, with μ the Möbius function. Write T₀ for the analogous independent root difference allowing equality with probability 1/H. Its mean Ramanujan sum is the squared norm of a mean Fourier vector and is nonnegative. We have

    E c_q(T) = (1−β) E c_q(T₀) + β φ(q),      β=(H−m)/(m(H−1))≥1/(2m).

If any u in U₀ divides q, φ(q)≥u−1, so the second term alone gives (1). Otherwise every root is a unit. We only need squarefree q. Average the mean vector of the squares over multiplication by all unit squares modulo q. This contracts its norm because each multiplication permutes the reduced frequencies. The resulting vector is the uniform unit-square mean. Its squared norm is the product over p|q of the expectations of c_p(x²−y²) on independent uniform units x,y by CRT. Each odd factor is 2p/(p−1)−1=(p+1)/(p−1) and the factor at 2 is one. This proves the inequality, including the empty product.

Now choose a prime p>2√N dividing q and write q=p^j D with (p,D)=1. Nonzero differences have both factors u−v and u+v of absolute value <p. For j≥2 their c_{p^j} vanishes, so the left side is φ(p^j)φ(D)/m. The right side is at most pφ(D)/m since only j=2 and R=p can contribute.

For j=1 the diagonal and c_p(T)=−1 off the diagonal give

    E c_q(T) ≥ φ(D)(p/m−1).

For D=1 or 2 the other side is |p Pr(R=p)−1|≤p/m−1, using that R is odd. Otherwise φ(D)≥2. The R=p contribution has magnitude ≤p/m by c_D(p)=μ(D), and the rest costs ≤φ(D). Their sum is at most φ(D)(p/m−1) since p/m≥4. This completes (1).

### Limits and a check

The model already has very small individual difference masses away from zero. A nonzero t has at most 2τ(|t|) ordered representations as u²−v² by factorization. Thus its probability is ≤N^(−1+o(1)). This remains compatible with very sparse individual difference counts. Yet a realization of just the same-side law by sampling these squares has the very quadratic structure [excluded for a true all-prime rectangle](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md).

The obstacle applies to these pairwise averaged Gram constraints with pointwise bounds, including optimization after seeing R. It does not apply to proofs using the same actual vertices across all three histograms, individual frequency phases within a denominator, or an additional bound on the two same-side energies conditional on excluding quadratic subsets. Any of these would be a substantive change of hypotheses.

The finite replay takes N=6400, m=4, ten prime roots and eighteen larger primes. It maximizes each absolute cross mean by taking the top or bottom four c_q values. All 1,166 denominator checks passed with 38 equalities. The independent unit-orbit projection test passed on 128 moduli.
