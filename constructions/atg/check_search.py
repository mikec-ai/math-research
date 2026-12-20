"""Replay search results and the Lean terms they produce after building the library."""

import json
from pathlib import Path
import subprocess
import sys
import tempfile

from obstruct import search


def fixture(name):
    return json.loads(
        (Path(__file__).parent / "certificates" / f"{name}.json").read_text()
    )


def require(ok, message):
    if not ok:
        raise AssertionError(message)


def replay(scratch):
    cases = [
        ("edge", "rank", "rank"),
        ("edge", "auto", "cyclic"),
        ("four", "cyclic", "four-column"),
        ("composite", "rank", "rank"),
    ]
    expected = "'Generated.excludes' depends on axioms: [propext, Classical.choice, Quot.sound]"
    for name, method, wanted in cases:
        info, lean = search(fixture(name), method)
        require(lean and info["method"] == wanted, (name, info))
        if name == "composite":
            require(info["determinant"] == 2 and info["modulus"] == 4, info)
        if scratch:
            path = scratch / "Generated.lean"
            path.write_text(lean)
            checked = subprocess.run(
                [
                    "lean",
                    "+leanprover/lean4:v4.19.0",
                    "-DwarningAsError=true",
                    str(path),
                ],
                text=True,
                capture_output=True,
            )
            require(
                checked.returncode == 0 and checked.stdout.strip() == expected,
                checked.stdout + checked.stderr,
            )
            print(f"Generated {name}/{wanted}: {expected}")
    for name in ("edge", "binary"):
        data = fixture(name)
        data["terms"] = [
            [[x, x, y, y, 1] for x in range(data["size"]) for y in range(data["size"])]
        ]
        require(search(data)[1] is None, "identity was excluded")
    require(search(fixture("binary"))[1] is None, "excluded a genuine binary lift")
    require(
        search(fixture("four"), "rank")[1] is None,
        "rank should miss the binary example",
    )
    print(
        "Search controls passed for the identity, binary lift and inconclusive rank test."
    )


if __name__ == "__main__":
    if len(sys.argv) > 1:
        with tempfile.TemporaryDirectory(dir=sys.argv[1]) as folder:
            replay(Path(folder))
    else:
        replay(None)
