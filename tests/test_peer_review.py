"""Synthetic board snapshots. No installed CLI, network or project checkout needed."""

from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tools.peer_review import code_paths, read_board, review, revision_gaps


def edge(a, label, b):
    return {"from": a, "text": label, "to": b}


class PeerTests(unittest.TestCase):
    def setUp(self):
        temp = TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.board = self.root / ".superbee"
        self.board.mkdir()
        self.attempt = dict(id="test", type="plugin/Proof Attempt", outcome="planned", revision="v1")
        self.rows = [
            dict(id="peer-notes/a/example", type="Note"),
            dict(id="peer-notes/b/example", type="Note"),
            dict(id="peer-notes/b/reply", type="Note"),
            dict(id="elsewhere", type="Note"),
            self.attempt,
            dict(id="result", type="plugin/Research Observation"),
            dict(id="source", type="plugin/Research Source"),
        ]
        self.edges = [edge("test", "observed result", "result"),
                      edge("result", "drawn from", "source")]

    def test_only_incoming_typed_links_count(self):
        self.edges.extend([
            edge("source", "board note", "peer-notes/a/example"),
            edge("result", "reviews", "peer-notes/b/reply"),
            edge("peer-notes/b/reply", "reply to", "peer-notes/b/example"),
            edge("peer-notes/b/example", "see also", "result"),
            edge("test", "mentions", "peer-notes/b/example"),
        ])
        report = review(self.rows, self.edges, self.board, self.root)
        self.assertEqual(report["without_reference"], ["peer-notes/b/example"])
        self.assertEqual(report["references"], {
            "peer-notes/a/example": ["source"],
            "peer-notes/b/example": [],
            "peer-notes/b/reply": ["result"],
        })
        self.assertEqual(report, review(self.rows[::-1], self.edges[::-1], self.board, self.root))

    def test_direct_checked_evidence_only(self):
        (self.board / "test.md").write_text("python3 -B unique-sums/verify.py")
        (self.board / "result.md").write_text("tests/blocks.py and blocks.py")
        (self.board / "source.md").write_text("unique-sums/lean/Short.lean")
        self.rows.append(dict(id="other", type="Research Source"))
        self.edges.append(edge("result", "see also", "other"))
        self.assertEqual(review(self.rows, self.edges, self.board, self.root)["missing_code"], [])
        self.attempt["outcome"] = "checked"
        paths = {"test": "unique-sums/verify.py", "result": "unique-sums/tests/blocks.py",
                 "source": "unique-sums/lean/Short.lean"}
        gaps = review(self.rows, self.edges, self.board, self.root)["missing_code"]
        self.assertEqual(gaps, [dict(attempt="test", revision="v1", record=i, path=paths[i])
                                for i in sorted(paths)])
        for name in paths.values():
            path = self.root / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text("placeholder")
        self.assertEqual(review(self.rows, self.edges, self.board, self.root)["missing_code"], [])

    def test_locators_and_project_links(self):
        text = ("Energy.lean, joint.py. "
                "https://github.com/mikec-ai/math-research/blob/012abc/unique-sums/tests/demo.py#L9 "
                "https://example.org/unique-sums/lean/Other.lean ../../outside.py backup.py.old")
        self.assertEqual(list(code_paths(text)), ["unique-sums/lean/Energy.lean",
                                                  "unique-sums/tests/joint.py",
                                                  "unique-sums/tests/demo.py"])

    @patch("tools.peer_review.subprocess.check_output", side_effect=['{"docs":[]}', '{"edges":[]}'])
    def test_cli_is_read_only_and_disables_autopull(self, run):
        read_board(self.board)
        self.assertEqual([call.args[0][1] for call in run.call_args_list], ["list", "link"])
        for call in run.call_args_list:
            self.assertEqual(call.kwargs["env"]["SUPERBEE_NO_AUTOPULL"], "1")
            self.assertIn(str(self.board), call.args[0])

    @patch("tools.peer_review.subprocess.run")
    def test_git_is_offline_and_unchecked_is_distinct_from_missing(self, run):
        first, second = "a" * 40, "b" * 40
        pins = {"one": first, "two": second, "three": "HEAD"}
        run.return_value.stdout = f"commit\n{second} missing\n"
        self.assertEqual(revision_gaps(pins, self.root), [
            dict(attempt="two", revision=second, status="commit unavailable locally"),
            dict(attempt="three", revision="HEAD", status="unchecked"),
        ])
        self.assertIn("--no-lazy-fetch", run.call_args.args[0])
        self.assertEqual(run.call_args.kwargs["input"], f"{first}\n{second}\n")
        run.side_effect = FileNotFoundError
        gaps = revision_gaps(pins, self.root)
        self.assertEqual([gap["status"] for gap in gaps], ["unchecked"] * 3)


if __name__ == "__main__":
    unittest.main()
