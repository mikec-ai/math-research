"""Search for modular obstructions for small four-leg tensors. Standard library only."""

import argparse
from fractions import Fraction as F
from itertools import combinations, product
import json
import subprocess
import tempfile
from pathlib import Path


def integer(x, low=0):
    if type(x) is not int or x < low:
        raise ValueError(f"expected an integer >= {low}")
    return x


def tensor(size, entries, integral=False):
    values = {}
    for a, b, c, d, value in entries:
        index = (a, b, c, d)
        if any(integer(i) >= size for i in index):
            raise ValueError(f"coordinate out of range {index}")
        if type(value) not in (int, str):
            raise ValueError("use integers or exact fraction strings")
        x = F(value)
        if integral and x.denominator != 1:
            raise ValueError("target must be integral")
        values[index] = values.get(index, F(0)) + x
    return {key: x for key, x in values.items() if x}


def identity(size):
    return {(i, i, j, j): F(1) for i, j in product(range(size), repeat=2)}


def factor(term, left, right):
    """Peel exact outer products off one sparse flattening by pivoting."""
    m = {
        (tuple(w[i] for i in left), tuple(w[i] for i in right)): v
        for w, v in term.items()
    }
    factors = []
    while m:
        i, j = min(m)
        a = {x: v for (x, y), v in m.items() if y == j}
        b = {y: v / m[i, j] for (x, y), v in m.items() if x == i}
        factors.append((a, b))
        for x, u in a.items():
            for y, v in b.items():
                value = m.get((x, y), 0) - u * v
                if value:
                    m[x, y] = value
                else:
                    m.pop((x, y), None)
    return factors


def split(terms, order):
    x, y, i, j = order
    result = []
    for term in terms:
        cuts = []
        for mask in product((True, False), repeat=2):
            left = [x] + [leg for leg, bit in zip((i, j), mask) if bit]
            right = [y] + [leg for leg, bit in zip((i, j), mask) if not bit]
            cuts.append([(mask, a, b) for a, b in factor(term, left, right)])
        result += min(cuts, key=len)
    return result


def determinant(mat):
    m = [list(map(F, row)) for row in mat]
    det = F(1)
    for i in range(len(m)):
        pivot = next((j for j in range(i, len(m)) if m[j][i]), None)
        if pivot is None:
            return 0
        if pivot != i:
            m[i], m[pivot] = m[pivot], m[i]
            det = -det
        det *= m[i][i]
        for j in range(i + 1, len(m)):
            c = m[j][i] / m[i][i]
            m[j] = [x - c * y for x, y in zip(m[j], m[i])]
    if det.denominator != 1:
        raise ArithmeticError("nonintegral target determinant")
    return int(det)


def common(source, m):
    """Look for a shared first factor of two images with a common second input."""
    for z in range(m):
        for p, q in combinations(range(m), 2):
            columns = {
                (x, b): tuple(source.get((a, x, b, z), 0) for a in range(m))
                for x in (p, q)
                for b in range(m)
            }
            u = next((c for c in columns.values() if any(c)), (1,) + (0,) * (m - 1))
            a = next(i for i, v in enumerate(u) if v)
            factors = {j: F(c[a], u[a]) for j, c in columns.items()}
            if all(tuple(v * factors[j] for v in u) == c for j, c in columns.items()):
                return z, p, q, u, factors
    return None


def relation(source):
    """On a binary input search all unordered sums of two distinct columns."""
    words = list(product(range(2), repeat=3))
    letters = list(product(words, repeat=2))

    def entry(a, b, c, e):
        value = 0
        for step in (0, 1):
            term = 1
            for j in range(3):
                r = (j + step) % 3
                term *= source.get((a[j], c[j], b[r], e[r]), 0)
            value += term
        return value

    columns = {v: tuple(entry(*x, *v) for x in letters) for v in letters}
    sums = {}
    for a, c in combinations(letters, 2):
        key = tuple(x + y for x, y in zip(columns[a], columns[c]))
        if key in sums:
            b, e = sums[key]
            if len({a, b, c, e}) == 4:
                return (a, b, c, e)
        else:
            sums[key] = (a, c)
    return None


def emit_relation(h, d, letters):
    cols = "\n".join(
        f"def {k} : (Fin 3 → Fin 2) × (Fin 3 → Fin 2) := ({vec(a)}, {vec(b)})"
        for k, (a, b) in zip("abce", letters)
    )
    return f"""import Limits

/- Four columns from a search on three replicas. -/
namespace Generated
open Detector
{table("H", [2] * 4, h)}
def K : Crossing (Fin 2) ℚ := Matrix.of fun i j => H i.1 j.1 i.2 j.2
{cols}

theorem excludes : ¬ lifts K {d} := by
  refine relation (by decide) (by decide) a b c e (by decide) (by decide) (by decide) ?_
  decide +kernel

#print axioms excludes
end Generated
"""


def search(data, method="auto"):
    m, d = integer(data["size"], 1), integer(data["modulus"], 2)
    terms = [tensor(m, t) for t in data["terms"]]
    source = tensor(m, [r for t in data["terms"] for r in t])
    if "target" in data:
        target = data["target"]
        n = integer(target["size"], 1)
        target = tensor(n, target["entries"], True)
    else:
        n, target = m, identity(m)
    inputs = {"source_size": m, "target_size": n, "modulus": d}
    if method != "rank" and n == m and target == identity(m):
        hit = common(source, m)
        if hit:
            z, p, q, u, factors = hit
            info = dict(
                inputs,
                status="obstructed",
                method="cyclic",
                fixed=z,
                pair=[p, q],
                scope="square rational maps and orbit closure",
            )
            return info, emit_cyclic(source, m, d, z, p, q, u, factors)
        if m == 2 and 2 % d:
            letters = relation(source)
            if letters:
                info = dict(
                    inputs,
                    status="obstructed",
                    method="four-column",
                    columns=letters,
                    scope="square rational maps and orbit closure",
                )
                return info, emit_relation(source, d, letters)
    if method != "cyclic":
        for keep in reversed(list(combinations(range(4), 2))):
            order = keep + tuple(i for i in range(4) if i not in keep)
            factors = split(terms, order)
            s = len(factors) + 1
            if s > n:
                continue
            h = {tuple(w[i] for i in order): v for w, v in source.items()}
            t = {tuple(w[i] for i in order): v for w, v in target.items()}
            for i, j in sorted({w[2:] for w in t}):
                block = [
                    [int(t.get((x, y, i, j), 0)) for y in range(n)] for x in range(n)
                ]
                for rows in combinations(range(n), s):
                    for cols in combinations(range(n), s):
                        minor = [[block[x][y] for y in cols] for x in rows]
                        det = determinant(minor)
                        if det % d:
                            info = dict(
                                inputs,
                                status="obstructed",
                                method="rank",
                                order=order,
                                fixed=[i, j],
                                terms=s - 1,
                                rows=rows,
                                columns=cols,
                                determinant=det,
                                scope="rational local maps, integral output slice",
                            )
                            return info, emit_rank(
                                h, m, n, d, factors, block, rows, cols, order, i, j
                            )
    return dict(inputs, status="inconclusive", method=method), None


def vec(xs):
    return "![" + ", ".join(map(str, xs)) + "]"


def table(name, sizes, values, result="ℚ"):
    # Preserve all source entries in the statement. Missing entries mean zero.
    names = "xyabct"[: len(sizes)]
    args = " ".join(f"({x} : Fin {n})" for x, n in zip(names, sizes))
    lines = [f"def {name} {args} : {result} :="]
    for key, v in sorted(values.items()):
        if v:
            test = " ∧ ".join(f"{x} = {i}" for x, i in zip(names, key))
            lines.append(f"  if {test} then ({v}) else")
    return "\n".join(lines + ["  0"])


def emit_cyclic(h, m, d, z, p, q, u, factors):
    return f"""import Limits

/- Generated from tensor entries in leg order a, a', b, b'. -/
namespace Generated
open Detector
{table("H", [m] * 4, h)}
def K : Crossing (Fin {m}) ℚ := Matrix.of fun i j => H i.1 j.1 i.2 j.2
def u : Fin {m} → ℚ := {vec(u)}
{table("f", [m, m], factors)}

theorem excludes : ¬ lifts K {d} := by
  apply no_common_lift K {z} {p} {q} (by decide) u f _ (by decide)
  decide +kernel

#print axioms excludes
end Generated
"""


def emit_rank(h, m, n, d, factors, block, rows, cols, order, i, j):
    k, s = len(factors), len(rows)
    masks = vec(vec(str(b).lower() for b in mask) for mask, _, _ in factors)
    sides = [{}, {}]
    for t, (mask, left, right) in enumerate(factors):
        for side, values in enumerate((left, right)):
            for key, v in values.items():
                bits = iter(key[1:])
                a, b = (next(bits) if bit != bool(side) else 0 for bit in mask)
                sides[side][t, key[0], a, b] = v
    t = {(x, y): v for x, r in enumerate(block) for y, v in enumerate(r)}
    if all(
        block[x][y] % d == int(ii == jj)
        for ii, x in enumerate(rows)
        for jj, y in enumerate(cols)
    ):
        proof = f"""  have eq : ((reduce {d} T).submatrix rows cols) = 1 := by
    ext x y
    revert x y
    decide +kernel
  rw [eq, Matrix.det_one]
  decide"""
    elif s <= 3:
        proof = (
            "  rw [Matrix.det_fin_"
            + ["zero", "one", "two", "three"][s]
            + "]\n  decide +kernel"
        )
    else:
        proof = "  rw [Matrix.det_apply]\n  decide +kernel"
    return f"""import Coordinates

/- Generated for source axes {order}, zero-based. The last two output
coordinates are fixed at ({i}, {j}). T is that entire target slice. -/
namespace Generated
open Contraction
{table("H", [m] * 4, h)}
{table("target", [n, n], t, "ℤ")}
def T : Matrix (Fin {n}) (Fin {n}) ℤ := Matrix.of target
def rows : Fin {s} → Fin {n} := {vec(rows)}
def cols : Fin {s} → Fin {n} := {vec(cols)}
def mask : Fin {k} → Fin 2 → Bool := {masks}
{table("f", [k, m, m, m], sides[0])}
{table("g", [k, m, m, m], sides[1])}

theorem excludes : coordImpossible H T {d} := by
  refine coord_certificate H mask f g ?_ T {d} rows cols (by decide) ?_
  · decide +kernel
  ·
{chr(10).join("  " + line for line in proof.splitlines())}

#print axioms excludes
end Generated
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("--method", choices=["auto", "rank", "cyclic"], default="auto")
    parser.add_argument(
        "--lean", type=Path, help="write a new Lean source file on a hit"
    )
    parser.add_argument(
        "--verify",
        type=Path,
        metavar="MATHLIB",
        help="compile the generated certificate against built Mathlib 4.19",
    )
    args = parser.parse_args()
    try:
        info, lean = search(json.loads(args.input.read_text()), args.method)
        if args.lean and lean:
            with args.lean.open("x") as f:
                f.write(lean)
            info["lean_source"] = str(args.lean)
        if lean:
            info["verification"] = "unverified"
        if args.verify and lean:
            with tempfile.TemporaryDirectory() as directory:
                src = Path(directory) / "Certificate.lean"
                src.write_text(lean)
                result = subprocess.run(
                    [
                        "bash",
                        str(Path(__file__).with_name("check-lifts.sh")),
                        str(args.verify),
                        str(src),
                    ],
                    capture_output=True,
                    text=True,
                )
                if result.returncode:
                    parser.error(
                        f"Lean verification failed\n{result.stdout[-1200:]}\n{result.stderr[-1200:]}"
                    )
                info["verification"] = "Lean 4.19.0, standard axioms"
    except (ValueError, KeyError, TypeError, OSError, ZeroDivisionError) as e:
        parser.error(str(e))
    print(json.dumps(info, sort_keys=True))


if __name__ == "__main__":
    main()
