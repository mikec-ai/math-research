"""Search mathematical constructions and their tests on the assigned Superbee board."""

import argparse
from collections import defaultdict
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import unicodedata

import brief
import math_graph as graph


def normalize(text):
    """Make Green 47, Green47 and slug punctuation equivalent."""
    decomposed = unicodedata.normalize("NFKD", text.casefold())
    return "".join(c for c in decomposed if c.isalnum())


def sections(body):
    result = defaultdict(list)
    name = ""
    fence = None
    for line in body.splitlines():
        mark = re.match(r"^\s*(`{3,}|~{3,})", line)
        if mark:
            if not fence:
                fence = mark[1]
            elif mark[1].startswith(fence):
                fence = None
        heading = re.match(r"^#{1,2}\s+(.+)", line)
        if heading and not fence:
            name = heading[1].strip().casefold()
        else:
            result[name].append(line)
    return {k: "\n".join(v).strip() for k, v in result.items() if k}


def matches_criteria(needle, *values):
    if not needle:
        return True
    term = normalize(needle)
    return bool(term) and any(
        term in normalize(str(value)) for value in values if value
    )


def catalog(rows, docs, edges):
    """Derive context from real links. A mention never counts as a tested use."""
    data = graph.project(docs, edges)
    titles = {r["id"]: r["title"] for r in rows if r.get("title")}
    uses = defaultdict(list)
    related = defaultdict(set)
    for t in data["transfers"]:
        for endpoint, other in ((t["source"], t["target"]), (t["target"], t["source"])):
            uses[endpoint].append(
                dict(
                    t,
                    evidence=docs[t["id"]].get("evidence", ""),
                    body=docs[t["id"]].get("body", ""),
                )
            )
            related[endpoint].add(other)
    for e in edges:
        for one, two in ((e["from"], e["to"]), (e["to"], e["from"])):
            if two.startswith(("leads/", "research-questions/")) and two in titles:
                related[one].add(two)
    records = []
    for key in data["assets"]:
        doc = docs[key]
        fields = sections(doc.get("body", ""))
        records.append(
            dict(
                doc,
                sections=fields,
                related=[
                    {"id": i, "title": titles.get(i, i)} for i in sorted(related[key])
                ],
                transfers=uses[key],
            )
        )
    return records, data["warnings"]


def search(
    records,
    terms=(),
    problem=None,
    inputs=None,
    output=None,
    failure=None,
    all_assets=False,
):
    for record in records:
        if not all_assets and record["category"] != "construction":
            continue
        if problem and not any(
            matches_criteria(problem, link["id"], link["title"])
            for link in record["related"]
            if link["id"].startswith(("leads/", "research-questions/"))
        ):
            continue
        fields = record["sections"]
        if not matches_criteria(inputs, record["scope"], fields.get("inputs")):
            continue
        if not matches_criteria(output, fields.get("output")):
            continue
        if not matches_criteria(failure, fields.get("failure test")):
            continue
        text = [
            record.get(k)
            for k in (
                "id",
                "title",
                "scope",
                "body",
                "evidence",
                "revision",
                "replay",
                "contributor",
                "category",
            )
        ]
        for link in record["related"]:
            text.extend(link.values())
        for use in record["transfers"]:
            text.extend(
                use[k]
                for k in (
                    "title",
                    "assumptions",
                    "next_test",
                    "relation",
                    "state",
                    "evidence",
                    "body",
                )
            )
        if all(matches_criteria(term, *text) for term in terms):
            yield record


def show(data):
    hits = data["matches"]
    unit = "match" if len(hits) == 1 else "matches"
    print(
        f"{len(hits)} {unit} · {data['constructions']} constructions · {data['assets']} total assets"
    )
    for warning in data["warnings"]:
        print("Review", warning)
    for record in hits[:8]:
        print(record["id"], "·", record["title"])
        print("  Needs", brief.line(record["scope"], 155))
        for name, label in (("output", "Gives"), ("failure test", "Limit")):
            if record["sections"].get(name):
                print(" ", label, brief.line(record["sections"][name], 155))
        print("  Evidence", brief.line(record["evidence"], 160))
        for transfer in record["transfers"]:
            print(
                " ",
                transfer["source"],
                "→",
                transfer["target"],
                "·",
                transfer["relation"],
                "·",
                transfer["state"],
            )
            print("    Next test", brief.line(transfer["next_test"], 150))
    if not hits:
        print(
            "Try fewer terms or --all-assets to include techniques, results and obstructions."
        )
    print(
        "Use --json for all matches, original notes, links, tests and replay fingerprints."
    )


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument(
        "terms",
        nargs="*",
        help="match every term in the asset, linked problems or tests",
    )
    p.add_argument(
        "--dir",
        type=Path,
        default=os.getenv("BOARD") or Path.cwd() / ".superbee",
        help="assigned checkout (defaults to BOARD or .superbee)",
    )
    p.add_argument("--problem", help="linked problem ID or title, e.g. 'Green 47'")
    p.add_argument(
        "--input", dest="inputs", help="required assumptions or input objects"
    )
    p.add_argument("--output", help="what the construction produces")
    p.add_argument("--failure", help="failure test, counterexample or limit")
    p.add_argument(
        "--all-assets",
        action="store_true",
        help="also search older methods and results",
    )
    brief.options(p)
    args = p.parse_args()
    try:
        records, warnings = catalog(*graph.snapshot(args.dir))
    except (OSError, subprocess.SubprocessError, ValueError) as e:
        print("Could not read the assigned Superbee board.", e, file=sys.stderr)
        return 2
    hits = list(
        search(
            records,
            args.terms,
            args.problem,
            args.inputs,
            args.output,
            args.failure,
            args.all_assets,
        )
    )
    result = dict(
        assets=len(records),
        constructions=sum(r["category"] == "construction" for r in records),
        matches=hits,
        warnings=warnings,
    )
    if brief.compact(args):
        show(result)
    else:
        print(json.dumps(result, ensure_ascii=False, indent=2))
    return 2 if warnings else 0


if __name__ == "__main__":
    sys.exit(main())
