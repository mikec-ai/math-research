"""Independent cut reviewer’s implementation, adapted for replay.

Python 3.10+ and NumPy. Resolve all angular breakpoints and evaluate actual
flattenings and reduced density matrices. The original formula and quadrature
from audit.py are comparison targets only. This is a floating-point check.
"""

import collections as co
import itertools
import math as m

import numpy as np

import audit

if not __debug__:
    raise RuntimeError("Run the referee check without -O")

# Integrate both a single cut and two cuts via exact antiderivatives on the
# cells of the arrangements a*cos(theta)+b*sin(theta)-h for h in {0,1}.
sites = [(1, 0), (-1, 0), (0, 1), (0, -1)]


def regions(n, rotating=False):
    # Eto B.3 uses t and 2t for positive offsets. Integrate the gap only there.
    def plane(a, b, h):
        if rotating:
            return a / (h + 1), b / (h + 1), 0
        return a, b, -h

    planes = [plane(a, b, h) for (a, b), h in itertools.product(sites, range(n))]
    if rotating:
        planes.append((0, 0, 0))
    angles = {0.0, m.tau}
    for x, y in itertools.combinations(planes, 2):
        a, b, c = [u - v for u, v in zip(x, y)]
        length = m.hypot(a, b)
        if length and abs(c) <= length:
            alpha = m.atan2(b, a)
            delta = m.acos(-c / length)
            for s in [-1, 1]:
                angles.add((alpha + s * delta) % m.tau)
    ans = co.defaultdict(float)
    for u, v in itertools.pairwise(sorted(angles)):
        if v - u < 1e-12:
            continue
        g = (u + v) / 2

        def eval_at(p):
            a, b, c = p
            return a * m.cos(g) + b * m.sin(g) + c

        def primitive(p):
            a, b, c = p
            return a * (m.sin(v) - m.sin(u)) - b * (m.cos(v) - m.cos(u)) + c * (v - u)

        for x, y in itertools.pairwise(sorted(planes, key=eval_at)):
            assert eval_at(y) - eval_at(x) > 1e-12
            integral = primitive(y) - primitive(x)
            assert integral > 0
            threshold = (eval_at(y) + eval_at(x)) / 2
            if rotating and threshold <= 0:
                continue
            groups = tuple(
                sum(eval_at(plane(a, b, k)) > threshold for k in range(n))
                for a, b in sites
            )
            ans[groups] += integral / 4
    return ans


def grouped(T, g, n):
    indices = [[i for i, p in enumerate(g) if p == j] for j in range(n + 1)]
    dims = [m.prod(T.shape[i] for i in L) for L in indices]
    return T.transpose(sum(indices, [])).reshape(dims)


def entropy(t, j):
    mat = np.moveaxis(t, j, 0).reshape(t.shape[j], -1)
    e = np.linalg.eigvalsh((mat @ mat.T) / np.vdot(t, t))
    return -sum(z * m.log(z) for z in e if z > 1e-14)


def rank(t, j):
    mat = np.moveaxis(t, j, 0).reshape(t.shape[j], -1)
    return np.linalg.matrix_rank(mat)


def quantum(t, g):
    if min(g.count(i) for i in range(3)) == 0:
        return 0.5 * (m.log(rank(t, 0)) + m.log(rank(t, 2)))
    if g.count(2) == 1 and g.count(0) == 2:
        t = t.transpose(2, 1, 0)
    t = t.copy()
    if g.count(1) == 2:
        # Both outer axes are singleton; explicitly normalize slices.
        for v in t:
            if np.linalg.norm(v) > 0:
                v /= np.linalg.norm(v)
        cap = m.log(rank(t, 2))
    else:
        # Find the M|R Schmidt ranks per L letter, then scale each R letter.
        d = [np.linalg.matrix_rank(v) for v in t]
        assert sum(d) == rank(t, 2)
        cap = m.log(sum(m.sqrt(x) for x in d))
        for k in range(t.shape[-1]):
            v = t[:, :, k]
            nonzero = np.flatnonzero(v.any(axis=1))
            if len(nonzero) == 0:
                continue
            (i,) = nonzero
            v *= d[i] ** (-0.25) / np.linalg.norm(v)
    got = 0.5 * (entropy(t, 0) + entropy(t, 2))
    assert abs(got - cap) < 1e-12, (g, cap, got)
    return got


A, B, ROT = regions(1), regions(2), regions(2, rotating=True)
assert (len(A), len(B)) == (12, 40)


def check(T, quadrature):
    S = [(i, j) for i, _, j, _ in zip(*T.nonzero())]
    deg, col = [list(co.Counter(ds).values()) for ds in zip(*S)]
    x, y = audit.formula(deg, col)
    cr = sum(
        weight * m.log(np.linalg.matrix_rank(grouped(T, g, 1)))
        for g, weight in A.items()
    )
    q = sum(weight * quantum(grouped(T, g, 2), g) for g, weight in B.items())
    assert max(abs(x - cr), abs(y - q)) < 1e-12
    assert (cr - q > 1e-9) == (len(set(deg)) > 1 or len(set(col)) > 1)
    # Additional check of the relationship to the earlier construction.
    difference = 0.0
    for g, weight in ROT.items():
        t = grouped(T, g, 2)
        mean = (m.log(rank(t, 0)) + m.log(rank(t, 2))) / 2
        difference += weight * (mean - quantum(t, g))
    expected = (1 + m.sqrt(2) - m.sqrt(5)) / 2 * (audit.gap(deg) + audit.gap(col))
    assert abs(difference - expected) < 1e-12
    if quadrature:
        i, j = audit.integrate(S, steps=8192)
        assert max(abs(i - cr), abs(j - q)) < 4e-7
    return abs(x - cr), abs(y - q), abs(difference - expected)


def cases():
    for r, c in [(3, 3), (2, 4), (4, 2)]:
        for mask in range(1, 2 ** (r * c)):
            T = np.zeros((r, r, c, c))
            for k in range(r * c):
                if mask & (1 << k):
                    i, j = divmod(k, c)
                    T[i, i, j, j] = (-1) ** k * (k + 3) / (k + 2)
            yield check(T, mask % 37 == 1)


if __name__ == "__main__":
    print("groupings", len(A), len(B))
    errors = np.array(list(cases()))
    assert len(errors) == 1021
    print("total cases", len(errors), "max errors (Cr, B, rot gap)", errors.max(axis=0))
