# Exact finite Sidon sets of cubes

For [Erdős 1206(i)](https://lefttosolve.com/p/Erdos1206.erdos_1206.parts.i), restrict roots to 1 through N. Require distinct sums for unordered pairs, including repetitions. These are finite benchmarks, with no novelty claim. They do not establish a uniform linear bound.

| N | Forbidden subsets | Maximum number of roots |
|---:|---:|---:|
| 12 | 1 | 11 |
| 25 | 3 | 23 |
| 50 | 12 | 45 |
| 100 | 45 | 84 |

Run `python3 -B power-sums/cube_sidon.py` with Python 3.10 or later. The program prints one minimum deletion set per row. For 100, remove 2, 10, 17, 22, 29, 30, 33, 36, 45, 51, 54, 59, 63, 66, 69 and 72. The other 84 roots give 3,570 distinct unordered sums of two cubes.

## Why the search is exhaustive

As in [the collision generator](collisions.py), each equality between two different unordered pairs forbids keeping all indices in their union. A valid deletion set therefore hits every forbidden subset, and the converse holds too. Give each forbidden subset a bit. Each index covers a mask of bits.

For a nonempty remaining mask, choose any uncovered subset. At least one of its indices must be deleted. Recurse on the remaining bits for each choice and take the minimum plus one. The empty mask requires zero deletions. When one candidate covers a subset of another candidate's remaining bits, replacing the first with the second never increases the cost. This proves the pruning rule and the recurrence by induction on the number of uncovered bits. Finally the script checks the surviving pair sums directly.

A next test is to characterize when a collection of disjoint forbidden subsets gives a sharp upper bound. For larger instances, try splitting the search into connected components and compare state counts. Large benchmark values alone cannot settle the density question.

Compare with [OEIS A401479](https://oeis.org/A401479) and the [independent enumeration](https://github.com/leandrejack-afk/erdos-computations/blob/main/e1206/README.md). Treat overlapping values as replication.
