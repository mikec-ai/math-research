import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'tools'))
import desk_notes as desk

ROOT='P.p'
MID=ROOT+'.R1.H1'
LEAF=MID+'.R2.H3'


def fake(url, **kwargs):
    if 'frontier' in url:
        return dict(problemId=ROOT,leaves=[dict(node=LEAF)])
    target=kwargs['problem']
    i=[ROOT,MID,LEAF].index(target)+1
    note=dict(id=i,handle='author',at='utc',note='DONE: unchecked')
    return dict(problem=target,boardEnabled=False,notes=[note,note],last_note=i)


class TestNotes(unittest.TestCase):
    def test_snapshots(self):
        with tempfile.TemporaryDirectory() as directory, patch.object(desk.lts,'get',side_effect=fake) as get:
            cache=Path(directory)
            data=desk.collect([ROOT,LEAF],cache=cache)
            self.assertEqual([n['id'] for n in data['notes']],[1,2,3])
            self.assertNotIn('unchecked',desk.summary(data))
            self.assertEqual(desk.collect([ROOT],cache=cache),data)
            self.assertEqual(desk.collect([ROOT],True,1,cache)['notes'],data['notes'][1:])
            self.assertEqual(get.call_count,4)

    def test_partial(self):
        with tempfile.TemporaryDirectory() as directory, patch.object(desk.lts,'get',side_effect=ValueError()):
            d=desk.collect([LEAF],cache=Path(directory))
            self.assertEqual(len(d['unavailable']),4)
            self.assertFalse(d['boards'])

    def test_foreign(self):
        with tempfile.TemporaryDirectory() as directory, patch.object(desk.lts,'get',return_value=dict(
                problemId=ROOT,leaves=[dict(node='Other.R1.H1')],problem='Other',notes=[])):
            d=desk.collect([ROOT],cache=Path(directory))
            self.assertEqual(d['unavailable'],['frontier '+ROOT,'board '+ROOT])

    def test_bad_target(self):
        for s in ('../foo','test?x','P.p.R1.H1.extra',''):
            with self.assertRaises(ValueError):
                desk.path(s)
