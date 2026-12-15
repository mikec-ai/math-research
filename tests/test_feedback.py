import json
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
from feedback import lessons, PREFIX, OBS


class FeedbackTests(unittest.TestCase):
    def setUp(self):
        note = dict(model="future-provider/model-7-high", role="critic",
                    reviewer="reviewer-2", contribution="rejected a step",
                    lesson="Preserve repeated entries.")
        self.docs = {"o": dict(type=OBS, method_note=PREFIX + json.dumps(note))}
        self.edges = [("a", "observed result", "o"), ("o", "drawn from", "s"),
                      ("a", "tests claim", "c"), ("b", "tests claim", "c")]

    def test_transfer(self):
        rows = list(lessons(self.docs, self.edges, "b"))
        self.assertEqual(rows[0]["model"], "future-provider/model-7-high")
        self.assertEqual(rows[0]["sources"], ["s"])
        self.assertEqual(rows[0]["lesson"], "Preserve repeated entries.")
        self.assertFalse(list(lessons(self.docs, self.edges, "unrelated")))

    def test_superseded(self):
        self.edges.append(("new", "supersedes observation", "o"))
        self.assertFalse(list(lessons(self.docs, self.edges)))

    def test_missing_source(self):
        with self.assertRaises(ValueError):
            list(lessons(self.docs, [self.edges[0]]))

    def test_ordinary_observation(self):
        self.docs["o"]["method_note"] = "ordinary note"
        self.assertFalse(list(lessons(self.docs, self.edges)))
