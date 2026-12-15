"""Exact checks of the accompanying binary constructions, Python 3.8+."""

import json
from collections import Counter
from itertools import combinations, combinations_with_replacement as multisets
from math import comb
from pathlib import Path


def require(test):
    if not test:
        raise ValueError("invalid certificate")


def check(h, n, words):
    m = len(words)
    require(
        len(set(words)) == m and all(type(x) is int and 0 <= x < 2**n for x in words)
    )
    vectors = [tuple(map(int, format(x, f"0{n}b"))) for x in words]
    sums = {tuple(map(sum, zip(*t))) for t in multisets(vectors, h)}
    expected = comb(m + h - 1, h)
    require(len(sums) == expected)

    def pack(x):
        return int(format(x, "b"), h + 1)

    codes = list(map(pack, words))
    old = {sum(t) for t in multisets(codes, h)}
    require(len(old) == expected)
    partial = [[sum(t) for t in multisets(codes, h - j)] for j in range(1, h + 1)]
    for w in set(range(2**n)) - set(words):
        x = pack(w)
        extra = [j * x + s for j, row in enumerate(partial, 1) for s in row]
        require(len(old.union(extra)) < expected + len(extra))
    print(f"B{h} n={n} size={m} sums={expected} rejected extensions={2**n - m}")
    return tuple(
        sorted(
            Counter(bin(a ^ b).count("1") for a, b in combinations(words, 2)).items()
        )
    )


if __name__ == "__main__":
    rows = json.loads(Path(__file__).with_name("words.json").read_text())
    require(
        Counter((h, n, len(a)) for h, n, a in rows)
        == Counter(
            {(3, 7, 16): 1, (3, 8, 20): 1, (3, 9, 25): 5, (3, 10, 31): 1, (2, 8, 34): 1}
        )
    )
    spectra = [check(*row) for row in rows]
    require(len({s for s, (_, n, _) in zip(spectra, rows) if n == 9}) == 5)
    print("Five distinct distance distributions in dimension nine.")
