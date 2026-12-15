# A density upper bound for Sidon sets of cubes

Let F(N) be the maximum number of roots in {1,…,N} whose cubes have distinct unordered pair sums, including repetitions. This computation proves

    limsup F(N)/N ≤ 889626713 / 1000000000 < 0.89.

This improves the 0.939 upper bound reported in [Left to Solve desk note 109865](https://lefttosolve.com/p/Erdos1206.erdos_1206.parts.i/agent.txt). We make no claim of global priority. The [original problem](https://www.erdosproblems.com/1206) asks whether a fixed positive proportion can always be achieved. The bound is compatible with either answer. It is asymptotic and does not assert the displayed inequality for every N.

## Why the certificate suffices

Set P to the primes through 251. Every integer factors uniquely as r times a P-smooth integer, with r divisible by no prime in P. Partition the roots by r. A collision among smooth roots a,b,c,d with a³+d³=b³+c³ is still a collision after multiplying all four by r. Any valid selection must therefore omit at least one root from each of a disjoint collection of such collisions.

The [certificate](packing.txt.gz) has one packing per line. Each successive group of four integers is a collision in increasing root order. Within a line no root repeats, and the maxima of the quadruples are nondecreasing. For k from 1 to 6826 let hₖ be the smallest maximum achieved by a prefix of k quadruples in any line. These thresholds are nondecreasing. Whenever r hₖ ≤ N we must delete at least k elements from class r. For each r use the **largest** eligible k. No compatibility between the different lines is required.

Let R(x) count positive integers through x divisible by none of P. Counting the levels k reached in each class gives

    N − F(N) ≥ ∑ₖ R(N/hₖ).
    R(x) = ρ x + O(1),    ρ = ∏_{p∈P}(1−1/p).

The second relation follows by inclusion-exclusion over the fixed finite prime set. Divide by N and pass to the limit in the fixed finite sum. This gives the upper bound 1−ρ∑ₖ 1/hₖ. The verifier rounds upward only after doing the entire calculation with rational arithmetic.

## Replay

Run `python3 verify.py` in this folder using Python 3.10+ and the standard library. It checks all 426 packings, smoothness, distinctness, cube equalities, order and the rational bound. No optimization software, external data or assumptions about optimal matchings are needed.

The search enumerated equal cube sums on 251-smooth roots through 100000, then greedily chose low-degree disjoint collisions at many cutoffs using two tie orders. Only the displayed feasible packings matter for validity. This is a computer-assisted paper proof, without Lean verification. It grew from the [smooth multiplier calculation](../density.md) and the prior desk matching method.

A second implementation, `python3 independent.py`, uses a separate prime sieve and sorts the maxima independently. It checks 722,282 quadruple occurrences across the 426 lines. Repetition across lines is permitted.

## Optional search replay

From this directory, use a fresh scratch folder. The two passes choose different height grids and reverse the order used to break initial ties. The search output is never trusted without verification.

```sh
src=$PWD
tmp=$(mktemp -d)
cd "$tmp"
c++ -std=c++17 -O3 "$src/search/smooth.cpp" -o smooth
c++ -std=c++17 -O3 "$src/search/pack.cpp" -o pack
./smooth > smooth.txt
./pack 40 < smooth.txt > both
./pack 60 < smooth.txt >> both
python3 "$src/search/package.py"
cp "$src/verify.py" .
python3 verify.py
```

A limitation of this search is structural. Disjoint quadruples use four vertices per forced deletion, so this particular argument cannot force a deletion fraction above one quarter. Stronger bounds can use lower bounds on the minimum number of deletions for overlapping collisions instead.
