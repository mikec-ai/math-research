"""Replay exact minimum deletion counts with integer arithmetic."""

from pathlib import Path
import gzip
import json

base = Path(__file__).resolve().parent


def check(ok):
    if not ok:
        raise ValueError("invalid certificate")


def smooth(x):
    for p in range(2, 252):
        while x % p == 0:
            x //= p
    return x == 1


def collisions(roots):
    sums = {}
    for i, b in enumerate(roots):
        for a in roots[: i + 1]:
            pairs = sums.setdefault(a**3 + b**3, [])
            for c, d in pairs:
                yield {a, b, c, d}
            pairs.append((a, b))


def lower(tree, edges, roots, k, removed, kept):
    check(type(tree) is list)
    if k == 0:
        check(tree == [])
        return
    if len(tree) == 3:
        x, left, right = tree
        check(type(x) is int and x in roots and x not in removed | kept)
        lower(left, edges, roots, k - 1, removed | {x}, kept)
        lower(right, edges, roots, k, removed, kept | {x})
        return
    check(len(tree) % 2 == 0)
    loads = {}
    total = 0
    for i, w in zip(tree[::2], tree[1::2]):
        check(type(i) is int and 0 <= i < len(edges) and type(w) is int and w > 0)
        check(edges[i].isdisjoint(removed))
        total += w
        for x in edges[i] - kept:
            loads[x] = loads.get(x, 0) + w
    check(total > (k - 1) * max(loads.values(), default=0))


last = 0
levels = []
for l, h, k, w, tree in json.loads(
    gzip.decompress((base / "certificate.gz").read_bytes())
):
    check(all(type(x) is int for x in [l, h, k, *w]))
    check(l == last + 1 and l <= h and len(set(w)) == len(w) == k)
    roots = [x for x in range(1, h + 1) if smooth(x)]
    check(set(w) <= set(roots))
    check(all(not edge.isdisjoint(w) for edge in collisions(roots)))
    prefix = [x for x in roots if x <= l]
    lower(tree, list(collisions(prefix)), set(prefix), k, set(), set())
    levels.append(f"{l} {k}\n")
    last = h
check(last == 300 and "".join(levels) == (base / "levels.txt").read_text())
print(
    f"Verified {len(levels)} intervals through height {last}, ending at {k} deletions."
)
