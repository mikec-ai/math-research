"""Offline handoff check. Run python3 -B tools/peer_review.py [--dir .superbee] [--json].

Report peer notes without incoming Superbee links from observations or sources.
Check Python and Lean filenames in checked attempts and their direct evidence
against this working tree. Look up full commit IDs locally with Git. These are
separate checks. Neither links nor file presence establish correctness, matching
revisions or successful replay.
"""

import argparse
from collections import defaultdict
import json
import os
from pathlib import Path
import re
import subprocess


ROOT = Path(__file__).resolve().parents[1]
CODE = re.compile(
    r"(?<![\w./-])(?:https://github\.com/mikec-ai/math-research/blob/[\w-]+/)?"
    r"((?:unique-sums/)?(?:(?:lean|tests)/)?[\w-]+\.(?:lean|py))(?![\w/-]|\.\w)"
)


def code_paths(text):
    """Expand the unique-sums shorthand used in replay commands and locators."""
    for name in CODE.findall(text):
        if name.startswith("unique-sums/"):
            yield name
            continue
        if "/" not in name and name != "verify.py":
            name = ("lean/" if name.endswith(".lean") else "tests/") + name
        yield "unique-sums/" + name


def revision_gaps(pins, root):
    """Only send literal commit hashes to Git. Never fetch a missing object."""
    ids = sorted({v for v in pins.values() if re.fullmatch(r"[0-9a-f]{40}", v)})
    status = {}
    if ids:
        try:
            result = subprocess.run(
                ["git", "--no-lazy-fetch", "cat-file", "--batch-check=%(objecttype)"],
                cwd=root, input="\n".join(ids) + "\n", text=True, capture_output=True, check=True)
        except (OSError, subprocess.CalledProcessError):
            pass  # No Git, older Git or a source archive. Report these pins as unchecked.
        else:
            for pin, line in zip(ids, result.stdout.splitlines(), strict=True):
                status[pin] = "commit" if line == "commit" else "commit unavailable locally"
    return [dict(attempt=a, revision=v, status=status.get(v, "unchecked"))
            for a, v in pins.items() if status.get(v) != "commit"]


def review(rows, edges, board, root=ROOT):
    docs = {d["id"]: d for d in rows}
    kinds = {i: d["type"].rsplit("/", 1)[-1] for i, d in docs.items()}
    notes = sorted(i for i, k in kinds.items() if k == "Note" and i.startswith("peer-notes/"))
    references = {i: set() for i in notes}
    observations, sources = defaultdict(set), defaultdict(set)
    for edge in edges:
        a, label, b = edge["from"], edge["text"], edge["to"]
        if b in references and kinds.get(a) in {"Research Observation", "Research Source"}:
            references[b].add(a)
        if label == "observed result" and kinds.get(b) == "Research Observation":
            observations[a].add(b)
        if label == "drawn from" and kinds.get(b) == "Research Source":
            sources[a].add(b)

    checked = sorted(i for i, k in kinds.items()
                     if k == "Proof Attempt" and docs[i]["outcome"] == "checked")
    missing = []
    for attempt in checked:
        evidence = {s for o in observations[attempt] for s in sources[o]}
        for record in sorted({attempt} | observations[attempt] | evidence):
            body = (board / (record + ".md")).read_text(encoding="utf-8")
            for path in sorted(set(code_paths(body))):
                if not (root / path).is_file():
                    missing.append(dict(attempt=attempt, revision=docs[attempt]["revision"],
                                        record=record, path=path))
    pins = {a: docs[a]["revision"] for a in checked}
    return dict(references={i: sorted(refs) for i, refs in references.items()},
                without_reference=[i for i in notes if not references[i]],
                checked_attempts=len(checked), missing_code=missing,
                revision_gaps=revision_gaps(pins, root))


def read_board(board):
    # tools/review.py projects away Notes and all links to them. Keep these links.
    def local(*args):
        command = ["superbee", *args, "--limit", "0", "--dir", str(board), "--json"]
        env = dict(os.environ, SUPERBEE_NO_AUTOPULL="1")
        return json.loads(subprocess.check_output(command, env=env, text=True))

    return review(local("list", "--fields", "outcome,revision")["docs"],
                  local("link", "list")["edges"], board)


def print_report(report):
    pending = report["without_reference"]
    print(f"{len(pending)} of {len(report['references'])} peer notes lack a link from "
          "an observation or source. Check for a result worth reviewing.")
    for note in pending:
        print(f"  {note}")
    print(f"{report['checked_attempts']} checked attempts. "
          f"{len(report['missing_code'])} code references absent from this working tree.")
    for gap in report["missing_code"]:
        print(f"  {gap['path']} in {gap['record']} ({gap['attempt']})")
    for gap in report["revision_gaps"]:
        print(f"  {gap['attempt']} at {gap['revision']} [{gap['status']}]")
    print("Links, files and commits alone cannot confirm a replay or a claim.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dir", type=Path, default=ROOT / ".superbee")
    parser.add_argument("--json", action="store_true")
    args = parser.parse_args()
    try:
        result = read_board(args.dir)
    except (OSError, subprocess.CalledProcessError, ValueError, KeyError) as error:
        parser.exit(1, f"Cannot read research board. {error}\n")
    if args.json:
        print(json.dumps(result, indent=2, ensure_ascii=False))
    else:
        print_report(result)
