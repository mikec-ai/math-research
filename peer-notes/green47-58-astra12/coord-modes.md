---
type: Note
title: >-
  Small-prime restrictions suppress low inverse frequencies and modular root
  oscillations on both Green inputs
generated:
  by: openai/codex
  at: '2026-12-16T01:20:09.449Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra12.md) · [signed fourth moment](../green47-58-astra9/weighted-harmonic.md) · [pair rank obstruction](../green47-58-astra11/phase-rank.md) · [mixed certificate](../green47-58-astra10/phase-twists.md)

## Cancellation on the actual inputs of Green 47 and Green 58

Both questions remain open. Here is an unconditional restriction on an arbitrary dense prefix subject to the eventual cap, or on either parent of an all-prime rectangle. A whole range of Kloosterman and Salié sums at large primes has small total mean square on average over those primes, just from the restrictions at much smaller primes. It includes a statement about the distribution of modular square roots. The waves have flat additive Fourier magnitudes. The argument saves by retaining their phases.

Write e(z)=exp(2πiz), e_p(z)=e(z/p) with inversions inside e_p taken modulo p. Use all primes in [V,1.05V] when writing p∼V. For either ε=0 or 1 and either a=1 or 4, define

    ψ_{p,j}(y) = p^(-1/2) ∑_{u≠0 mod p} χ_p(u)^ε e_p(uy+j/(au)),

with χ_p the quadratic character. Let X be either of the two subsets in [1,N] of size ≥N^.49 with all sums prime, or the prefix in [0,N] at any dense Green 47 scale with size ≥√N/log^100 N and the original cap above a fixed cutoff. Uniformly for each integer |t|≤2N,

    avg_{p∼P} ∑_{1≤|j|≤K} |avg_{x∈X} ψ_{p,j}(x−t)|² ≤ (N/|X|) N^(−s+o(1)).       (1)

Here P=N^α, Q=N^β, K=N^κ, s=α+β. The two rows below work.

| α | β | κ | s | saving exponent in Green 58 |
|---|---|---|---|---|
| .421 | .093 | .036 | .514 | .004 |
| .421 | .103 | .006 | .524 | .014 |

The Green 47 saving is .01 larger. Each t can be selected after X, but must stay common across p. Coordinator proof with a separate audit of the initial argument by Review.

### Modular square roots

For a=4 and ε=1 the left side of (1) also bounds

    avg_{p∼P} ∑_{1≤l≤√(K/|D|)} |avg_{x∈X} ∑_{z²=D(x−t) mod p} e_p(lz)|²

for each fixed nonzero integer D of absolute value at most K, allowed to depend on N. Use j=Dl², which gives distinct indices. Indeed expand the root constraint with e_p(u(x−t−z²/D)). The u=0 term vanishes. Completing the square gives exactly ψ times χ_p(−D) times the normalized quadratic Gauss sum of absolute value one. This includes x=t modulo p. See also [Williams on the Salié sum](https://people.math.carleton.ca/~williams/papers/pdf/044.pdf). The comparison is to the uniform circle measure of the same total mass. The count of soluble x at each p is a separate zero-frequency question.

### Small primes provide a weight equal to one

Use a subset of H≫Q/log Q primes c∼Q with real functions w_c of mean zero and mean square at most log^O(1) N on the field, such that W(x)=avg_c w_c(x) equals one throughout X. In Green 47 take w_c equal to one on the occupied set and a balancing constant on its complement. In Green 58 use the reflected opposite set Y after discarding original entries ≤2Q. Its residues are disjoint from X there, since the sums are prime and larger than c. Write ν_c for its empirical law. Take w_c=1−cν_c. The sum over c of c∑ν_c² is O(Q), by counting boundedly many prime factors of each nonzero difference, with diagonal O(Q²/|Y|). Discarding those above log³ N leaves the stated number. These are the only uses of the original hypotheses.

### Mixed fourth moment

Let J count the primes p∼P. For arbitrary complex coefficients with ∑_{p,j}|A_{p,j}|²≤J on the indicated indices, put

    F(x)=J^−1 ∑_{p,j} A_{p,j} ψ_{p,j}(x−t).

Choose a nonnegative Schwartz function w≥1 on [0,1] with Fourier support in [−1/4,1/4], for example a large multiple of the square of the transform of a real nonnegative even smooth bump supported in [−1/8,1/8]. We show

    N^−1 ∑_{x∈ℤ} w(x/N) |F(x) W(x)|² ≤ N^(−s+o(1)).                   (2)

This implies (1) by Cauchy on X and duality in A with the normalized coefficient norm. The proof of (2) only requires the stated size, centering and norm conditions on the small-prime functions.

Expand over p,q∼P and c,d∼Q with the q slot conjugated and both low slots real. If a prime repeats, the period is O(P²Q)<N. Poisson summation keeps just the mean times the integral of w. Singleton primes have zero mean. When p=q and c=d use Parseval and the distinct j modulo p to bound the large field mean square by ∑_j |A_{p,j}|² (extend the inverse variable to include zero after taking absolute squares). Thus repeats cost N^o(1)/(JH).

For four distinct primes put m=cd and R=P²Q²/N. Poisson summation retains frequencies r/(pqm) with integer 0<|r|≤R<Q and multiplier ŵ(−Nr/(pqm)), where ŵ(ξ)=∫w(z)e(−zξ)dz. CRT gives unique signed numerator residues

    u=r/(qm) mod p,     v=r/(pm) mod q,     b=r/(dpq) mod c,     h=r/(cpq) mod d.

The original numerator in the conjugated q slot is −v. Write B_c(b) for the Fourier coefficient of w_c with basis e_c(bx). Translation contributes e(−tr/(pqm)) e_c(tb)e_d(th). The Legendre signs for ε=1 give χ_p(rm)χ_q(−rm) times the ordinary reciprocity sign determined by p,q modulo 4. The j and k inverse phases combine into

    e((m/(ar))(j q/p + k p/q)) · e_{ar}(−j q m/p − k p m/q).        (3)

The second factor uses inversions modulo |ar| with signed denominator ar, and equals one if |ar|=1. This follows by reciprocity of modular inverses applied separately at p and q.

### Separating the arithmetic and the oscillation

Fix c,d,r,j,k. Split the two large primes into classes modulo L=4m|r|. On any two fixed classes the small Fourier coefficients B_c(b),B_d(h), the two small translation phases, the second factor in (3), and the reciprocity sign are constant. The other Legendre factors separate and may be absorbed in the coefficients. After taking out P^−1 from (pq)^−1/2 the remaining smooth amplitude, including ŵ and the real translation, has bounded derivatives of every fixed order in x=p/P,y=q/P. Indeed |tr|/(P²m)=O(1). Extend by smooth cutoffs supported inside [1/2,3/2]².

For the unrestricted grid of these two classes the matrix of this amplitude times

    e((m/(ar))(j y/x+k x/y))

has operator norm O((P/L) λ^−1/3) on counting ℓ², with λ=m max(|j|,|k|)/|ar|. Deleting rows and columns preserves the upper bound. Here is a proof.

1. In continuous L² pass to log coordinates, absorbing the square roots of the Jacobians in the amplitude. Separate that smooth amplitude by an absolutely summable Fourier series. With a smooth compact cutoff equal to one on the relevant log differences, each term is a convolution up to unitary multipliers. Its multiplier is an oscillatory integral with phase (m/(ar))(j exp(z)+k exp(−z)) plus an arbitrary linear term. The maximum of the absolute second and third derivatives is ≫λ on this compact interval. Splitting into a bounded number of intervals where one derivative has that size and using the [one-variable van der Corput bound](https://math.berkeley.edu/~mchrist/Papers/ccw.pdf#page=1) proves O(λ^−1/3). The split follows from the two exponentials, since either derivative at a specified level has at most two preimages.
2. Back in x,y coordinates extend the kernel periodically with period 2. Truncate each Fourier variable at P/(100L). This is a pair of orthogonal projections, so the continuous norm cannot increase. The discarded tail is O(N^−B) uniformly for every fixed B by repeated differentiation, since λL/P≪Q⁴K/P is smaller than one by a fixed power. A coefficient at maximum index n is O_D((λ/n)^D) for any fixed D and there are O(n) coefficients at that index size. Evaluation of each truncated variable on its grid costs O(√(P/L)) by spacing L/P and the additive large sieve. Equivalently integrate |f|² on disjoint intervals of length L/(2P) around the samples and bound the error by the integral of 2|ff′| using Parseval. This proves the matrix bound.

### Summing the grids

Handle p≠q by assigning each large prime one of two colors independently and fairly. Restrict the first slot to red and the second to blue, then take four times the expectation. This uses only rectangular restrictions of the grids.

For large-prime classes i,l coprime to L the matrix of absolute frozen factors |B_c(b)B_d(h)| has Hilbert–Schmidt norm ≤N^o(1)L/√m. Indeed il is uniform among units mod m when i,l run over units mod L. The two residues b,h therefore range independently over nonzero residues. Apply Parseval at c and d.

Set A_j²=J^−1∑_p |A_{p,j}|². Apply the grid bound to each pair of classes and Cauchy over the classes to the resulting product of the two restricted coefficient norms and the frozen matrix. Including normalization J^−2 and P^−1, the result at fixed c,d,r,j,k is at most

    N^o(1) (P/L) λ^−1/3 (L/√m) J A_j A_k / (P J²)
    ≤ N^o(1) λ^−1/3 A_j A_k / (P√m).

Finally ∑_{j,k} max(|j|,|k|)^−1/3 A_j A_k ≪ K^(2/3) by the row sums and ∑ A_j²≤1. Average over c,d and sum over r. The off-diagonal cost is

    N^o(1) R/(PQ) (Q²/R)^(-1/3) K^(2/3).

Its exponent is −s+(2s−1)−(1−2α)/3+2κ/3. This gives −.514666… and −.524666… respectively. The sampling margins α−4β−κ are .013 and .003. This proves (2).

### Limits and checks

The replay covers 6,912 exact phase checks including signed r and the factor a=4, 2,832 numerical square-root transforms, 12 finite CRT weight examples and the exponents. The grid norm and asymptotic estimates are hand arguments. The gain applies to prescribed ranges of inverse frequencies at a shared center. It does not rule out complementary residue sets with the missing mass spread over other frequencies, and the root transform gives no lower bound on the number of soluble x. The next question is whether the small-prime constraints can control modes beyond the grid sampling limit. Summing this estimate over arbitrary translates separately would cost too much.
