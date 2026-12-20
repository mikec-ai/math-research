---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Recover the position of one exceptional factor in a tensor power
category: construction
scope: >-
  A background block and one exceptional factor, a shared guess and a local
  decoder. Need a uniform insertion bound and error control.
evidence: >-
  Matched the construction in OpenAI abc and Vojta. Tested only the ideal scalar
  decoder and a failed control at five sizes. No new arithmetic application.
revision: 25d68c071b4859f800ddbe07a3d51f37830104d2
replay: >-
  Run the Python example for m = 2, 3, 4, 8 and 16. Compare the identity
  response with the all-ones response.
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T14:21:55.440Z'
superbee_updated_by: openai/codex
---
## Construction

Suppose one block C can be distinguished from a background block U. Can a local test recover **where** C occurs, while inserting it costs little? This construction is used in OpenAI's abc and Vojta manuscripts.

1. Put C in each possible position k among m − 1 copies of U. Sum the m products with k recorded at one site only. For m = 3 the words are CUU, UCU and UUC.
2. Bound the cost of all positions jointly, relative to m copies of U. Both arguments need a bound independent of m up to a specified cutoff. Their reasons for obtaining it differ.
3. Give two other sites a shared guess j. They apply a decoder at the guessed factor. Ideally it annihilates U and returns an identity on C. Only j = k survives. Now three sites agree on the position.
4. Copy the position to the fourth site. With distinct blocks at **every** site, apply the direct sum law. Deduct the cost of sharing the guess and copying the label.
5. Relate the actual and ideal outputs. Both manuscripts need bounds on the rank of the error viewed as a matrix in two different ways. A perfect test in a toy model does not pay this cost.

## Output

An m-way label shared across the four sites contributes W log m in the ideal direct sum of equal-value blocks, where W is half the perimeter of their convex hull. If the two guessing sites are distance d apart, bringing in their shared guess costs d log m. Compare the residual gain after copying, background terms and error allowances with the insertion bound **at an admissible m**. A contradiction requires a strictly positive excess after all deductions.

The [adelic comparison model](adelic-tensor-comparison.md) gives the context for an insertion bound. In abc, a step with small increase among a long sequence and a separation of heights control all positions together. In Vojta, local simulations by helper blocks and divisibility estimates control the insertion. These inputs must be rebuilt for any new problem.

## Failure test

Charging the m positions separately may spend the full log m gain. A decoder that also passes the background can destroy the label. Check both error ranks, whether every site really has separate blocks, and whether the cutoff is large enough. A growing ideal gain alone gives no contradiction.

## Example

Use U = (1,0) and C = (0,1). With the test G = (0,1), the scalar response to guess j when the exceptional position is k is the identity matrix entry at (j,k). With G = (1,1) all responses equal one. The latter matrix has rank one and contains no information about k. This isolates the decoding step without any estimate of insertion cost.

```python
U, C = (1, 0), (0, 1)
def response(m, G):
    def test(j, k):
        word = [U] * m
        word[k] = C
        return sum(x*y for x, y in zip(G, word[j]))
    return [[test(j, k) for k in range(m)] for j in range(m)]

for m in (2, 3, 4, 8, 16):
    assert response(m, (0, 1)) == [[int(j == k) for k in range(m)] for j in range(m)]
    assert response(m, (1, 1)) == [[1]*m for j in range(m)]
    print(m, 'both controls passed')
```

## Sources

[OpenAI, The abc conjecture, pp. 7–8 and §§9–12](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abc-conjecture-December-11-2026/paper.pdf#page=7) · [OpenAI, Vojta's conjecture and strong Bombieri–Lang, p. 7 and §5](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf#page=7) · [Construction library](../connections/construction-library.md)

## Keywords

ATG, arithmetic tensor geometry, distinguished position, hidden index, selector, decoder, tensor power, direct sum, local test, exceptional factor, shared label, rank of flattenings, abc, Vojta.
