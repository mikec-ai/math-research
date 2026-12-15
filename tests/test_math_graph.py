import sys
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT / "tools"), str(ROOT / "power-sums")]
from math_graph import project, REPLAY, ASSET, TRANSFER
from collisions import replay, supports, reduced, expand


class GraphTest(unittest.TestCase):
    def setUp(self):
        self.docs = {
            "a": dict(type=ASSET, head_version="1", contributor="source"),
            "b": dict(type="Note", head_version="2"),
            "t": dict(
                type=TRANSFER,
                head_version="3",
                title="Demo",
                assumptions="scope",
                next_test="replay",
                relation="reuses",
                contributor="writer",
            ),
        }
        self.edges = [
            {"from": "t", "text": k, "to": v} for k, v in [("from", "a"), ("to", "b")]
        ]

    def view(self):
        return project(self.docs, self.edges)

    def check(self, name, reviewer="peer", verdict="passed"):
        self.docs[name] = dict(
            type=REPLAY,
            id=name,
            reviewer=reviewer,
            verdict=verdict,
            fingerprint=self.view()["transfers"][0]["fingerprint"],
            evidence="toy",
            procedure="toy procedure",
        )
        self.edges.append({"from": name, "to": "t", "text": "checks"})

    def test_reuse(self):
        self.check("r", " WRITER ")
        self.check("s", "source")
        self.assertFalse(self.view()["reuse_pairs"])
        self.check("third")
        self.check("fourth")
        self.assertEqual(self.view()["reuse_pairs"], [("a", "b")])
        self.check("dissent", "critic", "failed")
        self.assertFalse(self.view()["reuse_pairs"])
        self.assertEqual(self.view()["transfers"][0]["state"], "challenged")

    def test_stale(self):
        self.check("r")
        self.docs["b"]["head_version"] = "updated"
        self.assertFalse(self.view()["reuse_pairs"])
        self.assertEqual(self.view()["transfers"][0]["reviews"][0]["status"], "stale")

    def test_partial(self):
        self.edges.pop()
        self.assertTrue(self.view()["warnings"])
        self.assertFalse(self.view()["transfers"])

    def test_index_is_not_reuse(self):
        self.edges.append({"from": "catalog", "text": "mentions", "to": "a"})
        self.docs["t"]["relation"] = "suggests"
        self.check("r")
        self.assertFalse(self.view()["reuse_pairs"])
        self.assertEqual(self.view()["transfers"][0]["reach"], 1)

    def test_power_cases(self):
        self.assertEqual(replay(12, 2), (6, 6))
        self.assertEqual(replay(12, 3), (1, 1))
        self.assertIn(frozenset([1, 5, 7]), supports(7, 2))
        for k in (2, 3):
            edges = supports(100, k)
            self.assertEqual(expand(reduced(edges), 100), edges)
