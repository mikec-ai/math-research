"""Offline discovery checks, including dispatch without provider calls."""
import io
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch
from urllib.parse import parse_qs, urlsplit

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT/'tools'))
import literature


class Literature(unittest.TestCase):
    def test_versioned_result_and_terms(self):
        data = b"""<feed xmlns="http://www.w3.org/2005/Atom" xmlns:a="http://arxiv.org/schemas/atom">
            <entry><id>http://arxiv.org/abs/2104.12711v3</id><title>Bose  Chowla</title>
            <a:doi>10.1016/j.jnt.2021.08.005</a:doi></entry></feed>"""
        with patch.object(subprocess, 'check_output', return_value=data) as fetch:
            rows = literature.lookup('arxiv','Bose Chowla',3)
        params = parse_qs(urlsplit(fetch.call_args.args[0][-1]).query)
        self.assertEqual(params['search_query'], ['all:Bose AND all:Chowla'])
        self.assertEqual(rows[0]['url'], 'https://arxiv.org/abs/2104.12711v3')
        self.assertEqual(rows[0]['doi'], '10.1016/j.jnt.2021.08.005')

    def test_partial_outage(self):
        data = json.dumps({'message':{'items':[{'title':['A'], 'DOI':'10.1/b'}]}})
        with patch.object(subprocess,'check_output',side_effect=[OSError(), data]), \
             patch.object(sys,'argv',['literature.py','example']), \
             patch.object(sys,'stdout',new_callable=io.StringIO) as out:
            self.assertEqual(literature.main(), 0)
        result = json.loads(out.getvalue())
        self.assertIn('arxiv', result['unavailable'])
        self.assertEqual(result['matches'][0]['url'], 'https://doi.org/10.1/b')

    def test_optional_resources_for_each_alias(self):
        with tempfile.TemporaryDirectory() as folder:
            for name in ['claude','agy']:
                stub = Path(folder)/name
                stub.write_text("""#!/usr/bin/env python3
import json,sys
if sys.argv[1]=='auth':
    print(json.dumps(dict(loggedIn=True,authMethod='claude.ai',apiProvider='firstParty',subscriptionType='max')))
elif sys.argv[1]=='usage':
    print(json.dumps(dict(command=dict(data=dict(groups=[dict(name='Gemini Models', buckets=[dict(remaining_fraction=1)])])))))
else:
    print(json.dumps(sys.argv[1:]))
""")
                stub.chmod(0o755)
            env = dict(os.environ, PATH=folder+os.pathsep+os.environ['PATH'])
            for alias in json.loads((ROOT/'tools/models.json').read_text()):
                command = [str(ROOT/'tools/astra-run'),alias,'--review','Try a proof.']
                args = json.loads(subprocess.check_output(command,cwd=ROOT,env=env))
                self.assertIn('settle the original target',args[-1])
                self.assertIn('park the route',args[-1])
                self.assertIn('tools/literature.py',args[-1])
                self.assertIn('tools/theorems.py',args[-1])
                self.assertTrue(args[-1].endswith('Try a proof.'))
                self.assertNotIn('--dangerously-skip-permissions',args)
