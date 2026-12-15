import sys, unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'tools'))
from peers import project
from notice import response

class PeerTests(unittest.TestCase):
    def test_cross_route_credit(self):
        a,b='peer-notes/a/x','peer-notes/b/y'
        docs=[dict(id=a, title='Claim', generated={'by':'future/model'}),dict(id=b,title='Test')]
        edges=[{'from':b,'text':'corrects','to':a},{'from':a,'text':'attempt','to':'proof-attempts/a'}]
        first,second=project(docs,edges)
        self.assertEqual(first['author'],'future/model')
        self.assertEqual(first['cited_by'],[(b,'corrects')])
        self.assertEqual(first['attempts'],['proof-attempts/a'])
        self.assertEqual(second['attempts'],[])

    def test_notifications(self):
        self.assertEqual(response({'toolCall':{},'result':'abc'},'update')['overwriteResult'],'abc\n\nupdate')
        self.assertEqual(response({'toolCall':{},'error':'bad'},'update'),{})
        self.assertEqual(response({},'update')['hookSpecificOutput']['additionalContext'],'update')
