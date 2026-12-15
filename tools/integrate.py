"""Read-only campaign briefing. Refresh with tools/refresh-board first."""
import argparse
import brief
import math_graph
from collections import Counter, defaultdict
import json
from pathlib import Path
import re
import subprocess

from peers import activity
from feedback import report

ROOT = Path(__file__).resolve().parents[1]


def snapshot(rows, edges):
    """Track document edits and relationship changes, including removals."""
    links = defaultdict(list)
    for e in edges:
        links[e['from']].append((e['text'], e['to']))
    return {r['id']: json.dumps([r, sorted(links[r['id']])], sort_keys=True) for r in rows}


def changes(before, after):
    return [f"{'removed' if k not in after else 'new' if k not in before else 'edited'} {k}"
            for k in sorted(set(before) | set(after)) if before.get(k) != after.get(k)]


def summarize(notes, lessons):
    by_model = defaultdict(Counter)
    for r in notes:
        counts = by_model[r['author']]
        counts['notes'] += 1
        counts['cited_notes'] += bool(r['cited_by'])
        counts['linked_reviews'] += sum(src.startswith('research-observations/') for src, _ in r['cited_by'])
    credited = set()
    for r in lessons:
        key = (r['model'],r['observation'])
        if key not in credited:
            by_model[r['model']]['reviewed_observations'] += 1
            credited.add(key)
    return dict(by_model)


def briefing(board):
    rows = json.loads(subprocess.check_output(['superbee','list','--dir',str(board),'--limit','0',
        '--fields','outcome,revision,method,generated','--json']))['docs']
    attempts = [r for r in rows if r['id'].startswith('proof-attempts/')]
    notes = activity(board)
    lessons = report(directory=board)
    missing = []
    for rev in sorted({r.get('revision','') for r in attempts}):
        if not re.fullmatch('[0-9a-f]{40}',rev):
            continue
        refs = subprocess.run(['git','branch','-r','--contains',rev],cwd=ROOT,
                              text=True,capture_output=True)
        if refs.returncode or not refs.stdout.strip():
            missing.append(rev)
    return dict(math_graph=math_graph.read(board),planned=[{'id':r['id'],'method':r['method']} for r in attempts if r['outcome']=='planned'],
                no_fetched_remote_ref=missing,discussion=notes,lesson_records=lessons,
                participation=summarize(notes,lessons),
                unreferenced=[r['id'] for r in notes if not r['cited_by']])


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--dir', type=Path, default=ROOT/'.superbee')
    brief.options(p)
    args = p.parse_args()
    if brief.compact(args):
        rows = json.loads(subprocess.check_output(['superbee','list','--dir',str(args.dir),
            '--limit','0','--fields','outcome,generated','--json']))['docs']
        brief.board_view(rows)
        math_graph.show(math_graph.read(args.dir))
    else:
        print(json.dumps(briefing(args.dir), indent=2, ensure_ascii=False))
