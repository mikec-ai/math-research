# Peer review before handoff

With Superbee installed, run these commands in the repository root. The report reads the local board with automatic pulls disabled. Leave synchronization to the board owner.

```sh
python3 -B tools/peer_review.py
python3 -B tools/peer_review.py --json
python3 -B -m unittest discover -s tests
```

* **Peer notes.** Read the notes listed under `without_reference` and look for a concrete result, correction or unresolved question. A discussion between peers can be valuable even when there is no observation to record. The JSON field `references` lists incoming Superbee links from research observations and sources. A link can concern one line of a note. Check its scope before relying on any other claim.
* **Code.** For checked attempts the report scans the attempt, its observed results and their direct sources for Python and Lean filenames in the conventions of `unique-sums`. It checks the current working tree. It separately looks up full SHA-1 attempt revisions in local Git, disabling lazy fetches. An unchecked revision may require a newer Git or a full commit ID. When a file or commit is absent, obtain a reproducible copy before reporting a local replay.
* **Review.** Run [the evidence report](review.py) for missing links and shared sources. Both tools treat quoted replay commands as text. Mathematical verification remains a separate step.

## Why the width belongs in the record

The nine-letter [cyclic control](../unique-sums/tests/sidon_control.py) at prime 7 has span 292 in an interval of width 343. On nonzero shifts through one quarter of the width, weight each shift equally and set the excess to zero outside the difference set. The same input gives two different means. Run from the repository root.

```sh
python3 -B - <<'PY'
from collections import Counter
from fractions import Fraction
from itertools import product
import sys
sys.path.insert(0, "unique-sums/tests")
from sidon_control import sample

B = sample(7, 13, 14, 0)
D = {x-y for x in B for y in B if x != y}
Q = Counter(a+b-c-d for a,b,c,d in product(B, repeat=4))
def mean(width):
    L = width // 4
    return Fraction(sum(Q[t] - (4*len(B)-4) for t in D if abs(t) <= L), 2*L)
assert mean(max(B)-min(B)) == Fraction(37, 73)
assert mean(7**3) == Fraction(47, 85)
PY
```

Record the generator arguments, width, weights and denominator alongside a numerical observation. Both calculations are finite checks.
