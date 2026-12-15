"""Run offline with python3 -B tests/test_review.py.

Synthetic records check how the report follows revisions, plans and evidence.
They cannot certify a proof, actual source independence or the contents of a
live board. No Superbee executable, network connection or account is needed.
"""

from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tools.review import review


class ReviewTests(unittest.TestCase):
    def setUp(self):
        # A fixed choice failed. A new method tests the same claim on a second input.
        self.docs = {
            "question": dict(type="Research Question", progress_status="investigating",
                             next_action="Repeat with unequal scores."),
            "choice": dict(type="Research Claim"),
            "fixed": dict(type="Proof Attempt", outcome="rejected", revision="v1",
                          revisit_when="All scores are equal."),
            "minimum": dict(type="Proof Attempt", outcome="checked", revision="v2"),
            "failure": dict(type="Research Observation"),
            "result": dict(type="Research Observation"),
            "first": dict(type="Research Source", inspection_state="inspected"),
            "second": dict(type="Research Source", inspection_state="inspected"),
        }
        self.edges = [
            ("fixed", "addresses", "question"),
            ("fixed", "tests claim", "choice"),
            ("fixed", "observed result", "failure"),
            ("failure", "drawn from", "first"),
            ("minimum", "addresses", "question"),
            ("minimum", "tests claim", "choice"),
            ("minimum", "observed result", "result"),
            ("result", "drawn from", "second"),
            ("minimum", "revises attempt", "fixed"),
        ]

    def report(self):
        return review(self.docs, self.edges)

    def test_distinct_source_ids_still_require_independence_review(self):
        result = self.report()
        self.assertEqual(result["outcomes"], {"checked": 1, "rejected": 1})
        retry, = result["retries"]
        self.assertEqual(retry["attempt"], "fixed")
        self.assertEqual(retry["revisit_when"], "All scores are equal.")
        self.assertTrue(retry["checked_revision"])
        self.assertEqual(retry["successors"][0]["state"], "checked, verify independence")
        self.assertIn("possible stall", result["questions"][0]["action"])
        self.assertEqual(result, review(self.docs, self.edges[::-1]))

    def test_two_observations_can_share_one_source(self):
        self.edges.remove(("result", "drawn from", "second"))
        self.edges.append(("result", "drawn from", "first"))
        successor, = self.report()["retries"][0]["successors"]
        self.assertEqual(successor["state"], "checked with shared evidence")
        self.assertEqual(successor["shared_sources"], ["first"])

    def test_shared_group_or_copied_source_exposes_overlap(self):
        for source in ("first", "second"):
            self.docs[source]["independence_group"] = "same run"
        successor, = self.report()["retries"][0]["successors"]
        self.assertEqual(successor["shared_groups"], ["same run"])
        self.assertEqual(successor["state"], "checked with shared evidence")
        del self.docs["second"]["independence_group"]
        self.edges.append(("second", "derived from", "first"))
        successor, = self.report()["retries"][0]["successors"]
        self.assertEqual(successor["shared_sources"], ["first"])

    def test_changing_the_claim_leaves_the_original_without_a_revision(self):
        self.docs["other"] = dict(type="Research Claim")
        self.edges.remove(("minimum", "tests claim", "choice"))
        self.edges.append(("minimum", "tests claim", "other"))
        retry, = self.report()["retries"]
        self.assertEqual(retry["successors"], [])
        self.assertFalse(retry["checked_revision"])

    def test_plan_needs_no_observation_and_cannot_resolve_the_failure(self):
        self.docs["minimum"]["outcome"] = "planned"
        self.edges.remove(("minimum", "observed result", "result"))
        result = self.report()
        self.assertEqual(result["evidence_gaps"], [])
        self.assertFalse(result["retries"][0]["checked_revision"])
        question, = result["questions"]
        self.assertEqual(question["plans"], ["minimum"])
        self.assertEqual(question["action"], "planned")
        self.docs["question"]["progress_status"] = "blocked"
        self.assertEqual(self.report()["questions"][0]["action"], "escalate blocker")

    def test_both_positive_and_negative_outcomes_need_observations(self):
        self.edges = [e for e in self.edges if e[1] != "observed result"]
        result = self.report()
        self.assertEqual(result["evidence_gaps"], ["fixed", "minimum"])
        self.assertFalse(result["retries"][0]["checked_revision"])
        self.assertEqual(result["retries"][0]["successors"][0]["state"], "incomplete evidence")

    def test_referenced_source_leaves_a_traceable_gap(self):
        self.docs["second"]["inspection_state"] = "referenced"
        result = self.report()
        self.assertEqual(result["evidence_gaps"], ["minimum"])
        trace = result["provenance"]["minimum"]
        self.assertEqual(trace["revision"], "v2")
        self.assertEqual(trace["inspected_sources_by_observation"], {"result": []})


if __name__ == "__main__":
    unittest.main()
