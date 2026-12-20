"""Read a scoped implication table from Superbee or its checked-in snapshot."""

import argparse
from dataclasses import dataclass
import json
from pathlib import Path
import subprocess


@dataclass(frozen=True)
class Rule:
    status: str
    needs: frozenset
    goal: str
    source: str
    scope: str


def read_rules(text):
    rules = []
    table = text.split("## Implication records\n", 1)[1].split("\n## ", 1)[0]
    for row in table.splitlines():
        if not row.startswith("|") or row.startswith(("|---", "| Status")):
            continue
        status, inputs, goal, source, scope = [
            v.strip() for v in row.strip("|").split("|")
        ]
        if status not in {"proved", "open", "refuted"} or not source or not inputs:
            raise ValueError(row)
        rules.append(Rule(status, frozenset(inputs.split()), goal, source, scope))
    if not rules:
        raise ValueError("no implication records")
    return rules


def closure(rules, inputs):
    facts = dict.fromkeys(inputs)
    while True:
        n = len(facts)
        for r in rules:
            if r.status == "proved" and r.goal not in facts and r.needs <= facts.keys():
                facts[r.goal] = r
        if len(facts) == n:
            return facts


def query(rules, inputs, goal):
    known = closure(rules, inputs)

    def describe(r):
        return {
            "requires": sorted(r.needs),
            "conclusion": r.goal,
            "source": r.source,
            "scope": r.scope,
        }

    def proof(facts):
        selected = {}

        def visit(k):
            r = facts[k]
            if r and k not in selected:
                for v in sorted(r.needs):
                    visit(v)
                selected[k] = describe(r)

        visit(goal)
        return list(selected.values())

    result = {
        "given": sorted(inputs),
        "goal": goal,
        "status": "unresolved in this model",
    }
    if goal in known:
        result.update(
            status="assumed" if goal in inputs else "derived", proof=proof(known)
        )
        return result
    # A negative witness must itself satisfy every given assumption.
    for r in rules:
        if (
            r.status == "refuted"
            and r.goal == goal
            and set(inputs) <= closure(rules, r.needs).keys()
        ):
            result.update(status="counterexample", evidence=describe(r))
            return result
    result["countermodels_outside_scope"] = [
        dict(
            describe(r),
            unestablished_assumptions=sorted(
                set(inputs) - closure(rules, r.needs).keys()
            ),
        )
        for r in rules
        if r.status == "refuted" and r.goal == goal
    ]
    result["questions"] = [
        describe(r)
        for r in rules
        if r.status == "open" and r.goal == goal and r.needs <= known.keys()
    ]
    result["routes"] = []
    for k in sorted({x for r in rules for x in r.needs} - known.keys() - {goal}):
        more = closure(rules, set(inputs) | {k})
        if goal in more:
            result["routes"].append({"extra_assumption": k, "proof": proof(more)})
    return result


def checks(rules):
    def test(goal, *args):
        return query(rules, set(args), goal)

    assert test("sum", "preflat")["status"] == "counterexample"
    assert test("sum", "preflat", "homogeneous")["status"] == "counterexample"
    assert test("A1", "preflat", "homogeneous")["status"] == "counterexample"
    assert test("A1", "flat", "homogeneous")["status"] == "unresolved in this model"
    assert (
        test("modular", "flat", "ExactSquare")["status"] == "unresolved in this model"
    )
    assert test("binaryW", "preflat", "sum", "A1")["status"] == "derived"
    assert test("ExactSquare", "preflat", "sum", "modular")["status"] == "derived"
    assert (
        test("ExactSquare", "flat", "PairedSquare")["status"]
        == "unresolved in this model"
    )
    assert {x["extra_assumption"] for x in test("ExactSquare", "flat")["routes"]} == {
        "A1",
        "modular",
        "ErrorSquare",
    }
    assert test("A1", "flat", "homogeneous")["countermodels_outside_scope"][0][
        "unestablished_assumptions"
    ] == ["flat"]
    print(f"{len(rules)} scoped records. All domain checks passed.")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("goal", nargs="?", default="ExactSquare")
    p.add_argument("--given", nargs="+", default=["flat"])
    p.add_argument(
        "--dir", type=Path, help="read connections/tensor-geometry via the Superbee CLI"
    )
    p.add_argument("--check", action="store_true")
    args = p.parse_args()
    if args.dir:
        response = subprocess.check_output(
            [
                "superbee",
                "doc",
                "read",
                "connections/tensor-geometry",
                "--dir",
                str(args.dir),
                "--json",
            ],
            text=True,
        )
        text = json.loads(response)["body"]
    else:
        text = Path(__file__).with_name("DOMAIN.md").read_text()
    rules = read_rules(text)
    unknown = (
        (set(args.given) | {args.goal})
        - {r.goal for r in rules}
        - {x for r in rules for x in r.needs}
    )
    if unknown:
        p.error("unknown predicates: " + ", ".join(sorted(unknown)))
    if args.check:
        checks(rules)
    else:
        print(
            json.dumps(
                query(rules, set(args.given), args.goal), indent=2, ensure_ascii=False
            )
        )


if __name__ == "__main__":
    main()
