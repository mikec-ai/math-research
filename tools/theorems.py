"""Find local audited names and external paper candidates. Never executes Lean."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
URL = 'https://google-deepmind.github.io/formal-papers/data/catalog/opensource.json'


def papers(data):
    try:
        rows = json.loads(data)
    except json.JSONDecodeError:
        rows = [json.loads(line) for line in data.splitlines() if line.strip()]
    if isinstance(rows, dict):
        rows = [rows]
    for row in rows:
        repo, path = row['repo_name'], row['repo_subdir']
        if not re.fullmatch(r'formal-papers-[a-zA-Z0-9-]+', repo) or '..' in path:
            continue
        yield dict(status='external candidate', title=row['title'], id=row['slug'],
                   tier=row.get('axiom_tier'), notes=row.get('errata_count'),
                   megatheorems=row.get('megatheorem_count'),
                   url=f'https://github.com/google-deepmind/{repo}/tree/main/{path}')


def matches(row, terms):
    title = ' '.join([row['title'],row['id']]).casefold()
    return all(t.casefold() in title for t in terms)


def bucket(slug, size):
    # Match the public Atlas static site's FNV-1a shard selection.
    h = 2166136261
    for byte in slug.encode('utf-8'):
        h = ((h ^ byte) * 16777619) & 0xffffffff
    return h % size


def atlas_data(path):
    base = 'https://google-deepmind.github.io/formal-papers/data/'
    return json.loads(subprocess.check_output(
        ['curl','-q','--max-time','60','-fsSL','--compressed',base+path]))


def declarations(slug, terms):
    manifest = atlas_data('manifest.json')
    n = bucket(slug, manifest['buckets']['abs'])
    data = atlas_data(f'abs/a_{n}.json')[slug]
    paper = data['paper']
    base = f"https://github.com/google-deepmind/{paper['repo_name']}/blob/main/{paper['repo_subdir']}"
    found = {}
    for group in data['aligned_statements']:
        for d in group.get('lean_decls') or []:
            if not d.get('fqn'):
                continue
            text = ' '.join(str(d.get(k) or '') for k in ('fqn','signature','docstring')).casefold()
            if all(t.casefold() in text for t in terms):
                row = {k:d.get(k) for k in ('fqn','kind','signature','module','line')}
                if row['module'] and row['line']:
                    row['url'] = base + row['module'].replace('.', '/') + '.lean#L' + str(row['line'])
                found[d['fqn']] = row
    return dict(status='external candidates from Atlas alignments', paper=paper['title'],
                match_count=len(found), coverage='Aligned declarations only. See package for unlisted lemmas.',
                package=base.replace('/blob/main/', '/tree/main/'),
                built_at=manifest.get('built_at'), atlas_tag=paper.get('pinned_tag'),
                tier=paper.get('axiom_tier'), megatheorems=paper.get('megatheorem_count'),
                notes=paper.get('errata_count'),
                imports=[item['module'] for item in data.get('paperlib_imports', [])],
                matches=list(found.values()))


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('terms', nargs='*')
    group = p.add_mutually_exclusive_group()
    group.add_argument('--catalog', type=Path, help='JSON or JSONL from the public Atlas')
    group.add_argument('--atlas', action='store_true', help='fetch public catalog, no search terms sent')
    group.add_argument('--paper', metavar='SLUG', help='inspect Atlas declarations for one catalog ID')
    args = p.parse_args()
    if args.paper:
        try:
            result = declarations(args.paper, args.terms)
        except (KeyError, TypeError, ValueError, OSError, subprocess.SubprocessError, ZeroDivisionError):
            p.error('Atlas entry unavailable. Use the exact catalog slug or inspect the paper repository.')
        print(json.dumps(result, ensure_ascii=False, indent=2))
        return
    if not args.terms:
        p.error('Provide search terms or --paper SLUG.')
    audited = ROOT/'unique-sums/declarations.txt'
    rows = [dict(status='local replay list', title=name, id=name)
            for name in audited.read_text().splitlines()]
    result = {}
    if args.catalog or args.atlas:
        data = (args.catalog.read_bytes() if args.catalog else
                subprocess.check_output(['curl','--max-time','60','-fsSL','--compressed',URL]))
        result['catalog_sha256'] = hashlib.sha256(data).hexdigest()
        rows.extend(papers(data))
    result['matches'] = [r for r in rows if matches(r,args.terms)]
    print(json.dumps(result, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    main()
