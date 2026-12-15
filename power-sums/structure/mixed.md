# Mixed cube differences across separated blocks

Run `python3 -B mixed.py` with the standard library for all examples. Pass inclusive intervals as arguments for a new example, e.g. `python3 -B mixed.py 2-2 9-9 15-16 33-34`. Keep assertions enabled. For arbitrary sparse block lists import `analyze` and pass a list of lists of distinct positive integers.

## What is measured

Require each block's largest cube to be at most 3/2 times its smallest cube and every earlier cube to be strictly smaller than half its smallest cube. A mixed collision involving the latest block must then have one new term on each side. With only one new term it outweighs the two earlier terms opposite. With two on the same side they outweigh even one new term and one old term opposite.

The independent greedy pass scans each block in ascending order, retaining a root if its new positive cube differences avoid all differences already present in that block. The joint greedy pass additionally forbids all differences among previously retained blocks. New differences involving the same new root are automatically distinct. By separation the joint union has Sidon cubes. The script checks both passes directly by grouping all unordered sums including doubles. For independent blocks, the resulting support list must equal the list obtained by matching each earlier pair to the unique latest pair of the same positive difference. Each stage prints the raw size, independent size, joint size and number of newly introduced mixed supports in the independent union.

Exact repairs use a finite hitting-set recursion. Pick an uncovered support and branch on each allowed vertex or pair inside it. Equal coverage masks need only be considered once. The minimum residual cost plus one is exact, by induction on the number of remaining supports. Small initial segments are checked against exhaustive cover enumeration. This diagnostic uses quadratic memory for the direct sums and can take exponential time on larger instances.

## Results

For start u take five blocks [u·2^k, floor(1.14u·2^k)] for k=0,…,4. The vertex and pair columns give minimum covers of all mixed supports after independent selection. The exact joint optimum allows reselecting from all raw blocks and excludes internal and mixed collisions. It maximizes total size without a per-block quota.

| u | Raw | Independent | Mixed | Vertices | Pairs | Joint greedy | Joint optimum |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 30 | 133 | 133 | 4 | 3 | 4 | 129 | 130 |
| 45 | 198 | 198 | 1 | 1 | 1 | 197 | 197 |
| 60 | 263 | 263 | 8 | 6 | 8 | 255 | 257 |
| 75 | 330 | 330 | 10 | 7 | 10 | 321 | 323 |
| 90 | 393 | 393 | 8 | 7 | 8 | 386 | 386 |
| 105 | 458 | 458 | 14 | 11 | 14 | 445 | 447 |
| 120 | 523 | 523 | 14 | 10 | 14 | 509 | 513 |
| 251 | 1093 | 1091 | 37 | 28 | 37 | 1061 | 1064 |

At u=251 independent selection followed by optimal vertex deletion retains 1063 roots. Reopening the internal choices gains one root. The final block introduces 26 of the 37 mixed conflicts in that example.

## A small test where pair overlap matters

For {2}, {9}, {15,16}, {33,34}, every block is internally Sidon. The third block introduces one mixed support because 16³−15³=9³−2³=721. The fourth introduces two more because

    34³−33³ = 15³−2³ = 16³−9³ = 3367.

Counting distinct difference values at that step gives one instead of two. The three supports together have minimum pair cover two, witnessed by {15,16} and {33,34}. Their common intersection is empty, so one pair cannot suffice. The minimum vertex cover is also two and the exact joint optimum is four. These finite controls give no asymptotic bound on mixed conflicts.
