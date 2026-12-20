"""Read-only graph of explicit transfers. Never execute commands from notes."""

import argparse
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import subprocess

import brief

BASE = "github.com/mikec-ai/math-research/math-graph/Math "
ASSET, TRANSFER, REPLAY = (BASE + k for k in ("Asset", "Transfer", "Replay"))


def read_document(cli, key):
    """Read a full note without mixing revisions if the board changes mid-read."""
    doc = cli("doc", "read", key, "--offset", "0")
    page = doc
    while "next_offset" in page.get("range", {}):
        page = cli(
            "doc",
            "read",
            key,
            "--offset",
            str(page["range"]["next_offset"]),
            "--expected-version",
            doc["head_version"],
        )
        doc["body"] += page["body"]
    doc.pop("range", None)
    return doc


def snapshot(board):
    """Fetch typed records and their endpoints through the Superbee CLI."""

    def cli(*args):
        return json.loads(
            subprocess.check_output(
                ["superbee", *args, "--dir", str(board), "--json"],
                env=dict(os.environ, SUPERBEE_NO_AUTOPULL="1"),
                timeout=30,
            )
        )

    rows = cli("list", "--limit", "0")["docs"]
    edges = cli("link", "list", "--limit", "0")["edges"]
    ids = {r["id"] for r in rows if r["type"] in (ASSET, TRANSFER, REPLAY)}
    known = {r["id"] for r in rows}
    ids.update(
        {
            e["to"]
            for e in edges
            if e["from"] in ids and e["text"] in ("from", "to", "checks")
        }
        & known
    )
    with ThreadPoolExecutor(4) as pool:
        docs = {
            d["id"]: d for d in pool.map(lambda i: read_document(cli, i), sorted(ids))
        }
    return rows, docs, edges


def read(board):
    rows, docs, edges = snapshot(board)
    data = project(docs, edges)
    data["leads"] = sum(r["id"].startswith("leads/") for r in rows)
    return data


def project(docs, edges):
    links = defaultdict(set)
    for e in edges:
        links[e["from"], e["text"]].add(e["to"])
    warnings = []
    transfers = {}
    checks = defaultdict(list)
    targets = defaultdict(set)
    for key, d in docs.items():
        if d["type"] == REPLAY:
            refs = links[key, "checks"]
            if len(refs) != 1 or docs.get(next(iter(refs)), {}).get("type") != TRANSFER:
                warnings.append(key + " needs one checks link to a transfer")
                continue
            checks[next(iter(refs))].append(d)
        if d["type"] != TRANSFER:
            continue
        a, b = links[key, "from"], links[key, "to"]
        if (
            len(a) != 1
            or len(b) != 1
            or a == b
            or key in a | b
            or not (a | b) <= docs.keys()
        ):
            warnings.append(key + " needs distinct, existing from and to endpoints")
            continue
        source, target = next(iter(a)), next(iter(b))
        versions = [(i, docs[i].get("head_version")) for i in (key, source, target)]
        if not all(v for _, v in versions):
            warnings.append(key + " missing board version")
            continue
        fingerprint = hashlib.sha256(json.dumps(versions).encode()).hexdigest()
        transfers[key] = dict(
            id=key,
            source=source,
            target=target,
            fingerprint=fingerprint,
            relation=d["relation"],
            title=d["title"],
            next_test=d["next_test"],
            assumptions=d["assumptions"],
            contributor=d["contributor"],
            readiness=d.get("readiness", "unknown"),
            tractability=d.get("tractability", "unknown"),
            novelty=d.get("novelty", "unknown"),
            reviews=[],
        )
    reused = set()
    for key, t in transfers.items():
        verdicts = set()
        asset = docs[t["source"]]
        authors = {
            s.strip().casefold()
            for s in (t["contributor"], asset.get("contributor", ""))
        }
        for check in checks[key]:
            reviewer = check["reviewer"].strip().casefold()
            if check["fingerprint"] != t["fingerprint"]:
                label = "stale"
            elif not reviewer or reviewer in authors or reviewer == "unknown":
                label = "self or unknown"
                if check["verdict"] == "failed":
                    verdicts.add("failed")
            else:
                label = check["verdict"]
                verdicts.add(label)
            t["reviews"].append(
                dict(
                    id=check["id"],
                    reviewer=check["reviewer"],
                    status=label,
                    verdict=check["verdict"],
                    procedure=check["procedure"],
                    evidence=check["evidence"],
                    benefit=check.get("benefit"),
                )
            )
        t["state"] = (
            "challenged"
            if "failed" in verdicts
            else "replayed"
            if "passed" in verdicts
            else "inconclusive"
            if verdicts
            else "awaiting replay"
        )

    # A dissent on the same use blocks credit even if a duplicate note passed.
    disputed = {
        (t["source"], t["target"])
        for t in transfers.values()
        if t["state"] == "challenged" and t["relation"] == "reuses"
    }
    for t in transfers.values():
        pair = t["source"], t["target"]
        if t["relation"] == "reuses" and pair in disputed:
            t["state"] = "challenged"
        if t["state"] != "challenged":
            targets[t["source"]].add(t["target"])
        if (
            t["state"] == "replayed"
            and t["relation"] == "reuses"
            and docs[t["source"]]["type"] == ASSET
            and docs[t["source"]].get("contributor", "").strip().casefold()
            not in ("", "unknown")
            and t["contributor"].strip().casefold() not in ("", "unknown")
        ):
            reused.add(pair)

    for t in transfers.values():
        t["reach"] = len(targets[t["source"]])

    def order(t):
        return (
            t["state"] == "replayed",
            t["state"] != "challenged",
            -t["reach"],
            t["readiness"] != "ready",
            t["tractability"] != "bounded",
            t["novelty"] != "distinct",
            t["id"],
        )

    return dict(
        assets=sorted(k for k, d in docs.items() if d["type"] == ASSET),
        transfers=sorted(transfers.values(), key=order),
        reuse_pairs=sorted(reused),
        warnings=sorted(warnings),
    )


def show(data):
    print(
        data["leads"],
        "leads ·",
        len(data["assets"]),
        "assets ·",
        len(data["transfers"]),
        "transfers ·",
        len(data["reuse_pairs"]),
        "distinct replayed asset uses (reported)",
    )
    for w in data["warnings"]:
        print("Review", w)
    for t in data["transfers"][:8]:
        print(
            t["id"],
            "·",
            t["state"],
            "·",
            t["relation"],
            "·",
            t["source"],
            "→",
            t["target"],
        )
        print(" ", brief.line(t["next_test"], 150))
    print(
        "Use --json for fingerprints, evidence and all transfers. Reviewer identities are self-reported."
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dir", type=Path, default=Path.cwd())
    brief.options(parser)
    args = parser.parse_args()
    data = read(args.dir)
    if brief.compact(args):
        show(data)
    else:
        print(json.dumps(data, indent=2, ensure_ascii=False))
    if data["warnings"]:
        raise SystemExit(2)
