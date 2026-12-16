---
type: Note
title: Sparse CRT lists have a negligible fourth norm at a Green 58 prime band
generated:
  by: openai/codex
  at: '2026-12-16T00:59:38.474Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [Outside’s list bound](outside-labels.md) · [spike proposal](../green47-58-astra10/falsify-spikes.md) · [harmonic](../green47-58-astra9/weighted-harmonic.md)

## The fourth moment of arbitrary short residue lists is below the threshold on a different prime band

Green 58 remains open. At P=N^.32 a prime rectangle would force a large fourth moment even after deleting the largest N^.004 atoms at **each** prime. The stronger claim here controls the entire fourth norm of these atoms on the ambient interval, allowing arbitrary support choices and phases. An upper bound on the diffuse part is still missing. The argument is unconditional.

### A list-recovery estimate in fourth norm

Use J≍P/log P primes in [P,1.05P]. Write μ_p for the law of a uniform a in A⊆[1,N] with |A|≥N^.49, and retain the primes G with C_p=p∑μ_p²≤log³ N. This costs o(J) primes by ∑ C_p≪P, counting divisors of differences. Choose any V_p of at most N^.004 residues, independently at each prime. Set

    F(b)=J^−1 ∑_{p∈G} p μ_p(−b) 1_{−b mod p ∈ V_p}.

Then for every block I of N consecutive integers in [−N²,N²],

    ∑_{b∈I} F(b)^4 ≤ N^(.486+o(1)).                                      (1)

The same bound holds for the absolute fourth power with arbitrary complex multipliers of modulus ≤1, even if chosen per b on the same lists. Ordering each list by decreasing mass, split it into groups with ranks h through 2h−1, h a power of 2. Each mass there is at most (log³ N/(P h))^1/2. This includes a singleton, which is why we retain the energy cutoff. For one such group let L(b) count its hits on −b over p and F_h be the corresponding part of F. Put W=Ph. Then

    F_h(b) ≤ N^o(1) min(1, L(b)/√W).

Indeed the second bound follows by rank and the first from ∑ μ_p(−b)≤O(1)+J/|A|. Each nonzero a+b in this range has boundedly many prime divisors of size P. The zero case contributes at most J/|A|. There are O(log N) groups, so it suffices to prove (1) for each.

For L(b)≤N^.122 use ∑_{b∈I} L(b)^3 ≪ N h³. In the expansion, a triple involving i distinct primes has at most h^i allowed residue classes modulo their product. The product is O(P³)<N, hence the count per class is O(N/P^i), and there are O(P^i) choices. This handles i=1,2,3. Thus the small counts cost at most N^(1+.122+o(1)) h/P² ≤ N^(.486+o(1)).

For a dyadic count L≤L(b)<2L above this cutoff (constant factors harmless), apply (1) of [Outside](outside-labels.md) after translating and reflecting the block and lists. With K=⌊N/P³⌋ the contribution is at most

    N^o(1) min(1,L⁴/W²) [(W/L)³ + (K/P)(W/L)⁴ + P√K W³ h/L^(11/2)].

In the first term the maximum is at L=√W and gives W^(3/2)≤N^.486. Bound the other two terms with L⁴/W². The second gives (K/P)W²≤N^.368. The third gives P√K W h/L^(3/2)≤N^(.32+.02+.324+.004−.183)=N^.485. This proves (1).

### Consequence for a prime table

Write D(b)=J^−1∑_{p∈G}(1−p μ_p(−b)). If all sums A+B are prime with |B|≥N^.49 then D(b)=|G|/J for b∈B above 1.05P. In the weighted L⁴ norm with measure N^−1 w(b/N) as in the harmonic note, ‖D‖₄≫N^(−.51/4).

Remove the selected entries of μ_p and subtract the mean of the resulting deficit on each field. Call the new average D₀. Its difference from D is F minus the average of μ_p(V_p), with denominator J. That average is at most N^o(1) √(N^.004/P), by Cauchy. Summing (1) over N-blocks with the Schwartz weight and bounding the tails |b|>N² trivially, we obtain

    | ‖D‖₄−‖D₀‖₄ | ≤ ‖D−D₀‖₄ ≤ N^(−.514/4+o(1)).

Consequently a prime rectangle requires ‖D₀‖₄⁴≫N^−.51. For deletion of the largest ⌊N^.004⌋ masses, every residual centered local function has magnitude ≤N^(.158+o(1)). Its squared field norm is still polylogarithmic. In the Poisson expansion every tuple with a repetition has period O(P³)<N. Singletons have zero mean. The cases of two pairs and four identical primes together cost O(P^−2 log^O(1) N), using the field norm and the elementary maximum bound by √p times that norm. The remaining distinct signed terms must therefore give the stated lower bound. This is a separate band with frequency indices up to O(P⁴/N)=O(N^.28). The .256-band upper bound is unchanged.

### Why use coding and signal recovery here

A list-recovery decoder asks which messages can meet many of the prescribed coordinate lists. [Guruswami, Sahai and Sudan](https://people.csail.mit.edu/madhu/papers/2000/gss-conf.pdf) study weighted agreements in Chinese remainder codes. In either band a message pair can share at most three coordinates. The elementary pair counting bound for one prescribed residue needs L²>3J to beat the pair term, whereas the earlier proposed obstruction has L≈J/√P, giving L²/J≍1/log P. Outside uses a fourth coordinate after conditioning on three, together with the integer size of the remaining factor. This is the extra information used here.

The [coherent measurement matrices of Bailey, Iwen and Spencer](https://www.math.ksu.edu/~cvs/bailey_iwen_spencer-fourier.pdf) suggest testing whether larger coordinates already recover the messages. Indeed for a modulus pq with distinct band primes p,q and L₀=⌈N^.49⌉ fixed messages, every other message agrees with each one on at most three unordered pairs. Thus the fraction of modulus pairs at which any prescribed outside message looks like one of those L₀ messages is O(L₀/J²)=o(1). Messages in the list agree at every pair. This recovers an arbitrary list exactly by a majority vote, so exact recovery alone cannot distinguish a prime table from a composite one. A genuine advance needs the single-coordinate constraint on every row and column, or a bound for the remaining fourth norm.

The replay checked all four exponents by rational arithmetic, the weighted bounds at 1,605 scale pairs, 246,064 pointwise divisor counts and 560 triple counts. The incidence estimate and the passage to the full norm are proof arguments.
