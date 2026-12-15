"""Mixed positive cube differences and exact repairs of small block examples."""

from itertools import combinations, combinations_with_replacement
from collections import defaultdict
from functools import lru_cache
import argparse


def greedy(roots, forbidden=()):
    chosen = []
    avoid = set(forbidden)
    for y in sorted(roots):
        new = [y**3 - x**3 for x in chosen]
        if avoid.isdisjoint(new):
            chosen.append(y)
            avoid.update(new)
    return chosen


def differences(roots):
    return {y**3 - x**3 for x, y in combinations(sorted(roots), 2)}


def mixed(old, new):
    """New must be Sidon in cubes. Old need not be. Record all old multiplicities."""
    pairs = {}
    for x, y in combinations(sorted(new), 2):
        z = y**3 - x**3
        if z in pairs:
            raise ValueError("new block has repeated cube difference")
        pairs[z] = x, y
    return [
        (a, b, *pairs[b**3 - a**3])
        for a, b in combinations(sorted(old), 2)
        if b**3 - a**3 in pairs
    ]


def direct(roots):
    """Independent enumeration by equal unordered sums including doubles."""
    seen = defaultdict(list)
    result = []
    for x, y in combinations_with_replacement(sorted(roots), 2):
        group = seen[x**3 + y**3]
        for a, b in group:
            result.append(tuple(sorted(set((a, b, x, y)))))
        group.append((x, y))
    return result


def cover(edges, width):
    """Minimum number of vertices (1) or unordered pairs (2) hitting every support."""
    masks = defaultdict(int)
    for i, e in enumerate(edges):
        for choice in combinations(e, width):
            masks[choice] |= 1 << i
    inverted = {m: c for c, m in masks.items()}
    options = [[] for e in edges]
    for m in inverted:
        for i in range(len(edges)):
            if m >> i & 1:
                options[i].append(m)

    @lru_cache(None)
    def solve(left):
        if not left:
            return ()
        i = (left & -left).bit_length() - 1
        candidates = options[i]
        if all((a & left) == 1 << i for a in candidates):
            candidates = candidates[:1]
        return min(((inverted[a],) + solve(left & ~a) for a in candidates), key=len)

    return solve((1 << len(edges)) - 1)


def blocks_check(blocks):
    previous = 0
    for b in blocks:
        if not b or len(b) != len(set(b)) or min(b) <= previous:
            raise ValueError("blocks must be nonempty, unique and increasing")
        if 2 * max(b) ** 3 > 3 * min(b) ** 3:
            raise ValueError("block too wide")
        if 2 * previous**3 >= min(b) ** 3:
            raise ValueError("separation too small")
        previous = max(b)


def analyze(blocks):
    blocks_check(blocks)
    independent = []
    joint = []
    conflicts = []
    sizes = []
    for block in blocks:
        a = greedy(block)
        b = greedy(block, differences(joint))
        fresh = mixed(independent, a)
        sizes.append((len(block), len(a), len(b), len(fresh)))
        independent.extend(a)
        joint.extend(b)
        conflicts.extend(fresh)
    assert sorted(direct(independent)) == sorted(conflicts)
    assert direct(joint) == []
    pv = cover(conflicts, 1)
    pp = cover(conflicts, 2)
    raw = direct(sum((list(b) for b in blocks), []))
    repairs = cover(raw, 1)
    return dict(
        stages=sizes,
        independent=len(independent),
        joint=len(joint),
        mixed=len(conflicts),
        vertices=len(pv),
        pairs=len(pp),
        optimum=sum(map(len, blocks)) - len(repairs),
        raw=len(raw),
    )


def tests():
    assert direct([1, 9, 10, 12]) == [(1, 9, 10, 12)]
    assert mixed([1, 9], [10, 12]) == [(1, 9, 10, 12)]
    assert mixed([2, 9, 15, 16], [33, 34]) == [(2, 15, 33, 34), (9, 16, 33, 34)]
    tiny = analyze([[2], [9], [15, 16], [33, 34]])
    assert (tiny["mixed"], tiny["pairs"], tiny["vertices"], tiny["optimum"]) == (
        3,
        2,
        2,
        4,
    )
    for n in range(12, 19):
        edges = direct(range(1, n + 1))
        for width in (1, 2):
            choices = set(c for e in edges for c in combinations(e, width))
            for k in range(len(edges) + 1):
                if any(
                    all(any(set(c) <= set(e) for c in trial) for e in edges)
                    for trial in combinations(choices, k)
                ):
                    assert k == len(cover(edges, width))
                    break
    assert len(cover([(1, 2, 3, 4), (1, 2, 5, 6)], 2)) == 1
    assert len(cover([(1, 2, 3, 4), (1, 5, 6, 7)], 2)) == 2
    assert len(cover([(1, 2, 3, 4), (1, 5, 6, 7)], 1)) == 1
    assert analyze([range(76, 86), range(138, 142)])["mixed"] == 1
    for n in range(1, 45):
        b = greedy(range(1, n + 1))
        assert not direct(b)
        assert len(differences(b)) == len(b) * (len(b) - 1) // 2


def geometric(start, steps):
    return [range(start * 2**k, 114 * start * 2**k // 100 + 1) for k in range(steps)]


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("blocks", nargs="*", help="inclusive first-last intervals")
    args = parser.parse_args()
    tests()
    if args.blocks:
        print(
            analyze(
                [
                    range(int(s.split("-")[0]), int(s.split("-")[1]) + 1)
                    for s in args.blocks
                ]
            )
        )
    else:
        print("tiny", analyze([[2], [9], [15, 16], [33, 34]]))
        for start in [30, 45, 60, 75, 90, 105, 120, 251]:
            print(start, analyze(geometric(start, 5)))
