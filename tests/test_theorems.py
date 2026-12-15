import json
import sys
import unittest
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]/'tools'))
from theorems import papers, matches


class Discovery(unittest.TestCase):
    def test_catalog_formats(self):
        r = dict(slug='arxiv-123', title='A Sidon set', repo_name='formal-papers-2021',
                 repo_subdir='arxiv/123/', megatheorem_count=1)
        for data in (json.dumps([r,r]), json.dumps(r)+'\n'+json.dumps(r)):
            rows = list(papers(data.encode()))
            self.assertEqual(len(rows), 2)
            self.assertEqual(rows[0]['status'], 'external candidate')
            self.assertEqual(rows[0]['megatheorems'], 1)
            self.assertTrue(matches(rows[0], ['sidon', '123']))
            self.assertFalse(matches(rows[0], ['sidon', '124']))
