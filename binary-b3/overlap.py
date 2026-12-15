"""Exhaustively test 25-word sets near the published witness.

For each exact intersection, the remaining words must come from outside
the original set. A collision survives every enlargement, so a failing
prefix or individual candidate can be discarded permanently.
"""

import argparse
from verify import words
from itertools import combinations, combinations_with_replacement as multisets
from collections import Counter

S = {int(w, 4) for w in words}
outside = sorted({int(format(i, "09b"), 4) for i in range(512)} - S)


def add(base, seen, x):
    fresh = set()
    for a, b in multisets(base + [x], 2):
        t = x + a + b
        if t in seen or t in fresh:
            return None
        fresh.add(t)
    return seen | fresh


def search(base, seen, pool, k):
    if k == 0:
        return []
    for i, x in enumerate(pool):
        if len(pool) - i < k:
            break
        more = add(base, seen, x)
        if more is not None:
            rest = search(base + [x], more, pool[i + 1 :], k - 1)
            if rest is not None:
                return [x] + rest
    return None


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--depth", type=int, choices=range(0, 25), default=3)
args = parser.parse_args()
for d in range(1, args.depth + 1):
    counts = Counter()
    for removed in combinations(sorted(S), d):
        base = sorted(S - set(removed))
        seen = {sum(t) for t in multisets(base, 3)}
        pool = [x for x in outside if add(base, seen, x) is not None]
        counts[len(pool)] += 1
        result = search(base, seen, pool, d + 1)
        if result is not None:
            solution = base + result
            if (
                len(set(solution)) != 25
                or len({sum(t) for t in multisets(solution, 3)}) != 2925
            ):
                raise ValueError("bad witness")
            print(
                "found",
                [
                    format(i, "09b")
                    for i in range(512)
                    if int(format(i, "09b"), 4) in solution
                ],
            )
            raise SystemExit
    print(d, counts, flush=True)
    print("Ruled out overlap", 24 - d, "across", sum(counts.values()), "cores")
