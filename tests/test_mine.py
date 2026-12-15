import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import mine


class Mining(unittest.TestCase):
    def test_signals_and_flags(self):
        rows = {
            "A": dict(title="Sidon set", pending=True),
            "Erdos241.erdos_241": dict(title="Growth"),
            "X": dict(title="unrelated"),
        }
        pair, triple = mine.screen(rows)
        self.assertEqual(pair["flags"], ["pending"])
        self.assertIn("triple collision", triple["signals"])

    def test_inverse_sieve_variants(self):
        key = "Green47.green_47.variants.finite_exceptions"
        rows = {
            key: dict(title="Finite exceptions"),
            "Green47.green_47": dict(title="Exact containment"),
            "P": dict(title="The inverse large sieve"),
        }
        self.assertEqual([r["id"] for r in mine.screen(rows)], [key, "P"])

    def test_duplicate_pages(self):
        with tempfile.TemporaryDirectory() as folder:
            for i in range(2):
                (Path(folder) / f"{i}.json").write_text(
                    json.dumps(dict(total=2, items=[dict(id="A")]))
                )
            with self.assertRaises(ValueError):
                mine.collect(Path(folder))


class Graph(unittest.TestCase):
    def test_collision_and_source(self):
        import lead_graph

        data = dict(
            processed_utc="2026-12-15",
            leads=[dict(id="A.b", title="Example", signals=["sumset"])],
        )
        self.assertIn(
            "https://lefttosolve.com/p/A.b", lead_graph.plan(data)["leads/a-b"][1]
        )
        data["leads"].append(dict(id="A_b", title="Other", signals=[]))
        with self.assertRaises(ValueError):
            lead_graph.plan(data)
