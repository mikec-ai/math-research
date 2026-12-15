"""Optional regeneration. The standard-library verifier trusts no generator output."""

from pathlib import Path
import gzip
import json
import sympy as S
from runge import cutoff, s, z


def dump(p):
    return [
        [i, j, int(S.numer(v)), int(S.denom(v))]
        for (i, j), v in S.Poly(p, s, z).terms()
        if v
    ]


for d in [7, 3, 4, 5, 6, 8]:
    rows = []
    for a in range(2, d):
        for c in range(1, min(a, d - a + 1)):
            N, D, e, L, b, h, A, B, r = cutoff(d, a, c, certificate=True)
            print(d, a, c, D, r, flush=True)
            rows.append([a, c, N, e, *map(dump, [L, b, h, A, B])])
    data = json.dumps(rows, separators=(",", ":")).encode()
    Path(__file__).with_name("span%d.json.gz" % d).write_bytes(
        gzip.compress(data, mtime=0)
    )
