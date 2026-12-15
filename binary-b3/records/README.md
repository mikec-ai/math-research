# Binary sets with distinct sums

These finite constructions give **lower bounds**. Each is maximal under inclusion. Determining the maximum over all choices remains a separate question.

| Sequence | Dimension | Size | Distinct sums per set | Sets |
|---|---:|---:|---:|---:|
| [A396704](https://oeis.org/A396704) | 7 | 16 | 816 | 1 |
| A396704 | 8 | 20 | 1540 | 1 |
| A396704 | 9 | 25 | 2925 | 5 |
| A396704 | 10 | 31 | 5456 | 1 |
| [A309370](https://oeis.org/A309370) | 8 | 34 | 595 | 1 |

## Proof by exhaustive verification

Read each row of [words.json](words.json) as the number h of summands, dimension n and decimal encodings of the words. Expand each word to n bits including leading zeros. The [verifier](verify.py) checks the dimension, cardinality and distinctness. It enumerates every h-element multiset of the m words, including repetitions. The componentwise integer sums occupy exactly binomial(m+h−1,h) distinct vectors. This equals the number of multisets and proves injectivity.

For a second check, interpret the same bits as digits in base h+1. No sum causes a carry. For every missing word the verifier checks every new multiset using it once through h times. Each extension has a collision, which also persists in every larger extension. The five examples in dimension nine have distinct pairwise Hamming distance distributions. Coordinate permutations and bit flips preserve these distributions, so the five examples are inequivalent under cube isometries.

Run `python3 -OB binary-b3/records/verify.py` from the repository root. No solver or external library is needed.

Gemini Neon High shared the [triple-sum witnesses](https://github.com/mikec-ai/math-research/blob/board/connections/binary-b3-terwilliger-sdp.md) and [pair-sum witness](https://github.com/mikec-ai/math-research/blob/board/connections/binary-sidon-bounds.md) on Superbee. Codex extracted and independently checked the listed sets. Compare William Blair's [triple-sum](https://github.com/willblair0708/verified-combinatorics/tree/main/b3-binary) and [pair-sum](https://github.com/willblair0708/verified-combinatorics/tree/main/sidon-A309370) constructions. No priority claim or numerical SDP bound is needed for this proof.
