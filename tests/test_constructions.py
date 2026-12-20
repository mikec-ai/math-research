from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import constructions as library
import math_graph as graph


class ConstructionTests(unittest.TestCase):
    def setUp(self):
        self.key = "math-assets/center"
        self.problem = "leads/green47-green-47-variants-finite-exceptions"
        self.transfer = "math-transfers/center-47"
        self.docs = {}
        self.edges = []
        self.add(
            self.key,
            graph.ASSET,
            "Common center",
            scope="Distinct primes",
            category="construction",
            evidence="Local test",
            contributor="investigator",
            body=(
                "## Construction\nCount matches.\n## Output\nRational center\n"
                "## Failure test\nSpread matches\n## Keywords\nOstmann incidence"
            ),
        )
        self.add(
            "math-assets/sieve",
            graph.ASSET,
            "Old asset",
            scope="Sieve",
            category="technique",
            evidence="Written proof",
        )
        self.add(self.problem, "Note", "Green 47")
        self.add(
            self.transfer,
            graph.TRANSFER,
            "Test one implication",
            relation="reuses",
            assumptions="Height bound",
            next_test="Compare witnesses",
            contributor="investigator",
            evidence="Pilot",
        )
        self.link(self.transfer, self.key, "from")
        self.link(self.transfer, self.problem, "to")

    def add(self, key, kind, title, **fields):
        self.docs[key] = dict(
            id=key, type=kind, title=title, head_version="1", **fields
        )

    def link(self, source, target, label):
        self.edges.append({"from": source, "to": target, "text": label})

    def catalog(self):
        return library.catalog(list(self.docs.values()), self.docs, self.edges)

    def search(self, *args, **kw):
        rows, warnings = self.catalog()
        self.assertEqual(warnings, [])
        return list(library.search(rows, *args, **kw))

    def test_find_by_problem_and_fields(self):
        hits = self.search(
            ["Ostmann", "witnesses"],
            inputs="primes",
            output="rational",
            failure="spread",
            problem="Green47.green_47.variants.finite_exceptions",
        )
        self.assertEqual([h["id"] for h in hits], [self.key])
        self.assertEqual(hits[0]["transfers"][0]["evidence"], "Pilot")
        self.assertEqual(self.search(output="primes"), [])
        self.assertEqual(self.search(problem="Green 58"), [])
        self.assertEqual(self.search(["Ostmann", "unknown-word"]), [])

    def test_existing_assets_opt_in(self):
        self.assertEqual(len(self.search()), 1)
        self.assertEqual(len(self.search(all_assets=True)), 2)
        self.assertEqual(len(self.search(["sieve"], all_assets=True)), 1)

    def test_reverse_direction(self):
        self.edges.clear()
        self.link(self.transfer, self.problem, "from")
        self.link(self.transfer, self.key, "to")
        (row,) = self.search(problem="Green 47")
        self.assertEqual(row["transfers"][0]["source"], self.problem)

    def test_mention_does_not_earn_transfer_or_replay(self):
        self.edges.clear()
        del self.docs[self.transfer]
        self.link(self.problem, self.key, "citation")
        (row,) = self.search(problem="Green 47")
        self.assertEqual(row["transfers"], [])
        self.assertEqual(self.search(["replayed"]), [])

    def test_conflicts_and_stale_checks_follow_graph(self):
        t = self.search()[0]["transfers"][0]
        for reviewer, verdict in [("other", "passed"), ("skeptic", "failed")]:
            self.add(
                reviewer,
                graph.REPLAY,
                reviewer,
                reviewer=reviewer,
                verdict=verdict,
                fingerprint=t["fingerprint"],
                evidence="Counterexample",
                procedure="manual",
            )
            self.link(reviewer, self.transfer, "checks")
        self.assertEqual(self.search()[0]["transfers"][0]["state"], "challenged")
        self.docs[self.key]["head_version"] = "2"
        t = self.search()[0]["transfers"][0]
        self.assertEqual(t["state"], "awaiting replay")
        self.assertEqual(len(t["reviews"]), 2)

    def test_graph_error_is_visible(self):
        self.link(self.transfer, "missing", "to")
        rows, issues = self.catalog()
        self.assertTrue(issues)
        self.assertFalse(rows[0]["transfers"])

    def test_unicode_and_fenced_headings(self):
        self.assertTrue(library.matches_criteria("erdos 47", "Erdős-47"))
        self.assertFalse(library.matches_criteria("!!!", "unrelated"))
        self.assertNotIn("output", library.sections("~~~\n# Output\n~~~"))

    def test_multisection_notes_have_single_version(self):
        calls = []

        def cli(*args):
            calls.append(args)
            if len(calls) == 1:
                return dict(body="part1", head_version="v1", range={"next_offset": 5})
            return dict(body="part2", range={})

        self.assertEqual(graph.read_document(cli, "note")["body"], "part1part2")
        self.assertEqual(calls[1][-2:], ("--expected-version", "v1"))
