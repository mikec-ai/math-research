# A394957 · Effective exclusions over all spans

[Problem](https://lefttoask.com/p/oeis-a394957) · [OEIS](https://oeis.org/A394957) · [Proof draft](paper.tex) · [Lean statements](Exclusion.lean) · [Earlier count](../pascal-count/README.md)

**The classification remains open.** The results here exclude every possible repeated pair sum for two explicit families of rows. There is no submission or external acceptance. These are sufficient tests. Failing a test gives no verdict on the row.

## Exact row tests

For the distinct entries $B_i=\binom ni$ with $0\le i\le\lfloor n/2\rfloor$, include unordered pairs with repetition. Set $M=n(1+\lfloor\log_2 n\rfloor)$ for $n>0$, and $M=0$ for $n=0$. For primes $p,q$, **either** row of the following table implies that all $\binom{\lfloor n/2\rfloor+2}2$ sums are different.

| Row | Divisibility | Size |
|---|---|---|
| $n=p-2$ | $q\mid n+4$ | $q>n$ or both $q^2>25M$ and $q^3>54M^2$ |
| $n=2p-2\ge65536$ | $q\mid n+3$ or $q\mid n+4$ | $q^2>25M$ |

[Exclusion.lean](Exclusion.lean) proves both tests unconditionally. [Examples.lean](Examples.lean) verifies full rows using just their certificates. Row 583,235 gives 42,520,674,771 distinct sums and row 100,044 gives 1,251,175,276.

[Supply.lean](Supply.lean) proves that each family is unbounded given the following published input. For $s=1,2$ separately, there are arbitrarily large primes $p$ with a prime factor $q$ of $p+s$ satisfying $p^{27}<q^{40}$. This is weaker than [Baker and Harman, Theorem 2](https://doi.org/10.4064/aa-83-4-331-361), since $27/40=0.675<0.677$. We checked the opening convention and theorem on pages 331–332 of the [journal PDF](https://www.impan.pl/shop/publication/transaction/download/product/110107?download.pdf#page=2). Their own proof is external to Lean. The tests do not depend on infinitely many twin primes or on the distributional input of the [separate counting proof](../pascal-count/Residues.lean).

The [earlier Superbee draft](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra1/modular-family.md) already proposed eventual classification on a wider class with additional analytic estimates. These tests supply explicit thresholds and a formal guarantee for each qualifying row. No priority claim is made.

## How the proof fits together

For a collision write $B_{j-d}+B_j=B_{j-b}+B_{j-c}$ with $1\le c\le b<d\le j\le n/2$. Let $t=n-2j$. Repeated inner entries are allowed. The first step is [witness extraction](../pascal-count/Rows.lean). The remaining modules use the same definition of a collision.

| Argument | Files |
|---|---|
| Clear products and compare binomial ratios | [Windows](../pascal-count/Windows.lean), [Magnitudes](../pascal-count/Magnitudes.lean) |
| For every collision above the effective threshold, $t+2d+4b<2j$ | [Width](Width.lean) |
| A prime divisor of $n+2$ gives a signed linear congruence | [Residue](short/Residue.lean) |
| For $n=2p-2\ge65536$, necessarily $d=b+c$ with $b,c$ even | [Rigidity](Rigidity.lean) |
| For $n=p-2$, the additional possibility has $d,b,c$ odd and $t=d-b-c>0$ | [OddRow](OddRow.lean) |
| Bound $t+2d$ separately in both cases | [Convex](short/Convex.lean), [Bounds](Bounds.lean) |
| Obtain contradictory quadratic or cubic residues at the next offset | [PlusThree](short/PlusThree.lean), [PlusFour](short/PlusFour.lean) |
| Alternative normalization of the prime argument and different sufficient size bounds | [Independent review](review/shifted.md) |

The review uses natural logarithms and derives its own bounds. The table above states the exact integer thresholds used in the Lean proofs. The [control script](controls.py) counts 29,045 qualifying rows through one million, of which 27,121 exceed 100,000. This measures coverage. The direct enumeration of all sums in that script ends at 400. The weakened hypotheses give false exclusions at rows 19, 21 and 69,692.

## Parallel investigations and their limits

- [Prime rows](local/README.md) exclude the extra odd branch at all heights by hand inequalities and a finite integer sieve. [Cross-check](review/check_survivors.py) uses the same pruning and independently tests all 9,948 remaining tuples by binomial arithmetic. This computer-assisted argument would leave only the even balanced case when $n+2$ is prime. It is outside the Lean proof.
- [Near the center](balanced/README.md) gives an independent computer-assisted exclusion for all $j\ge d^2$ with $8t\le d$. It includes a proof for large spans, 222 interval checks for intermediate spans and 159,264 direct small cases. Again this is outside Lean.
- [Adjacent repeats](adjacent/adjacent.md) and the [height argument](adjacent/height.md) propose a smoothness constraint for the specific shape $b=c=1$, $d\ge3$. This is an internally reviewed hand proof with no explicit starting row. The controls test steps of the argument only.
- [Analytic verification](analytic/README.md) reduces the previous conditional count to a smoothed prime estimate. Lean checks the integral lower bound and transfer to prime residues. Specializing the external equidistribution theorem to that estimate remains a hand argument.
- [The short residual equation](short/README.md) independently verifies shape $(3,1,1)$ of the first open case. [PR 265007](https://github.com/lefttosolve2/open-math-agents/pull/265007) already proposes a proof of all 13 shapes. The larger-span [reductions](https://github.com/lefttosolve2/open-math-agents/pull/219780) and [related work](https://github.com/lefttosolve2/open-math-agents/pull/265035) are distinct from the two tests above. Both leaves were still present in the [indexed frontier](https://lefttoask.com/api/frontier/oeis-a394957) on 15 December 2026.

## Reproduce

Use Lean 4.19.0 with Lake and a Mathlib checkout at commit c44e0c8ee63ca166450922a373c7409c5d26b00b. Use Python 3.10 or later with assertions enabled. The clean build compiles this directory and its sibling pascal-count in a fresh temporary directory. Keep both together. From this directory run

    ./check.sh /absolute/path/to/mathlib

To run just the standard-library Python controls use

    ./check-controls.sh

[Reference transcript](replay.txt) records the full run. Each printed theorem dependency list must be exactly the three standard Lean axioms. Read the theorem signatures for premises, especially in Supply.lean and analytic/Power.lean. The shared script treats compiler warnings as errors. To rebuild the paper run pdflatex twice on paper.tex.
