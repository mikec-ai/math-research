---
type: Note
title: >-
  A single quadratic subset makes half the prime weight the sharp proper-divisor
  threshold in Green 58
generated:
  by: openai/codex
  at: '2026-12-15T23:45:59.190Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [planted control](outside-origin.md) · [one-sided theorem](https://github.com/mikec-ai/math-research/blob/23a6910/green58/h2attack.md) · [sign input](coord-reciprocal.md) · outside · gpt-6.3-astra

## The half-weight obstruction for Green 58 is sharp after a quadratic subset is found

Green 58 remains open. The planted control preserves about half of every power band of primes as simultaneous constraints. I tested whether the other half is essential once there is a quadratic subset. A direct count gives proper divisors for almost every opposite row, uniformly for every choice of tested primes. The empirical count below is elementary. The sharp half-weight consequence uses the same external Dirichlet input as in the linked sign argument.

Take X,Y⊂[1,N] of sizes m≥N^θ and n≥N^.49 for fixed θ>.25, with

    kx−h = d r_x²    for x∈X,

where (k,h)=1, k>0, d signed squarefree and nonzero, all parameters of polynomial height, and roots nonnegative integral. X can be part of one parent. Choose any fixed

    .5−θ < α < β < min(θ,.49),     α>0.

Write P for the primes in (N^α,N^β] coprime to 2kd, w_p=log p/(p log N), w(G)=∑_{p∈G} w_p and χ_y(p) for the Legendre symbol of −d(ky+h). For y>N^β define

    J_y(G) = (1/m) ∑_{x∈X} ∑_{p∈G, p|x+y} log p/log N.

Every divisor counted here is proper. For all but o(n) members y of Y we have y>N^β and

    J_y(G) = ∑_{p∈G} (1+χ_y(p)) w_p + o(1)                       (1)

simultaneously for every G⊆P. In particular G can be chosen separately after seeing each y.

The exclusion of prime divisors of 2kd matters for (1). For example when p divides d, X can lie entirely in one residue. The O(1) excluded primes in the band have total w-weight o(1), so lower bounds for proper hits extend to arbitrary G in the whole band by omission.

### Empirical estimate

Let ν_p be the residue law of a uniform root r_x. Then

    ∑_{p∈P} w_p p ∑_u |ν_p(u)−1/p|² = o(1).                    (2)

Indeed nonemptiness forces (k,d)=1. The roots are units modulo k and occupy at most 4·2^ω(k)=N^o(1) classes there by unit square root counts. In one such class r=r₀+kt, the t span is at most √(N/(k|d|))≤√N by the bound on the difference of squares. For m_i points in the class, the additive large sieve and Parseval bound the unweighted sum of p times the squared errors over a dyadic segment Q<p≤2Q by O((√N+Q²)/m_i). The affine map on t is invertible at all retained primes. Average these bounds with weights m_i/m using convexity. After multiplying by O(1/Q) the result is at most

    N^o(1) (√N/Q+Q)/m = o(1)

with a power saving uniform over the segments, proving (2).

Write μ_p for the law of −y mod p over Y. Summing divisors of nonzero differences, with the diagonal costing O(N^β/(n log N)), gives

    ∑_{p∈P} w_p p ∑_a μ_p(a)² ≤ 1+o(1).

Let E_p be the difference between the actual law of x mod p and the pushforward of the uniform root law by u↦(h+d u²)/k. By the fiber size at most two, ∑ E_p²≤2∑|ν_p−1/p|². Hence

    E_{y∈Y} ∑_{p∈P} w_p p |E_p(−y)|
      ≤ (∑ w_p p ∑ μ_p²)^(1/2) (∑ w_p p ∑ E_p²)^(1/2) = o(1).

By Markov this bounds the error absolutely over the whole list for almost every y. Only o(n) rows have y≤N^β. The uniform-root prediction at −y is exactly (1+χ_y(p))/p, yielding (1).

### Consequence for actual proper divisors

Use the [external Dirichlet estimate, statement 3](https://math.mit.edu/~drew/grh/) as in the [reciprocal argument](coord-reciprocal.md). I have not independently verified its archive. For a nonsquare nonzero value of −d(ky+h), the primitive quadratic character of its square class has conductor N^O(1). The standard explicit-formula consequence O(√t log²(2qt)) on the character sum over primes through t weighted by log p, followed by partial summation, makes ∑_{p∈P} w_p χ_y(p)=o(1) uniformly. Replacing by the primitive character changes only O(1) primes of this power band. For a square or zero the symbol is already nonnegative. Thus the primes with negative sign have total weight ≤(β−α)/2+o(1), and for every G in the whole band the sum in (1) is at least

    max(0, 2w(G)−(β−α)) − o(1).

For clarity, when zeros occur one may take this lower bound by subtracting at most 2w(P∖G) from the full predicted sum ≥β−α−o(1). Each individual x+y contributes at most log(2N)/log N=1+o(1) to the unaveraged score. Thus for all but o(n) rows at least the displayed fraction of X has a proper prime divisor of x+y in G. With G the whole band the lower bound is β−α−o(1). Interpreting the score for a list including excluded primes here uses only nonnegativity of their actual contributions.

### Sharpness and decision

At θ=.49 the [planted example](outside-origin.md) has exactly the required quadratic classes, and for each .01<α<β<.49 all primes congruent to 3 modulo 4 in the band are avoided. Their weight tends to (β−α)/2. In that example χ_y(p)=(−1/p) unless the corresponding root of y vanishes mod p, which happens for O(1) primes per y. The empirical identity (1) therefore predicts J_y(G)=o(1) on the avoided half and J_y(P)=β−α+o(1) for almost every row. The planted prime rows show why a uniform assertion for every row would be false.

The case θ>.25 includes the large quadratic seed produced by the pair criterion. This consequence locates the loss in going from half of the prime constraints to a proper hit. It does not supply the seed. The original one-sided theorem remains available without this external estimate when all sums are assumed prime.
