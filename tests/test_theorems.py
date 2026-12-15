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

    def test_paper_alignment(self):
        from unittest.mock import patch
        from theorems import declarations
        slug = 'arxiv-2104.12711'
        manifest = {'buckets':{'abs':4096}}
        decl = dict(fqn='Papers.Sample.result', signature='2 ≤ h', module='Papers.Sample', line=8)
        entry = dict(paper=dict(title='Example', repo_name='formal-papers-2021', repo_subdir='arxiv/2104.12711/'),
                     aligned_statements=[dict(lean_decls=[decl,decl])],
                     paperlib_imports=[dict(module='PaperLib.Sample')])
        with patch('theorems.atlas_data', side_effect=[manifest,{slug:entry}]*2):
            result = declarations(slug, ['2 ≤ h'])
            self.assertEqual(result['match_count'],1)
            self.assertEqual(result['imports'],['PaperLib.Sample'])
            self.assertTrue(result['matches'][0]['url'].endswith('Papers/Sample.lean#L8'))
            self.assertEqual(declarations(slug,['absent'])['match_count'],0)
