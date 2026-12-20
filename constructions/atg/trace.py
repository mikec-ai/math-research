"""Explain the dependencies of a named derivation. This is a map, not a verifier."""

import argparse
import json
from dataclasses import dataclass, asdict


@dataclass(frozen=True)
class Step:
    status: str
    claim: str
    source: str
    needs: tuple[str, ...] = ()


RULES = {
    "split": Step(
        "Lean",
        "After product contraction, each separated term has rank at most one.",
        "Contraction.lean / Coordinates.lean",
    ),
    "first-letter": Step(
        "Lean",
        "Pull a first covector back to a single letter. The remaining support has a row and column cover.",
        "FirstLetter.lean / PowerMaps.lean",
    ),
    "primitive": Step(
        "Lean",
        "Scale the rational covector to a primitive vector. A coordinate survives modulo a prime divisor.",
        "Primitive.lean",
    ),
    "auxiliary": Step(
        "Lean",
        "A zero block persists with any auxiliary tensor under grouped rational maps.",
        "Auxiliary.lean",
        ("first-letter", "primitive"),
    ),
    "sharp-auxiliary": Step(
        "Lean",
        "With W3 and an arbitrary r-letter tensor the largest square size over all choices is 2r modulo two.",
        "SharpAux.lean",
        ("auxiliary",),
    ),
    "auxiliary-closure": Step(
        "derived",
        "A matrix of homogeneous forms rules out larger rectangular outputs even in the closure.",
        "LIFTS.md",
        ("auxiliary",),
    ),
    "replicas": Step(
        "Lean",
        "A polynomial built from replica permutations preserves singularity under maps and closure.",
        "Detector.lean / Closure.lean",
    ),
    "divisibility": Step(
        "Lean",
        "A singular integral matrix congruent to a scalar identity forces divisibility of that scalar.",
        "Divisor.lean",
    ),
    "powers": Step(
        "Lean",
        "All positive powers admit a full-size lift precisely for binary letters modulo two.",
        "Classification.lean / LIFTS.md",
        ("replicas", "divisibility"),
    ),
    "weighted": Step(
        "derived",
        "Classify arbitrary coefficients on three pairings for sizes at least three.",
        "WEIGHTED.md / Weighted.lean",
        ("replicas", "divisibility"),
    ),
    "activation": Step(
        "Lean",
        "Two copies admit an actual rational lift modulo four while one cannot.",
        "Single.lean / Activation.lean",
    ),
    "saturation": Step(
        "Lean",
        "Equality in the two-output rank bound forces disjoint supports.",
        "Saturation.lean",
    ),
    "cz": Step(
        "Lean",
        "Three exact CZ copies yield maximum product 16 only at (4,4).",
        "Three.lean / CZ.md",
        ("saturation",),
    ),
    "cz-powers": Step(
        "derived",
        "From three copies onward the product is at most a quarter of the squared alphabet.",
        "POWERS.md",
        ("cz",),
    ),
    "join": Step(
        "Lean",
        "The two complementary products select fixed total degree with a removable phase.",
        "Join.lean",
    ),
    "excitation": Step(
        "derived",
        "The fixed-total-degree tensor costs width times log alphabet for every planar preflat.",
        "EXCITATION.md",
        ("preflat", "width", "join"),
    ),
    "projection": Step(
        "derived",
        "Taking the largest projected price preserves the sum bound but can violate the product law.",
        "PROJECTION.md",
        ("flat-exists",),
    ),
    "preflat": Step(
        "definition", "Restriction, product, grouping, zero and wire rules.", "Eto 3.2"
    ),
    "copy": Step(
        "reproduced",
        "Transfer a common basis label to the interior of its segment for free.",
        "SQUARE.md / Copy.lean",
        ("preflat",),
    ),
    "mask": Step(
        "derived",
        "At a crossing, reweight or delete existing label pairs with no increase.",
        "SQUARE.md",
        ("copy",),
    ),
    "square": Step(
        "reproduced",
        "Full r by c diagonal support costs 2 log r + 2 log c.",
        "Eto 7.8 / SQUARE.md",
        ("mask",),
    ),
    "sum": Step(
        "extra assumption",
        "The sum law lets a flat bound ordinary sums by the spectral direct sum.",
        "Eto 3.5",
        ("preflat",),
    ),
    "width": Step(
        "cited",
        "The price coefficient of a shared square label is 2 sqrt(2).",
        "Eto 3.4",
        ("preflat",),
    ),
    "flat-bound": Step(
        "derived",
        "Rectangle covers give a strict upper bound at the missing corner for flats.",
        "SQUARE.md",
        ("square", "width", "sum"),
    ),
    "seven": Step(
        "derived",
        "Seven rectangles in three copies force the preflat price below four bits.",
        "SQUARE.md / Seven.lean",
        ("mask", "width"),
    ),
    "packing": Step(
        "derived",
        "Private row and column labels force a preflat lower bound above 3.17478 bits.",
        "SQUARE.md / rectangles.py",
        ("mask", "width"),
    ),
    "quantum": Step(
        "cited",
        "The singleton-weight quantum functional is a spectral point.",
        "CVZ 3.31",
    ),
    "bands": Step(
        "derived",
        "Two offset cuts detect variation of active row and column degrees.",
        "SQUARE.md",
        ("preflat", "quantum"),
    ),
    "offset": Step(
        "Lean",
        "Compute the mixed offset length and its integral over one octant.",
        "Angular.lean",
    ),
    "square-test": Step(
        "derived",
        "Both measurements saturate on the entire mod-two class in Eto 7.13.",
        "SQUARE.md / Eto C.15",
        ("bands",),
    ),
    "corner": Step(
        "derived",
        "The missing corner admits two different preflat values.",
        "SQUARE.md / Gap.lean",
        ("bands", "offset"),
    ),
    "orbit": Step(
        "Lean",
        "A product slice has rank at most two. Sizes at least three are excluded, and two is attained.",
        "Orbit.lean / ORBIT.md / Eto C.16",
    ),
    "move": Step(
        "derived",
        "A leg can move along a wire at its alphabet cost.",
        "Eto §7.2 T4 / CONTROL.md",
        ("preflat",),
    ),
    "reach": Step(
        "Lean",
        "The distant-endpoint scalar penalty goes to zero.",
        "Reach.lean",
    ),
    "controlled": Step(
        "derived",
        "One repeated diagonal with invertible blocks has the full price.",
        "CONTROL.md",
        ("move", "copy", "reach"),
    ),
    "swap": Step(
        "derived",
        "Two-copy traces obstruct full-format degeneration of powers of the binary witness.",
        "CONTROL.md / crossing.py",
    ),
    "line-lower": Step(
        "derived",
        "Directional averaging and superadditivity force the lower price for line mixtures.",
        "LINES.md",
        ("move", "copy"),
    ),
    "flat-exists": Step(
        "cited", "A plane flat exists over the rationals.", "OpenAI EUC 1.1"
    ),
    "line-range": Step(
        "derived",
        "Projection of a flat and Crofton attain the endpoints for line mixtures.",
        "LINES.md / line_prices.py",
        ("line-lower", "flat-exists", "sum"),
    ),
    "line-test": Step(
        "derived",
        "Two full adjacent ranks force the full square price for line mixtures.",
        "LINES.md",
        ("move",),
    ),
    "conditional-labels": Step(
        "derived",
        "Sharing a label conditioned on a neighboring letter yields an entropy lower bound.",
        "BARRIER.md / Eto A.3 with spectator indices",
        ("mask", "width"),
    ),
    "cover-barrier": Step(
        "derived",
        "Even fractional rectangle covers cannot meet the proposed entropy expression.",
        "BARRIER.md / cover_dual.py",
        ("conditional-labels", "sum", "square"),
    ),
    "fibers": Step(
        "Lean",
        "A constant fiber size plus a singleton implies injectivity.",
        "Fibers.lean",
    ),
    "sidon": Step(
        "derived",
        "For unordered pairs with doubles, agreement of the two witnesses detects binary Sidon.",
        "GREEN31.md",
        ("bands", "fibers"),
    ),
    "deletion": Step(
        "derived",
        "A sufficiently small scaled degree deficit gives a large Sidon subset.",
        "GREEN31.md / Gap.lean",
        ("fibers",),
    ),
    "large-family": Step(
        "missing",
        "At every large n, size with fixed slack above 2^(.51 n) and deficit o(1/m).",
        "GREEN31.md",
    ),
    "green31": Step(
        "conditional",
        "This particular deletion route would deliver the required size.",
        "GREEN31.md",
        ("deletion", "large-family"),
    ),
    "local": Step(
        "cited",
        "Local contraction, scalar and direct sum rules for the supplied functionals.",
        "OpenAI Adelic comparison A.1",
    ),
    "product": Step(
        "cited",
        "Weighted local comparison for the same global tensor, field and functional.",
        "OpenAI Adelic comparison A.1",
    ),
    "height": Step(
        "derived",
        "Expected local gaps sum to at most lambda times the height.",
        "README.md",
        ("local", "product"),
    ),
    "smith": Step(
        "reproduced",
        "Two-site finite-place value from the nonzero Smith factors.",
        "MATRIX.md",
        ("local",),
    ),
    "determinant": Step(
        "derived",
        "Optimized unnormalized loss equals log of maximal-minor gcd divided by rank.",
        "MATRIX.md",
        ("smith",),
    ),
    "sieve": Step(
        "reproduced",
        "Vandermonde recovers larger-sieve pair counting.",
        "MATRIX.md",
        ("determinant",),
    ),
    "central-step": Step(
        "Lean",
        "A large common modulus and bounded lifts force equal fractions.",
        "Center.lean",
    ),
    "tuples": Step(
        "external claim",
        "The analytic transfers and moments produce the required good tuples.",
        "Everglaise §§2–10",
    ),
    "coverage": Step(
        "external claim",
        "The centre and square class give O(1/c) exceptions.",
        "Everglaise §§10–12",
        ("central-step", "tuples"),
    ),
    "zero-free": Step(
        "cited",
        "Zero-free region Re(s) > 7/8 for primitive quadratic characters.",
        "OpenAI September 30",
    ),
    "bounded": Step(
        "external claim",
        "At the relevant density at most 100 exceptions persist.",
        "Everglaise §13",
        ("coverage", "zero-free"),
    ),
    "faltings": Step(
        "cited",
        "Six covered points restrict the shift to a finite list by genus-two finiteness.",
        "Everglaise p.36",
    ),
    "green47": Step(
        "conditional",
        "One polynomial covers the infinite set up to finite exceptions.",
        "MATRIX.md",
        ("bounded", "faltings"),
    ),
}


def trace(target, excluded=()):
    order = {}
    active = set()

    def visit(key):
        if key in active:
            raise ValueError(f"Cycle at {key}")
        if key not in order:
            active.add(key)
            step = RULES[key]
            if key not in excluded:
                for child in step.needs:
                    visit(child)
            active.remove(key)
            order[key] = step

    visit(target)
    return order


def check():
    for key in RULES:
        trace(key)
    for target, present, absent in [
        ("powers", "replicas", "preflat"),
        ("auxiliary", "primitive", "replicas"),
        ("sharp-auxiliary", "first-letter", "replicas"),
        ("activation", "activation", "replicas"),
        ("cz-powers", "saturation", "preflat"),
        ("excitation", "join", "sum"),
        ("projection", "flat-exists", "primitive"),
        ("square", "copy", "sum"),
        ("flat-bound", "sum", "quantum"),
        ("flat-bound", "square", "bands"),
        ("seven", "mask", "sum"),
        ("packing", "width", "sum"),
        ("corner", "offset", "sum"),
        ("cover-barrier", "conditional-labels", "quantum"),
        ("conditional-labels", "width", "sum"),
        ("orbit", "orbit", "preflat"),
        ("controlled", "reach", "sum"),
        ("controlled", "copy", "width"),
        ("line-range", "flat-exists", "quantum"),
        ("line-test", "move", "sum"),
        ("square-test", "quantum", "mask"),
        ("corner", "quantum", "sum"),
        ("sidon", "fibers", "product"),
        ("green31", "large-family", "quantum"),
        ("sieve", "local", "product"),
        ("height", "product", "preflat"),
        ("green47", "zero-free", "determinant"),
    ]:
        if present not in trace(target) or absent in trace(target):
            raise ValueError(target)
    print(f"{len(RULES)} steps. Dependency checks passed.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", choices=sorted(RULES), nargs="?")
    parser.add_argument("--without", choices=sorted(RULES), action="append", default=[])
    parser.add_argument("--json", action="store_true")
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    if args.check:
        check()
        return
    if args.without and not args.target:
        parser.error("--without requires a target")
    seen = trace(args.target, args.without) if args.target else RULES
    missing = sorted(set(seen).intersection(args.without))
    if args.json:
        print(
            json.dumps(
                {
                    "steps": {k: asdict(v) for k, v in seen.items()},
                    "excluded_dependencies": missing,
                },
                indent=2,
            )
        )
    else:
        for name, step in seen.items():
            print(f"{name} [{step.status}] {step.claim} ({step.source})")
        if missing:
            print(
                "This derivation requires the excluded step(s): " + ", ".join(missing)
            )
    if missing:
        raise SystemExit(2)


if __name__ == "__main__":
    main()
