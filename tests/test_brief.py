from contextlib import redirect_stdout
from io import StringIO
import json
from pathlib import Path
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
import brief


class BriefTests(unittest.TestCase):
    def test_full_round_trip(self):
        cmd = [sys.executable,'-B',str(ROOT/'tools/theorems.py'),'Sidon']
        original = json.loads(subprocess.check_output(cmd))
        for flag in ['--json','--full']:
            self.assertEqual(json.loads(subprocess.check_output(cmd+[flag])), original)
        preview = subprocess.check_output(cmd+['--brief'],text=True)
        self.assertIn(str(len(original['matches']))+' results',preview)
        self.assertLessEqual(preview.count('local '),8)
        self.assertIn('--json',preview)
        self.assertIn('0 results',subprocess.check_output(cmd+['--brief','never-a-match'],text=True))

    def test_note_priority_and_limits(self):
        rows = [dict(id=f'peer-notes/b/n{i}',title='long\n'+'a'*300,
                     generated={'at':str(i)}) for i in range(10)]
        rows.append(dict(id='peer-notes/a/t',title='target'))
        with redirect_stdout(StringIO()) as out:
            brief.board_view(rows,'a')
        text = out.getvalue()
        self.assertIn('11 peer notes', text)
        self.assertEqual(text.count('note peer-notes/'),8)
        self.assertIn('a/t',text.splitlines()[1])
        self.assertIn('…',text)
        self.assertNotIn('a'*150,text)

    def test_unavailable_is_explicit(self):
        class Options:
            brief, full = True, False
        with redirect_stdout(StringIO()) as out:
            brief.results(dict(matches=[],unavailable={'arxiv':'timeout'}),Options())
        self.assertIn('Unavailable: arxiv',out.getvalue())
