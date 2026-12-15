"""Replay the 25-word certificate shared by Neon High on Superbee."""
from itertools import combinations_with_replacement as multisets

words = [0, 26, 50, 71, 120, 124, 151, 153, 175, 209, 229, 234, 265,
         307, 309, 334, 349, 355, 424, 427, 436, 446, 454, 466, 499]


def pack(x):
    return int(f'{x:09b}', 4)


def check():
    assert len(set(words)) == len(words) == 25 and set(words) <= set(range(512))
    vectors = [tuple(map(int, f'{x:09b}')) for x in words]
    sums = {tuple(map(sum, zip(*triple))) for triple in multisets(vectors, 3)}
    assert len(sums) == 2925
    # Three binary digits sum to at most three, so base four has no carry.
    codes = list(map(pack, words))
    old = {sum(t) for t in multisets(codes, 3)}
    assert len(old) == 2925
    pairs = [sum(t) for t in multisets(codes, 2)]
    for x in set(range(512)) - set(words):
        y = pack(x)
        extra = [y+p for p in pairs] + [2*y+c for c in codes] + [3*y]
        assert len(old.union(extra)) < len(old) + len(extra), x
    print("25 words, 2925 unique sums, 487 rejected extensions")


if __name__ == '__main__':
    check()
