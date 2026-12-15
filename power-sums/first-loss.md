# When does cube uniqueness first cost a square Sidon set a root?

For roots in {1,…,N}, let S(N) be the largest size of a set whose squares have distinct unordered pair sums, allowing repetitions. Define J(N) by requiring the same roots to also have distinct unordered pair sums of cubes. Compare sums separately within each exponent.

**The first strict gap is N = 26.** For N from 1 through 25 the maxima agree. At 26, S = 17 and J = 16. At 27 both equal 17. This finite question draws on [Erdős 773](https://www.erdosproblems.com/773) and [1206](https://www.erdosproblems.com/1206). Neither asymptotic problem is resolved. No priority claim is made.

## Certificate

The only square-optimal root set at 26 is

    1 2 4 5 6 8 12 13 15 18 20 21 22 23 24 25 26

It contains 2, 18, 20 and 24. Since 2³ + 24³ = 18³ + 20³ = 13,832, this set fails for cubes. This is its only cube collision. Deleting any one of these four entries attains 16. At 27 a joint witness is

    1 2 3 4 5 6 9 12 14 16 19 20 23 24 25 26 27

## How to reproduce the exhaustive bounds

Run `python3 -B power-sums/first_loss.py` from the repository root with Python 3.10 or later. [The script](first_loss.py) first computes exact deletion covers of the [collision sets](collisions.py) for squares, then their union with the cube conflicts. The [cover argument](benchmarks.md) applies to either family.

A second enumeration uses the equivalent condition that all positive differences of distinct squares are unique. Indeed a repeated positive difference rearranges to a nontrivial equal pair sum, and ordering a nontrivial equal sum yields a repeated positive difference. For each prefix the search adds roots in descending order, rejecting a branch when a new difference repeats or too few roots remain. New differences sharing the smallest root are mutually distinct. The search rules out size S(N)+1, then tests square optima for a joint witness by direct cube sums. At 26 it enumerates every square optimum. Both computations ran in one investigation.
