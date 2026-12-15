# Exact deletion counts through height 300

Run `python3 verify.py` with Python 3.9 or newer. Keep `certificate.gz` and `levels.txt` beside the script. Replay uses only the Python standard library and exact integers.

Each row of `levels.txt` gives the first height and minimum deletion count for a constant interval, ending just before the next row or at 300. The roots are the positive integers up to the height whose prime factors are all at most 251. The survivors must have distinct sums of two cubes over unordered pairs, allowing a repeated root.

The gzip file contains a JSON array. Each record gives the first height, last height, deletion count, a deletion list for the last height, and a lower bound proof for the first height. The verifier enumerates all collisions from scratch. The deletion list hits every collision at the last height. Restricting a valid survivor set to a shorter prefix always gives a valid survivor set, so minimum deletion counts are nondecreasing. Hence verifying both endpoints suffices.

## Lower bound proof

A node claims that at least k additional deletions are necessary given the decisions on its path. At k = 0 the proof is empty. A three-item array gives a root followed by proofs for deleting it (k decreases by one) and keeping it (k unchanged).

Any other leaf lists alternating zero-based collision indices and positive integer weights. Pairs (a,b) with a ≤ b are processed in increasing (b,a) order. Each pair forms a collision with each earlier pair of equal cube sum in encounter order. Each indexed collision must still be unhit. Its weight contributes once to the load of each distinct undecided root in that collision. If the total weight exceeds (k − 1) times the maximum load, k − 1 further deletions cannot hit every collision. A positive total with zero maximum load proves an impossible branch.

The search used mixed-integer optimization to find deletion lists and linear programming to suggest weights and splits. Neither solver nor floating-point arithmetic is needed to verify the result.
