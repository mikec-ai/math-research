"""Preview or add missing discovery notes to the current Superbee board. Never sync."""

import argparse
import json
from pathlib import Path
import re
import subprocess


def plan(data):
    docs = {}
    for lead in data["leads"]:
        key = lead["id"]
        if not re.fullmatch(r"[a-zA-Z0-9][a-zA-Z0-9._-]*", key):
            raise ValueError(key)
        name = "leads/" + key.lower().replace(".", "-").replace("_", "-")
        if name in docs:
            raise ValueError("Duplicate normalized ID " + name)
        title = " ".join(lead["title"].split())[:165]
        # Treat remote titles only as metadata. No imported Markdown bodies.
        body = (
            f"[{key}](https://lefttosolve.com/p/{key})\n\n"
            f"Discovery only. Catalog processed {data['processed_utc'][:10]}. "
            f"Screen matched {', '.join(lead['signals'])}. "
            "Verify the definition, literature and current status before selecting.\n\n"
            f"`python3 -B tools/lts.py --check {key} --brief`"
        )
        docs[name] = (title, body)
    return docs


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("snapshot", type=Path)
    parser.add_argument("--apply", action="store_true")
    args = parser.parse_args()
    docs = plan(json.loads(args.snapshot.read_text()))
    existing = json.loads(
        subprocess.check_output(
            ["superbee", "list", "--prefix", "leads/", "--limit", "0", "--json"]
        )
    )
    for row in existing["docs"]:
        if row["id"] in docs:
            key = docs[row["id"]][1].split("]")[0][1:]
            other = json.loads(
                subprocess.check_output(
                    ["superbee", "doc", "read", row["id"], "--json"]
                )
            )
            if f"https://lefttosolve.com/p/{key})" not in other["body"]:
                raise ValueError("Check existing ID " + row["id"])
            del docs[row["id"]]
    for name, (title, body) in docs.items():
        print(name, title, flush=True)
        if args.apply:
            subprocess.run(
                [
                    "superbee",
                    "doc",
                    "write",
                    name,
                    "--type",
                    "Note",
                    "--title",
                    title,
                    "--body",
                    body,
                    "--actor",
                    "process:catalog-screen",
                ],
                check=True,
                stdout=subprocess.DEVNULL,
            )
    print(len(docs), "created" if args.apply else "proposed")


if __name__ == "__main__":
    main()
