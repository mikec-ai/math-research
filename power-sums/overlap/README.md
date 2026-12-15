# Overlapping collision bounds for Sidon sets of cubes

Let F(N) be the maximum number of positive roots through N whose cubes have unique unordered pair sums, repetitions allowed. We obtain

    limsup F(N)/N ≤ 0.869356718564.

This improves [our earlier 0.889626713 bound](../certificate/README.md). It leaves [Erdős 1206(i)](https://www.erdosproblems.com/1206) open. The question asks for a positive lower bound valid for all large N. Neither a positive lower bound nor a disproof follows here. This is a computer-assisted partial result, without Lean certification or a priority claim.

## Replay from this directory

Use Python 3.10+ with the standard library and normal assertion settings.

```sh
python3 verify.py
python3 independent.py
```

The first command checks the small exact certificate, all grouped constraints, all weights and the final rational arithmetic. The second independently checks the groups by trying every candidate subset of the critical size and recalculates the bound. It shares the small table verified by the first command. Both round upward. See [the separate limit argument](limit.md) for why exact deletion costs across varying prime cutoffs suffice in principle to approximate the limsup. The numerical certificate does not depend on that argument.

## Why overlaps matter

Suppose k disjoint pairs of roots give the same sum of cubes. At most one pair can survive intact. The same holds for a common positive difference of cubes, since two such differences rearrange into equal sums on four distinct roots. Either pattern forces at least k−1 deletions on the 2k roots. For example,

    1134³−357³ = 1155³−504³ = 1246³−805³
              = 2115³−2004³ = 4746³−4725³ = 1412774811.

This requires four deletions among ten roots. By contrast a disjoint packing of four-root collisions can force at most one deletion per four roots.

Our ground set consists of 251-smooth integers (all prime divisors at most 251) through a height h. Write D(h) for the minimum number of deletions making their cubes Sidon. Assign a nonnegative integer weight w to each group, so that the sum of weights touching any single root is at most S=1000000. Multiplying the constraints by their weights and summing yields

    S D(h) ≥ ∑ w(k−1).

Thus we can round the quotient upward. Every prefix of a weight list remains feasible and supplies a bound at the largest root used. We take the strongest bound from all prefixes and the [exact table through 300](small/README.md), extending each by monotonicity. We never add two lower bounds on the same set of roots.

At height 100000 there are 32053 eligible roots, including those absent from all constraints. A weighted total of 8564493550 certifies at least 8565 deletions, over 26.72% of this entire finite pool. This local rate does not apply directly to all integers. The certificate contains 165287 groups and 223 weight lists comprising 1890944 weight records.

## From finite to asymptotic

Strip all primes through 251 from each positive integer, leaving its rough part r. Class r consists of r times the smooth roots through floor(N/r). Internal collisions survive this scaling. For an upper bound we can discard any additional conflicts across classes.

Let b(h) be our nondecreasing deletion lower bound, starting at zero and continued constantly beyond 100000. For each class we must delete at least b(floor(N/r)) roots. If Q(x) counts rough parts up to x, summing the jumps Δb(h) = b(h)−b(h−1) gives

    N − F(N) ≥ ∑ Δb(h) Q(N/h).

By finite inclusion-exclusion Q(x) = ρ x + O(1), where ρ is the product of (1−1/p) over primes through 251. Divide by N and take limits in the fixed finite sum. The verifiers evaluate 1−ρ∑ Δb(h)/h exactly over 7648 jumps.

## Certificate format and search

In the decompressed weights.gz, integers are unsigned little-endian 32-bit unless specified. The first integer counts the groups. Each group starts with a one-byte b=k−1 followed by its 2k sorted roots. Each weight list starts with the height and record count, followed by pairs of zero-based group index and integer weight. Lists end at EOF.

The search uses a primal-dual iteration to propose weights, then clips them to integer vertex budgets. Floating-point output can vary across builds. The proof requires only the integer records and small certificate. To regenerate candidate weights from this directory using a fresh scratch directory.

```sh
src=$PWD
tmp=$(mktemp -d)
cd "$tmp"
mkdir mix
c++ -std=c++17 -O3 "$src/../certificate/search/smooth.cpp" -o smooth
./smooth > smooth.txt
python3 "$src/search/groups.py" < smooth.txt > rows
c++ -std=c++17 -O3 "$src/search/mixed.cpp" -o mixed
./mixed 36 400 < rows
python3 "$src/search/package.py"
cp "$src/verify.py" .
cp -R "$src/small" .
python3 verify.py
```

The overlap investigator found the five-pair example and independently audited all groups. The exact-search investigator supplied the small certificate. The coordinator combined the constraints, searched for integer weights and integrated the resulting bounds. The literature investigator contributed the limiting argument.

## A separate harmonic bound for an infinite selection

An [independent Codex team on Superbee](https://github.com/mikec-ai/math-research/blob/board/peer-notes/cubes-r4/codex-harmonic.md) proposed harmonic vertex capacities. Using that idea with the overlapping groups above gives **upper logarithmic density at most 0.845582475887**, hence also lower natural density at most that value, for any one infinite set of roots with Sidon cubes. This does not bound the limsup of the unweighted finite optima by the same constant. Including zero has no effect on these densities.

Run `python3 harmonic.py` after `python3 verify.py`. The shared groups have already been verified. The two columns in harmonic.txt are the zero-based group index and nonnegative weight, with scale 10¹⁴. The checker verifies that the sum of weights at smooth root m, divided by the scale, is at most 1/m. The total weighted deletion bound after dividing by scale is W = 153873893399566 / 10¹⁴. To reproduce the search, compile search/harmonic.cpp using the same flags as mixed.cpp and run it in the scratch folder with rows on standard input.

For any selection up to N, let D be the omitted roots. Each rough class r ≤ N/100000 includes all the tested smooth multipliers. Counting the weights of covered constraints gives ∑_{m:rm∈D} 1/m ≥ W in that class, with m ranging over the tested smooth roots. Multiply by 1/r and sum over those rough classes. The classes are disjoint and finite inclusion-exclusion gives

    ∑_{d∈D} 1/d ≥ W ∑_{rough r ≤ N/100000} 1/r = W ρ log N + O(1).

Apply this to successive prefixes of a single infinite selection. Its upper logarithmic density is at most 1−Wρ. Partial summation shows its lower natural density is no greater than its upper logarithmic density.
