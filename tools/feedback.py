"""Read reviewed contributions from Superbee. No model calls or board writes."""
import json
import os
from pathlib import Path
import subprocess
from collections import defaultdict
from review import read_board, OBS

ROOT = Path(__file__).resolve().parents[1]
PREFIX = "agent-review/v1 "


def lessons(docs, edges, attempt=None):
    links = defaultdict(set)
    for src, label, dst in edges:
        links[src, label].add(dst)
    replaced = {dst for _, label, dst in edges if label == "supersedes observation"}
    selected = links[attempt, "tests claim"] if attempt else set()
    for src, label, obs in sorted(edges):
        if label != "observed result" or obs in replaced or docs[obs]["type"] != OBS:
            continue
        if attempt and not selected.intersection(links[src, "tests claim"]):
            continue
        note = docs[obs].get("method_note", "")
        if not note.startswith(PREFIX):
            continue
        sources = sorted(links[obs, "drawn from"])
        if not sources:
            raise ValueError(f"{obs} lacks a source")
        data = json.loads(note[len(PREFIX):])
        keys = ("model", "role", "contribution", "lesson", "reviewer")
        if not all(isinstance(data.get(k), str) and data[k].strip() for k in keys):
            raise ValueError(f"Incomplete review in {obs}")
        yield dict(attempt=src, observation=obs, sources=sources,
                   **{key: data[key] for key in keys})


def report(attempt=None):
    directory = ROOT / ".superbee"
    docs, edges = read_board(directory)
    def cli(*args):
        return json.loads(subprocess.check_output(
            ["superbee", *args, "--dir", str(directory), "--json"],
            env=dict(os.environ, SUPERBEE_NO_AUTOPULL="1"), text=True))
    for row in cli("list", "--limit", "0", "--fields", "method_note")["docs"]:
        if row["id"] in docs and row.get("method_note", "").startswith(PREFIX):
            docs[row["id"]]["method_note"] = cli("doc", "read", row["id"])["method_note"]
    return list(lessons(docs, edges, attempt))


if __name__ == "__main__":
    print(json.dumps(report(), indent=2, ensure_ascii=False))
