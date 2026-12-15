from pathlib import Path
import sys
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import lts


def hits(*items):
    return dict(items=items, total_count=len(items), incomplete_results=False)


class Discovery(unittest.TestCase):
    def test_filters(self):
        with patch.object(lts, 'get', return_value=hits()) as get:
            lts.search('Sidon', 'open', 4)
            self.assertEqual(get.call_args.kwargs['unsolved'], 1)
            lts.search('Sidon', 'all', 4)
            self.assertNotIn('unsolved', get.call_args.kwargs)

    def test_exact_path(self):
        for path, change, expected in [('a.b','ADDED',True), ('a.bc','ADDED',False),
                                       ('a.b','DELETED',False)]:
            pr = dict(state='OPEN',baseRefName='main',changedFiles=1,
                      files=[dict(path=f'proofs/{path}.lean',changeType=change)])
            with patch.object(lts,'read',side_effect=[hits(),hits(dict(number=2,html_url='pr')),pr]):
                result = lts.github('a.b')
                self.assertEqual(bool(result['proof_prs']),expected)
                self.assertFalse(result['incomplete'])

    def test_partial(self):
        with patch.object(lts,'read',side_effect=OSError):
            self.assertTrue(lts.github('a')['incomplete'])

    def test_fallback(self):
        info = dict(state='open',base=dict(ref='main',sha='aa'),head=dict(sha='bb'),changed_files=1)
        with patch.object(lts,'read',side_effect=[ValueError(),info,dict(files=[dict(filename='x',status='removed')])]):
            self.assertEqual(lts.pull(7)['files'][0]['changeType'],'DELETED')

    def test_scope(self):
        header='LEFT TO SOLVE · AGENT BRIEF · mo-1\n'
        hold='== MATHEMATICAL SCOPE - REVIEW FIRST - PROOF ON HOLD =='
        normal='== MATHEMATICAL SCOPE - CHECK BEFORE PROOF =='
        self.assertFalse(lts.scope(header+normal,'mo-1')['flags'])
        self.assertIn('proof on hold',lts.scope(header+hold,'mo-1')['flags'])
        self.assertTrue(lts.scope(header+normal+'\n  SOLVED ELSEWHERE: ref','mo-1')['flags'])
        with self.assertRaises(ValueError):
            lts.scope(header+normal,'mo-2')

    @patch.object(lts,'conditions',return_value={'flags':[]})
    def test_child(self, mock_conditions):
        target = 'A.R1.H2.R2.H3'
        detail = dict(id=target,kind='step',skeleton='proof',liveAgents=0)
        root = dict(id='A',claimed=True,liveAgents=4)
        with patch.object(lts,'get',side_effect=[detail,dict(leaves=[]),hits(),
                                                 dict(upstream='pin',items=[root])]), \
             patch.object(lts,'read',side_effect=[hits(),hits()]):
            result = lts.inspect(target)
        self.assertEqual(result['root'],'A')
        self.assertEqual(result['flags'],['step absent from wiki frontier'])

    def test_issue(self):
        issues = hits(dict(title='review a.b.R2.H3',html_url='child'),
                      dict(title='review a.b',html_url='exact'))
        with patch.object(lts,'read',side_effect=[issues,hits()]):
            self.assertEqual(lts.github('a.b')['reviews'],['exact'])
