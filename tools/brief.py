"""Small agent views over the existing JSON and Superbee interfaces."""
import json
import sys


def options(parser):
    group = parser.add_mutually_exclusive_group()
    group.add_argument('--brief', action='store_true', help='compact rows with next steps')
    group.add_argument('--json', '--full', dest='full', action='store_true',
                       help='complete JSON including provenance')


def compact(args):
    return args.brief or (not args.full and sys.stdout.isatty())


def line(value, width=110):
    text = ' '.join(str(value or '').split())
    return text if len(text) <= width else text[:width-1] + '…'


def results(data, args):
    if not compact(args):
        print(json.dumps(data, ensure_ascii=False, indent=2))
        return
    rows = data['matches']
    if data.get('unavailable'):
        print('Unavailable:', ', '.join(data['unavailable']), '· retry with --source or --json')
    count = len(rows)
    unit = 'result' if count == 1 else 'results'
    print(f"{count} {unit} · {data.get('status', 'discovery')} · showing {min(8,len(rows))}")
    if 'coverage' in data:
        print(data['coverage'], data['package'])
    for r in rows[:8]:
        if 'fqn' in r:
            print(r['kind'], line(r['fqn']), '·', line(r.get('signature')))
        elif 'source' in r:
            print(r['source'], line(r['title']), r['url'])
        elif r['status'] == 'local replay list':
            print('local',r['id'])
        else:
            print(r['id'], line(r['title']), '·', r['tier'])
    if not rows:
        print('Try fewer terms or check the source directly.')
    elif 'catalog_sha256' in data:
        print('Inspect with --paper SLUG. Use --json for all matches and metadata.')
    else:
        print('Use --json for full records and links.')


def board_view(rows, attempt=None):
    plans = [r for r in rows if r.get('outcome') == 'planned']
    notes = [r for r in rows if r['id'].startswith('peer-notes/')]
    notes.sort(key=lambda r: (r['id'].startswith(f'peer-notes/{attempt}/'),
                              (r.get('generated') or {}).get('at','')), reverse=True)
    print(f'{len(rows)} records · {len(plans)} planned · {len(notes)} peer notes')
    for r in plans[:12]:
        print('plan',r['id'],line(r.get('title')))
    for r in notes[:8]:
        print('note',r['id'],line(r.get('title'),72))
    detail = 'all peer links' if attempt else 'the complete report'
    print('Showing', min(12,len(plans)), 'plans and', min(8,len(notes)),
          'notes. Read by ID with superbee doc read ID on this board. Use --json for', detail + '.')
