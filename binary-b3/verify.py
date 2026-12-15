"""A binary B3 construction. Feasibility only. No claim of priority or optimality."""
from itertools import combinations_with_replacement
from math import comb

words = """
000011101
000101010
001000001
001010110
001100111
010010001
010010010
010011111
011000100
011001101
011101001
011110010
100000100
100100001
100111100
101000111
101001010
101010001
101011100
110001011
110101111
111011000
111100100
111111111
""".split()
if len(words) != 24 or len(set(words)) != 24 or not all(len(w)==9 and set(w)<={'0','1'} for w in words):
    raise ValueError("Malformed witness")
seen = {}
for triple in combinations_with_replacement(words, 3):
    key = tuple(sum(map(int, column)) for column in zip(*triple))
    if key in seen:
        raise ValueError((seen[key], triple))
    seen[key] = triple
if len(seen) != comb(26, 3):
    raise ValueError(len(seen))
print("24 distinct nine-bit words, 2600 distinct unordered triple sums with repeats.")

# Base-four digits add without carries. Test every one-word extension.
values = {int(w, 4) for w in words}
sums = {sum(t) for t in combinations_with_replacement(values, 3)}
if len(sums) != comb(26, 3):
    raise ValueError("Base-four check failed")


def extends(x):
    fresh = set()
    for a, b in combinations_with_replacement(values | {x}, 2):
        total = x + a + b
        if total in sums or total in fresh:
            return False
        fresh.add(total)
    return True


cube = {int(format(i, "09b"), 4) for i in range(512)}
extensions = sorted(x for x in cube - values if extends(x))
print("Single-word extensions among 488 candidates:", len(extensions))
if extensions:
    raise ValueError(extensions)
