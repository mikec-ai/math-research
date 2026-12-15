"""Read-only handoff report. Run python3 -B tools/review.py [--dir .superbee] [--json].

Uses the public Superbee CLI. Review flags mark work for a reader. A different
source ID, a checked attempt or an active question cannot certify a proof.
"""

import argparse
from collections import Counter, defaultdict
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess


ATTEMPT, QUESTION, CLAIM = "Proof Attempt", "Research Question", "Research Claim"
OBS, SOURCE = "Research Observation", "Research Source"
FIELDS = "outcome,revision,revisit_when,progress_status,next_action,inspection_state,independence_group"


def read_board(directory):
    def cli(*args):
        command = ["superbee", *args, "--dir", str(directory), "--json"]
        env = dict(os.environ, SUPERBEE_NO_AUTOPULL="1")
        return json.loads(subprocess.check_output(command, env=env, text=True))

    kinds = {k["governs"]: k.get("title") for k in cli("kinds")["kinds"]}
    required = {ATTEMPT, QUESTION, CLAIM, OBS, SOURCE}
    if not required <= set(kinds.values()):
        raise ValueError("Install Deep Research and Proof Attempts before running this report.")
    docs = {}
    for row in cli("list", "--limit", "0", "--fields", FIELDS)["docs"]:
        kind = kinds.get(row["type"])
        if kind not in required:
            continue
        # List cells may be abbreviated at 80 characters. Never truncate a retry condition.
        short = [k for k in FIELDS.split(",") if row.get(k, "").endswith("…")]
        if short:
            full = cli("doc", "read", row["id"])
            row.update({k: full[k] for k in short})
        docs[row["id"]] = dict(row, type=kind)
    edges = [(e["from"], e["text"], e["to"])
             for e in cli("link", "list", "--limit", "0")["edges"]
             if e["from"] in docs and e["to"] in docs]
    return docs, sorted(edges)


def review(docs, edges):
    def ids(kind):
        return {i for i, d in docs.items() if d["type"] == kind}

    links, incoming = defaultdict(set), defaultdict(set)
    for a, label, b in edges:
        links[a, label].add(b)
        incoming[b, label].add(a)

    def closure(start, graph, label):
        seen, todo = set(), list(start)
        while todo:
            item = todo.pop()
            if item not in seen:
                seen.add(item)
                todo.extend(graph[item, label])
        return seen

    attempts, claims, observations, sources = map(ids, (ATTEMPT, CLAIM, OBS, SOURCE))
    inspected = {s for s in sources if docs[s]["inspection_state"] == "inspected"}
    targets = {a: links[a, "tests claim"] & claims for a in attempts}
    origins, gaps, retries, questions, paths = {}, [], [], [], {}
    for a in sorted(attempts):
        found = links[a, "observed result"] & observations
        evidence = {o: sorted(links[o, "drawn from"] & inspected) for o in sorted(found)}
        ancestors = closure({s for row in evidence.values() for s in row}, links, "derived from")
        groups = {docs[s].get("independence_group") for s in ancestors}
        origins[a] = (ancestors, groups - {None, ""})
        outcome = docs[a]["outcome"]
        if outcome != "planned":
            paths[a] = dict(outcome=outcome, revision=docs[a]["revision"],
                            claims=sorted(targets[a]), inspected_sources_by_observation=evidence)
        if outcome != "planned" and (not found or not all(evidence.values()) or not targets[a]):
            gaps.append(a)

    incomplete = set(gaps)
    for a in sorted(attempts):
        if docs[a]["outcome"] not in {"rejected", "inconclusive"}:
            continue
        revisions = closure({a}, incoming, "revises attempt") - {a}
        for target in sorted(targets[a] or {""}):
            successors = []
            for b in sorted(revisions & attempts):
                if target not in targets[b]:
                    continue
                common = origins[a][0] & origins[b][0]
                groups = origins[a][1] & origins[b][1]
                state = docs[b]["outcome"]
                if state == "checked":
                    if a in incomplete or b in incomplete:
                        state = "incomplete evidence"
                    elif common or groups:
                        state = "checked with shared evidence"
                    else:
                        state = "checked, verify independence"
                successors.append(dict(attempt=b, state=state, shared_sources=sorted(common),
                                       shared_groups=sorted(groups)))
            checked = any(s["state"].startswith("checked") for s in successors)
            retries.append(dict(attempt=a, claim=target, successors=successors, checked_revision=checked,
                                revisit_when=docs[a].get("revisit_when") or "Request a retry condition."))

    for q in sorted(ids(QUESTION)):
        status = docs[q]["progress_status"]
        if status in {"answered", "parked"}:
            continue
        methods = attempts & incoming[q, "addresses"]
        plans = sorted(a for a in methods if docs[a]["outcome"] == "planned")
        if status == "blocked":
            action = "escalate blocker"
        elif not plans:
            action = "review possible stall, no plan linked" if methods else "no attempt linked"
        else:
            action = "planned"
        questions.append(dict(question=q, status=status, action=action, plans=plans,
                              next_action=docs[q]["next_action"], revisit_when=docs[q].get("revisit_when")))

    payload = json.dumps([docs, sorted(edges)], sort_keys=True).encode()
    return dict(projection_sha256=sha256(payload).hexdigest(), records=len(docs), links=len(edges),
                outcomes=dict(sorted(Counter(docs[a]["outcome"] for a in attempts).items())),
                questions=questions, retries=retries, evidence_gaps=gaps, provenance=paths)


def print_report(report):
    print(f"{report['records']} research records, {report['links']} links. "
          f"Projection SHA-256 {report['projection_sha256']}")
    print("Methods  " + ", ".join(f"{n} {k}" for k, n in report["outcomes"].items()))
    print(f"Evidence gaps  {len(report['evidence_gaps'])}")
    for a in report["evidence_gaps"]:
        gap = report["provenance"][a]
        print(f"  {a} [{gap['outcome']}] at {gap['revision']}")
        if not gap["claims"]:
            print("    Missing target claim.")
        if not gap["inspected_sources_by_observation"]:
            print("    Missing observed result.")
        for obs, sources in gap["inspected_sources_by_observation"].items():
            if not sources:
                print(f"    {obs} lacks an inspected source.")
    for q in report["questions"]:
        print(f"{q['question']} [{q['status']}, {q['action']}]  {q['next_action']}")
        if q["revisit_when"]:
            print("  Revisit when  " + q["revisit_when"])
        if q["plans"]:
            print("  Planned  " + ", ".join(q["plans"]))
    for r in report["retries"]:
        a = r["attempt"]
        print(f"{a} [{report['provenance'][a]['outcome']}] → {r['claim']}  Retry condition  {r['revisit_when']}")
        if not r["checked_revision"]:
            print("  No checked revision with evidence for this claim. Review the next test.")
        for s in r["successors"]:
            print(f"  {s['attempt']} [{s['state']}]",
                  *s["shared_sources"], *s["shared_groups"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dir", type=Path, default=Path(__file__).resolve().parents[1] / ".superbee")
    parser.add_argument("--json", action="store_true")
    args = parser.parse_args()
    try:
        from peers import activity, render
        report = review(*read_board(args.dir))
        report["peer_notes"] = activity(args.dir)
    except (OSError, subprocess.CalledProcessError, ValueError, KeyError) as error:
        parser.exit(1, f"Cannot read research board. {error}\n")
    if args.json:
        print(json.dumps(report, indent=2, ensure_ascii=False))
    else:
        print_report(report)
        print(f"Peer discussion · {len(report['peer_notes'])} notes outside the evidence counts")
        render(report["peer_notes"])
