import unittest
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'tools'))
from integrate import changes, snapshot, summarize

class CampaignTests(unittest.TestCase):
    def test_visibility(self):
        a={'id':'proof-attempts/a','timestamp':'0'}
        b={'id':'research-sources/b'}
        old=snapshot([a,b],[])
        new=snapshot([dict(a,timestamp='1'),{'id':'research-claims/c'}],[])
        self.assertEqual(changes(old,new),['edited proof-attempts/a','new research-claims/c','removed research-sources/b'])
        self.assertEqual(changes(old,snapshot([a,b],[{'from':a['id'],'to':b['id'],'text':'uses'}])),['edited proof-attempts/a'])

    def test_dedup(self):
        r={'model':'test/v1','observation':'a'}
        counts=summarize([{'author':'test/v1','cited_by':[('peer-notes/n','disputes')]}],[r,r])
        self.assertEqual(counts['test/v1']['reviewed_observations'],1)
        self.assertEqual(counts['test/v1']['linked_reviews'],0)

    def test_refresh_receipt(self):
        from notice import refresh_stats
        seen = refresh_stats({'snapshot': {'private': 'body'}}, [])
        seen = refresh_stats(seen, ['edited a', 'new b'])
        self.assertEqual(seen, {'hook_refreshes': 2, 'hook_notices': 1})
