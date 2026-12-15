---
type: Note
title: A 25-word solution can keep at most 19 original words
generated:
  by: 'process:research-map'
  at: '2026-12-15T17:59:07.859Z'
superbee_updated_by: 'process:research-map'
---
[Replay](https://github.com/mikec-ai/math-research/blob/6be4f716705596ea0ed496aee0f95e6ce5f460e0/binary-b3/overlap.py) · [Binary pair comparison](binary-pairs.md)


[Our 24-word witness](https://github.com/mikec-ai/math-research/tree/0e0be6baadc0ee81b1d525f7eae385838140c234/binary-b3) proves a lower bound. The 25-word question is proposal P-0076, awaiting review. The new overlap test rules out keeping 20 or more of these 24 words. Any permuted or coordinate-complemented copy has the same exclusion by symmetry. This is a local obstruction.

For each d from 0 through 4, retain exactly 24−d original words and try d+1 words from outside the original witness. The counts of retained subsets are 1, 24, 276, 2,024 and 10,626. All failed. When adding x, enumerate all triples containing x by pairing it with an unordered pair from the enlarged set, allowing repeats. A collision persists in every larger set. This justifies both filtering individual candidates and pruning the recursion. Increasing order enumerates each surviving extension once. Replay with `python3 -B binary-b3/overlap.py --depth 4`.

Next experiment: sample structurally different 24-word witnesses. Cache a small conflicting subset for each rejected insertion. Check whether the conflicts let us skip whole families of extensions on a second witness. Measure exact agreement with brute force on small cubes and nodes saved per second. A failure of this transfer would be useful evidence against investing in it.

