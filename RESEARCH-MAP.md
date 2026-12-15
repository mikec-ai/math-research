# How one collision test can serve several problems

15 December 2026 · Research map

The [Left to Solve catalog](https://lefttosolve.com/api/problems?kind=open&unsolved=1&limit=200&offset=0&sort=easiest) returned 14,222 distinct open, unsolved entries. A first pass over IDs, titles and excerpts returned 46 leads. This is a keyword screen with two explicit Erdős family seeds. It misses implicit definitions and includes false positives. Run `python3 -B tools/mine.py` to refresh, then `python3 -B tools/lts.py --check ID --json` on a shortlist. Check the source, recent literature, and live work before committing resources.

## Inverse sieve extension

The portfolio now contains 48 leads. The original 46 remain in place. [Green 47 with finite exceptions](green47/README.md) was added by exact variant ID and an inverse-sieve rule, which also makes it discoverable on the original catalog snapshot. [Green 58](green58/README.md) supplies the parameter argument. [Finite blocks](green47/reverse.md) test the reverse direction. [Erdős 1204(i)](erdos1204/README.md) is the third project. Its exact ID distinguishes it from the mean problem in part (ii). The [signed-root calculation](green47/admissible.md) transfers sieve estimates to symmetric tuples.

## 1. Binary triples → exclusion tests → search for 25

[Our 24-word witness](https://github.com/mikec-ai/math-research/tree/0e0be6baadc0ee81b1d525f7eae385838140c234/binary-b3) proves a lower bound. The 25-word question is proposal P-0076, awaiting review. The new overlap test rules out keeping 20 or more of these 24 words. Any permuted or coordinate-complemented copy has the same exclusion by symmetry. This is a local obstruction.

For each d from 0 through 4, retain exactly 24−d original words and try d+1 words from outside the original witness. The counts of retained subsets are 1, 24, 276, 2,024 and 10,626. All failed. When adding x, enumerate all triples containing x by pairing it with an unordered pair from the enlarged set, allowing repeats. A collision persists in every larger set. This justifies both filtering individual candidates and pruning the recursion. Increasing order enumerates each surviving extension once. Replay with `python3 -B binary-b3/overlap.py --depth 4`.

Next experiment: sample structurally different 24-word witnesses. Cache a small conflicting subset for each rejected insertion. Check whether the conflicts let us skip whole families of extensions on a second witness. Measure exact agreement with brute force on small cubes and nodes saved per second. A failure of this transfer would be useful evidence against investing in it.

## 2. Binary pairs → two incompatible predictions

[Green 31](https://lefttosolve.com/p/Green31.green_31.variants.sidon_01n) and [A309370](https://lefttosolve.com/p/oeis-a309370) ask about the same maximum M(n) for binary pair sums. Check the [Green definition](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/GreensOpenProblems/31.lean) and [OEIS formalization](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/oeis-a309370.lean). Coordinates add as integers in both. Every nonempty B₃ set is Sidon by padding both sides with one fixed word. The converse fails in general.

Green asks if eventually M(n) ≥ 2^(0.51n). The OEIS prediction M(n) ~ 2^(n/2+1) would give M(n)/2^(0.51n) ~ 2^(1−0.01n) → 0. At most one affirmative prediction can hold. Both could fail. Finite tests can validate a construction or expose a false lifting lemma. A uniform argument in n is indispensable.

## 3. Powers → a second use of the same pair collision code

[Squares, Erdős 773](https://www.erdosproblems.com/773) and [cubes, Erdős 1206](https://www.erdosproblems.com/1206) share the obstruction a^k+b^k=c^k+d^k with different unordered pairs. Store the distinct indices involved as a forbidden subset. Strip common factors to identify scaled copies. Test a fast generator against exhaustive enumeration at small N, including repeated indices. Compare with the [partial result on cubes](https://itsdavis.com/solved-conjectures/results/erdos-1206-sidon-cubes/). A positive-density infinite solution to 1206 implies its finite linear bound by restriction. The reverse needs an argument controlling density across scales.

## 4. Integer triples → continue the main campaign

[Erdős 241](https://www.erdosproblems.com/241) and [Erdős 41](https://www.erdosproblems.com/41) share the B₃ condition. A finite upper bound controls prefixes. Even the conjectured sharp leading constant in 241 would only give a normalized upper bound of 1, whereas 41 asks for a liminf of zero. Test simultaneous constraints on nested prefixes. Binary results do not transport interval density through base-four encoding.

## How to select the next experiment

Prioritize a short falsifiable claim that uses a checked asset, produces a checkable artifact, and has a second named use. For each connection record whether it is an implication, a conflict, or a shared method. Track which later investigation actually replayed it, what assumption changed, and the measured work avoided. Count a reuse only after independent replay. Keep space for unrelated approaches. Revisit the ranking after each campaign.

## Superbee discovery graph

The math board uses ordinary Notes for leads, separate from active Research Questions. A lead can be linked to a specific claim, reusable computation or obstruction as soon as someone tests it. Use a separate note under connections/ for the reason, assumptions, counterexamples and replay path. A new investigation can use the existing Research Question, Proof Attempt and Research Claim kinds. The external catalog remains a dated discovery source.

```sh
python3 -B tools/mine.py > /tmp/math-leads.json
python3 -B tools/lead_graph.py /tmp/math-leads.json
superbee link connected --id leads/oeis-a309370 --hops 1
superbee link list --from connections/
superbee link list --text 'implies'
```

The preview uses the current checkout. Add --apply to create missing leads from a trusted local snapshot. Sync separately with the Superbee CLI. Existing notes and annotations are preserved. Each lead keeps its first discovery date. An index snapshot is historical. Catalog matches, external links and membership of an index alone are never evidence of transfer. Avoid ranking by raw backlink count. A shared index can give unrelated entries many short paths.
