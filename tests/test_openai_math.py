import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import openai_math as m

CAT = """2 manuscripts covering 2 result families
<a name="family-013"></a>**013. Collision.**
&emsp;[Paper](preprints/a.pdf)
[scope](lean/docs/013.md)
**019. Other.**
&emsp;[Paper](preprints/b.pdf)
"""
README = "| 013 | [Trace](reasoning_traces/a.pdf) |"


class Discovery(unittest.TestCase):
    def setUp(self):
        self.data = dict(revision="a" * 40, entries=m.parse(CAT, README))

    def test_parse(self):
        self.assertEqual(self.data["entries"]["013"]["trace"], "reasoning_traces/a.pdf")
        self.assertIsNone(self.data["entries"]["019"]["scope"])
        with self.assertRaises(ValueError):
            m.parse(CAT.replace("2 manuscripts", "3 manuscripts"), README)
        with self.assertRaises(ValueError):
            m.parse(CAT.replace("019.", "013."), README)

    def test_screen(self):
        baseline = m.digest(self.data)
        baseline["020"] = "gone"
        self.data["entries"]["013"]["text"] += " edit"
        rule = dict(terms=["COLLISION"], review={"019": "scope mismatch"})
        report = m.screen(self.data, {"target": rule}, baseline)
        self.assertEqual(report["changed"], ["013", "020"])
        hits = report["portfolio"][0]["candidates"]
        self.assertTrue(hits["013"]["changed"])
        self.assertFalse(hits["019"]["changed"])
        self.assertEqual(hits["019"]["review"], "scope mismatch")

    def test_offline(self):
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(m, "CACHE", Path(tmp)),
            patch.object(m, "gh") as gh,
        ):
            with self.assertRaises(ValueError):
                m.catalog(offline=True)
            m.save(Path(tmp) / "catalog.json", self.data)
            self.assertEqual(m.catalog(offline=True), self.data)
            with self.assertRaises(ValueError):
                m.details(self.data, "013", True, 1)
            gh.assert_not_called()

    def test_page(self):
        with patch.object(
            m,
            "read_source",
            side_effect=[
                "## Scope\nfinite\n## Comparator",
                "intro\fLemma 2.5 (collision).",
            ],
        ):
            result = m.details(self.data, "013", True, 1)
            self.assertEqual(result["scope_text"], "finite")
            self.assertEqual(result["headings"][0]["page"], 2)

    def test_portfolio(self):
        targets = m.load(m.CONFIG / "portfolio.json")
        self.assertIn("Green47.green_47.variants.finite_exceptions", targets)
        self.assertNotIn("Green47.green_47", targets)
        self.assertIn("Erdos1204.erdos_1204.parts.i", targets)
        self.assertGreaterEqual(len(targets), 48)
        baseline = m.load(m.CONFIG / "baseline.json")["hashes"]
        for rule in targets.values():
            self.assertTrue(set(rule["review"]) <= baseline.keys())
