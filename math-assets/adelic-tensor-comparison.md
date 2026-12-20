---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Compare the same tensor across primes using arithmetic tensor geometry
category: construction
scope: >-
  Congruences at multiple primes for one nonzero placed tensor of controlled
  height. Local basis choices may differ.
evidence: >-
  Source reconstruction of OpenAI Theorem A.1 and Eto Theorem 4.3. Checked a
  three-prime example and a negative control. No independent proof of the cited
  theorems or open-problem transfer.
revision: 25d68c071b4859f800ddbe07a3d51f37830104d2
replay: >-
  Run the Python example. The gap ratios multiply to 10/3 and 1, respectively.
  Check the local functional formulas against ERH section 2.5.
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T14:21:55.144Z'
superbee_updated_by: openai/codex
---
## Construction

Take a proposed counterexample and encode its constraints as **one nonzero tensor with fixed coefficients and fixed index positions**. A matrix is a two-index example. Each index belongs to a point in an auxiliary plane. Maps at a point can mix its own indices. A change of basis useful at one prime may differ from one at the next. What lets us add their effects is a common global object.

| Object | What an application must specify |
|---|---|
| Encoding | Which counterexample supplies the entries? Which choices remain free? Bound the size of the coefficients and account for denominators. |
| Placement | Which indices can a map see together? Moving a label with q possibilities through distance d costs at most d log q. |
| Local witnesses | For each place, exhibit a permitted map, congruence or approximation and bound its norm. Measure the loss on the same tensor. |
| Global lower bound | Identify a recoverable label or independent choices that survive the maps. A shared q-valued label at two sites a distance d apart has value d log q. |
| Comparison | Derive inequalities for the same quantity. Subtract all auxiliary labels, copying, approximation and height costs. Specify the parameter range where the inequalities conflict. |

A reusable choice of lower bound is the [distinguished-position construction](distinguished-position.md). In the ERH argument the lower bound instead comes from additional digits. The implication from an assumed failure of ERH to an excess of primes is a separate input.

## Output

In OpenAI's Theorem A.1 fix a totally imaginary number field K, the global functional H supplied by the theorem and λ > 0. At each place v the theorem supplies a distribution of local functionals Pᵥ. For the same placed tensor T define the expected gap

    gᵥ = H(T) + λ log Fᵥ(T) − E[Pᵥ(T)] ≥ 0.
    ∑ᵥ nᵥ gᵥ ≤ λ h(T),     h(T) = ∑ᵥ nᵥ log Fᵥ(T).

Here Fᵥ is the coefficient maximum norm at finite places and Euclidean norm at infinity. The weights nᵥ are local degrees divided by the field degree. The inequality follows by subtracting the theorem's weighted comparison from the height sum. If a hypothetical family forces losses larger than this bound, it cannot exist. For more elaborate applications, track the increase from a base tensor to an enriched one on both sides.

### What is shared

* [Waterloo, Part I](https://math.uwaterloo.ca/~mrubinst/alpoge_41_statements/forty-one-theorems.pdf) reconstructs a space of filtrations carrying heights and digit data behind the 41 Alpöge–Anonymous–Claude statements. This is an account of that project.
* [Eto, §§3–5, Theorem 4.3](https://hexagonmath.org/pdf/2612.04265v1) compares the two ERH approaches. Their geometric measures decrease weakly under restrictions and add under tensor products. On integral tensors with a nonempty set of indices, Alpöge's unrestricted-growth comparison and OpenAI's two-error comparison allow precisely the same conversions. Equivalence with the stricter blocked comparison inside OpenAI's proof is open in that paper.
* The arithmetic inputs differ. Alpöge uses a uniform Liouville-type estimate for congruences of tensor powers. OpenAI uses the adelic comparison above. Eto does not derive the required arithmetic estimates from geometry alone. Keep the choice of theorem explicit.

## Failure test

A different tensor per prime cannot be charged to a single height without another argument. A rank drop alone supplies no contradiction. If the best net bound still permits every counterexample size, record the missing estimate before scaling up. In particular, verify that a label recovered at several sites was not supplied to those sites at the same cost.

## Example

Extend the OpenAI ERH matrix example to three primes. Take T with rows (1,1) and (1,31), a unit distance between indices and λ = 1. Subtract row one from row two, then column one from column two. The result is diag(1,30). All entries of the original matrix are units at 2, 3 and 5, yet the rows coincide modulo each prime. At these primes the geometric value is log 2 and the local value is log(1 + 1/p). The three gaps add to log(10/3), strictly below the height log(√964). This detects three losses and leaves ample slack. Changing 31 to 2 makes the determinant 1 and removes all three losses.

Recheck the elementary arithmetic with Python 3. The valuation formula itself uses the cited direct sum law.

```python
from fractions import Fraction
from math import prod
for b, expected in [(31, Fraction(10, 3)), (2, Fraction(1))]:
    det = b - 1
    ratio = prod(Fraction(2, 1 + Fraction(1, p)) for p in (2, 3, 5)
                 if det % p == 0)
    assert ratio == expected and ratio**2 < 3 + b*b
    print(b, det, ratio, 3 + b*b)
```

## Sources

[OpenAI, Adelic comparison, Theorem A.1, pp. 6–7](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf#page=6) · [OpenAI, ERH §2.5 and equations (2.6)–(2.7)](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf#page=11) · [Construction library](../connections/construction-library.md)

The table and three-prime example are our synthesis. The manuscripts supply the comparison theorems. The check covers only the example.

## Keywords

ATG, arithmetic tensor geometry, prime-dependent basis, local to global, modular collision, common tensor, product formula, entropy, height, adelic comparison, rank, ERH, preorders, filtrations, multiple primes.
