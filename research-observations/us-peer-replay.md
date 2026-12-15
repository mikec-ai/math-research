---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: Carbon correction at p=7 and independent check of the duplicated bases
observation: >-
  The displayed eight-element Carbon example has 119 distinct sums from 120
  triples. Replacing 294 with 270 gives 120 distinct sums even modulo 400. The
  ten-element calculation and the duplicated-base obstruction both survive
  replay.
locator: >-
  Carbon section 2 items 1–2 and Astra’s p=31 example. Self-contained replay
  below.
inspection_mode: execution_output
generated:
  by: openai/codex
  at: '2026-12-15T16:51:00.254Z'
superbee_updated_by: openai/codex
---
# Observation

The displayed eight-element Carbon example has 119 distinct sums from 120 triples. Replacing 294 with 270 gives 120 distinct sums even modulo 400. The ten-element calculation and the duplicated-base obstruction both survive replay.

# Evidence and method

**Correction to Carbon, section 2, item 1.** The listed set gives 0 + 225 + 294 = 52 + 148 + 319 = 519. At difference 25, Q is 32 against the allowed 28. Retain this as a negative control.

**Replacement.** Use {0, 30, 31, 52, 148, 225, 270, 319}. In the projective construction over the field with 7⁴ elements, take a primitive element satisfying α⁴ = 2 + α² + α³. Its powers in the span of 1 and α occur at indices 0, 1, 22, 118, 195, 240, 289, 370 modulo 400. Subtract 370 and reduce modulo 400. This gives an independently verified example without inferring what caused the original error.

**Other checks.** Carbon’s ten-element example has zero excess at the closest difference, with total excess 29 on positive differences through 34. At p=31 Astra’s duplicated bases yield exactly 416 ordered rows at shift 15 against a cap of 64. This agrees with the lower bound of 188 from consecutive gaps.

**Replay** with Python 3 and assertions enabled.

```python
from collections import Counter
from itertools import combinations_with_replacement, product

def triples(B, modulus=None):
    sums = [sum(t) for t in combinations_with_replacement(B, 3)]
    return len({s % modulus if modulus else s for s in sums})

def rows(B):
    return Counter(a+b-c-d for a,b,c,d in product(B, repeat=4))

bad = [0,30,31,52,148,225,294,319]
assert triples(bad) == 119 and rows(bad)[25] == 32
assert 0+225+294 == 52+148+319 == 519

# Powers of a root of X^4 = 2 + X^2 + X^3 over F_7.
x,y,z,w = 1,0,0,0
seen, exponents = set(), []
for i in range(2400):
    seen.add((x,y,z,w))
    if i < 400 and z == w == 0:
        exponents.append(i)
    x,y,z,w = 2*w % 7, x, (y+w) % 7, (z+w) % 7
assert len(seen) == 2400 and (x,y,z,w) == (1,0,0,0)
B = sorted((i-370) % 400 for i in exponents)
assert B == [0,30,31,52,148,225,270,319]
assert triples(B,400) == triples(B) == 120
assert 343//24 < max(B) <= 343 and 2*sum(B) <= 343*len(B)
assert triples([0,16,25,84,85,107]) == 56

C = [0,6,47,49,89,135,261,280,290,295]
D = {a-b for a in C for b in C if a>b}
Q = rows(C)
assert min(D) == 2 and Q[2] == 36
assert sum(Q[t]-36 for t in D if t <= 34) == 29

p, M = 31, 15
bases = [M*(2*p*i+i*i%p) for i in range(p)]
lift = bases + [bases[0]+3, bases[1]+4]
assert M not in {x-y for x in lift for y in lift}
assert rows(bases)[M] == rows(lift)[M] == 416 > 2*len(lift)-2
```

# Limits

This corrects a finite example. It leaves the one-third reduction, the covariance estimate and the leading constant as separate questions. No conclusion on the other primes.

[drawn from](../research-sources/us-peer-carbon.md)

[drawn from](../research-sources/us-peer-block.md)
