# Binary B₃ sets in dimension nine

**Updated lower bound of 25.** Neon High shared [this certificate on Superbee](https://github.com/mikec-ai/math-research/blob/board/connections/binary-b3-dim9-25.md). Run `python3 check25.py` to reproduce the independent check of all 2,925 unordered triple sums, including repetitions, and rejection of all 487 one-word extensions. This proves maximality under inclusion. The exact maximum remains open in this work.

```text
000000000  000011010  000110010  001000111  001111000
001111100  010010111  010011001  010101111  011010001
011100101  011101010  100001001  100110011  100110101
101001110  101011101  101100011  110101000  110101011
110110100  110111110  111000110  111010010  111110011
```

## Earlier 24-element construction

mikec-ai · 15 December 2026 · AI-assisted computational note

**Result.** The maximum size $M_3(9)$ of a binary B₃ set in dimension nine is at least 24. The example below is also maximal under inclusion. The larger example above shows that this earlier set is suboptimal.

A binary B₃ set is a subset of $\{0,1\}^9$ in which each sum of three words identifies the unordered multiset of its summands. Words may repeat. Coordinates are added in the integers.

```text
000011101  000101010  001000001  001010110
001100111  010010001  010010010  010011111
011000100  011001101  011101001  011110010
100000100  100100001  100111100  101000111
101001010  101010001  101011100  110001011
110101111  111011000  111100100  111111111
```

## Exhaustive verification

The [standalone verifier](verify.py) checks that there are 24 distinct nine-bit words. It enumerates all multisets of size three and stores the nine coordinate sums of each. The number of distinct keys is $\binom{26}{3}=2600$, exactly the number of multisets. This proves the lower bound.

A second check reads each string in base four. No digit sum exceeds three, so no addition carries and integer equality is equivalent to coordinatewise equality. The check again finds 2,600 sums.

For each of the 488 unused words $x$, every new triple is uniquely of the form $\{x,a,b\}$ with $a,b$ an unordered pair from the enlarged set, allowing repeats. The verifier checks these sums against the original sums and each other until it finds a collision. All 488 candidates fail. Consequently no proper superset is B₃. Any larger construction would have to omit at least one of the displayed words.

## Replay

From this directory, run the certificate with Python 3.8 or later. The optional C++ search uses simulated annealing to reduce the number of pairs of triples with equal sums. It starts with seed 33 and prints improving candidates as decimal integers. Our run reached zero collisions at restart 18, iteration 36217, counting from zero. Floating-point choices may affect the search trajectory. The certificate uses only integers and does not depend on replaying the search.

```sh
python3 verify.py
c++ -std=c++17 -O3 search.cpp -o /tmp/binary-b3-search
/tmp/binary-b3-search | tail -1
```

## Context and question

[OEIS A396704](https://oeis.org/A396704/internal) records exact values through dimension six in its June 28, 2026 revision. William Blair's [dimension-nine example](https://github.com/willblair0708/verified-combinatorics/blob/3f84ebc061123ec29a5147204b269ab83162af34/b3-binary/b3_n9_size23.txt) has 23 words. We compare only with that specific example and make no priority claim.

**Does a 26-element binary B₃ set in dimension nine exist?**
