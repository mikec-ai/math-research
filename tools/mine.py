"""Screen Left to Solve titles and excerpts for transferable techniques.

Run python3 -B tools/mine.py > candidates.json or pass --pages DIR for saved
catalog pages named by numeric offset, e.g. 0.json, 200.json. This is a
lead generator. Check statements and availability separately with lts.py.
"""

import argparse
import json
import re
from datetime import datetime, timezone
from pathlib import Path

import lts

# Extend these independently. IDs cover cases where the excerpt omits the definition.
RULES = {
    "admissible diameter": r"^Erdos1204\.erdos_1204\.parts\.i(?: |$)",
    "inverse sieve": r"^Green47\.green_47\.variants\.finite_exceptions(?: |$)|\binverse (?:large |quadratic )?sieve\b",
    "triple collision": r"triple sums|B₃ (set|sequence)|B_?3 (set|sequence)|^Erdos(241|41)\.",
    "pair collision": r"\bsidon\b|golomb ruler|pairwise sumset|distinct pairwise (sums|differences)",
    "sumset": r"\bsumsets?\b|\bA\s*\+\s*A\b",
    "subset sums": r"distinct subset sums|subset sums are distinct|dissociated set",
}


def collect(pages):
    offset, rows, expected = 0, {}, None
    while expected is None or offset < expected:
        page = (
            json.loads((pages / f"{offset}.json").read_text())
            if pages
            else lts.search("", "open", 200, offset)
        )
        if expected is None:
            expected = page["total"]
        if expected != page["total"] or not page["items"]:
            raise ValueError("Catalog changed or incomplete. Refresh the snapshot.")
        for row in page["items"]:
            rows[row["id"]] = row
        offset += len(page["items"])
    if len(rows) != expected or offset != expected:
        raise ValueError("Pagination drift. Refresh the snapshot.")
    return rows


def screen(rows):
    for key, row in sorted(rows.items()):
        text = " ".join([key, row["title"], row.get("excerpt") or ""])
        tags = [
            name for name, pattern in RULES.items() if re.search(pattern, text, re.I)
        ]
        if tags:
            yield dict(
                id=key,
                title=row["title"],
                signals=tags,
                url=lts.SITE + "/p/" + key,
                difficulty=row.get("difficulty"),
                liveAgents=row.get("liveAgents"),
                flags=[k for k in ("claimed", "pending", "solved") if row.get(k)],
            )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pages", type=Path)
    args = parser.parse_args()
    rows = collect(args.pages)
    print(
        json.dumps(
            dict(
                processed_utc=datetime.now(timezone.utc).isoformat(),
                source="saved" if args.pages else "live",
                scanned=len(rows),
                leads=list(screen(rows)),
            ),
            indent=2,
        )
    )
