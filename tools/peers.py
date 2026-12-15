"""Live peer activity, separate from checked evidence and independent of model names."""
import json, os, re, subprocess
from collections import defaultdict


def project(rows, edges):
    notes = {r["id"]: r for r in rows if r["id"].startswith("peer-notes/")}
    refs = defaultdict(set)
    targets = defaultdict(set)
    for e in edges:
        src, dst = e["from"], e["to"]
        if src in notes and dst.startswith("proof-attempts/"):
            targets[src].add(dst)
        if dst in notes and src != dst:
            refs[dst].add((src, e["text"]))
    return [dict(id=k, title=r["title"], author=r.get("contributor") or (r.get("generated") or {}).get("by","unknown"),
                 last_writer=(r.get("generated") or {}).get("by","unknown"),
                 attempts=sorted(targets[k]), cited_by=sorted(refs[k]))
            for k,r in sorted(notes.items())]


def activity(board):
    def cli(*args):
        return json.loads(subprocess.check_output(
            ['superbee',*args,'--dir',str(board),'--json'],
            env=dict(os.environ, SUPERBEE_NO_AUTOPULL='1'), timeout=12))
    rows = cli('list','--limit','0','--fields','generated')['docs']
    for row in rows:
        if row['id'].startswith('peer-notes/'):
            doc = cli('doc','read',row['id'])
            match = re.match(r'Unreviewed contribution by ([A-Za-z0-9_./-]+) at ', doc.get('body',doc.get('body_preview','')))
            if match:
                row['contributor'] = match[1]
    return project(rows,cli('link','list','--limit','0')['edges'])


def render(rows):
    for r in rows:
        refs = ", ".join(f"{src} [{relation}]" for src,relation in r["cited_by"])
        print(f'  {r["id"]} · {r["author"]} · {r["title"]}')
        if refs:
            print("    Cited by " + refs)
        if not r['attempts']:
            print("    No linked attempt.")
