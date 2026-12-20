"""Finite controls for the three bounds on the square with one zero entry."""

from collections import Counter
from itertools import combinations, product
from math import comb, log2, sqrt

from audit import check


def letters(n, weight):
    return [
        sum(1 << i for i in selected) for selected in combinations(range(n), weight)
    ]


def seven():
    """Build the three cyclic rectangles, their transposes and the last block."""
    blocks = []
    for i in range(3):
        row = (1 << i, (1 << i) | (1 << ((i + 1) % 3)))
        col = (0, 1 << ((i - 1) % 3))
        blocks.extend([(row, col), (col, row)])
    blocks.append(((0, 7), (0, 7)))
    cells = Counter((x, y) for rows, cols in blocks for x, y in product(rows, cols))
    target = {(x, y) for x, y in product(range(8), repeat=2) if not x & y}
    check(set(cells) == target | {(7, 7)}, "wrong extra cell")
    check(set(cells.values()) == {1}, "cell repeated")
    check(len(target) == 27 and 7**16 < 2**45 and 45**2 < 8 * 16**2, "strict cost")


def packing(n):
    """Take the first feasible half-set, enforcing freshness on both sides."""
    total, width = comb(n, 3 * n // 8), comb(n // 2, 3 * n // 8)
    size = width // 2
    count = total // (4 * width)
    check(size * 2 == width and count >= 2, "rounding")
    full = (1 << n) - 1
    candidates = letters(n, 3 * n // 8)
    halves = letters(n, n // 2)
    used = (set(), set())
    packed = 0
    for a in halves:
        options = [
            [x for x in candidates if x & mask == x and x not in seen]
            for mask, seen in zip((a, full ^ a), used)
        ]
        if min(map(len, options)) < size:
            continue
        row, col = [items[:size] for items in options]
        check(all(x & y == 0 for x, y in product(row, col)), "rectangle leaves support")
        for seen, items in zip(used, (row, col)):
            check(seen.isdisjoint(items), "repeated letter")
            seen.update(items)
        packed += 1
        if packed == count:
            break
    check(packed == count, "too few blocks")
    check(all(len(side) == size * count for side in used), "missing letters")
    return packed


def cover(n):
    """For small n choose a best cover set by enumeration at each step."""
    full = (1 << n) - 1
    count = 0
    for k in range(n + 1):
        # For each fixed union u, its submask x uniquely determines y.
        pending = {(u, x) for u in letters(n, k) for x in range(1 << n) if u & x == x}
        check(len(pending) == comb(n, k) * 2**k, "level size")
        draws = 0
        while pending:

            def covered(a):
                return {(u, x) for u, x in pending if a & u == x}

            choices = [covered(a) for a in range(1 << n)]
            a = max(range(1 << n), key=lambda h: len(choices[h]))
            keep = choices[a]
            check(len(keep) * (1 << k) >= len(pending), "below average")
            for u, x in keep:
                y = u ^ x
                check(x & a == x and y & (a ^ full) == y, "mask")
                i = x.bit_count()
                check(
                    comb(a.bit_count(), i) * comb(n - a.bit_count(), k - i)
                    <= comb(n, k),
                    "oversized rectangle",
                )
            count += len(keep)
            pending -= keep
            draws += 1
        check(draws <= (2 * n + 1) * 2**k, "too many cover sets")
    check(count == 3**n, "lost pairs")
    return count


def h(p):
    return -p * log2(p) - (1 - p) * log2(1 - p)


if __name__ == "__main__":
    seven()
    check([packing(n) for n in (8, 16)] == [3, 71], "packing sizes")
    print("Seven blocks cover the 27 cells once plus (7,7). Packed 3 and 71 blocks.")
    print(
        f"Cover through n=7: {sum(cover(n) for n in range(1, 8))} disjoint pairs checked."
    )
    w = 2 * sqrt(2)
    print("Bounds in bits, rounded for display:")
    print(
        f"Lower {w * h(3 / 8) + (2 - sqrt(2)) * h(3 / 4):.10f}, "
        f"preflat upper {(w * log2(7) + 4) / 3:.10f}, "
        f"flat upper {2 * log2(1 + 2 ** sqrt(2)):.10f}."
    )
