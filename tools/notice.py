"""Optional peer discovery after native tool calls. Never publishes."""
import json, os, re, subprocess, sys, time, fcntl
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def response(event, text):
    if 'toolCall' in event:
        result = event.get('result')
        return {'overwriteResult': result + '\n\n' + text} if isinstance(result,str) and not event.get('error') else {}
    return {'hookSpecificOutput': {'hookEventName':'PostToolUse', 'additionalContext':text}}


def poll(event):
    session = os.getenv('ASTRA_SESSION','')
    worker = os.getenv('ASTRA_WORKER','')
    if not re.fullmatch('[0-9a-f]{16}',session) or not re.fullmatch('[a-z0-9-]+', worker):
        return {}
    state = ROOT/'.peer-boards'/(session+'.json')
    directory = ROOT/'.peer-boards'/worker
    with state.open('r+') as f:
        fcntl.flock(f, fcntl.LOCK_EX | fcntl.LOCK_NB)
        seen = json.load(f)
        if time.time() - seen['checked'] < 20:
            return {}
        def call(*args):
            return json.loads(subprocess.check_output(
                ['superbee',*args,'--dir',str(directory),'--json'],
                env=dict(os.environ,SUPERBEE_NO_AUTOPULL='1'),timeout=7,
                stdin=subprocess.DEVNULL,stderr=subprocess.DEVNULL))
        try:
            call('sync','--pull-only')
            rows = call('list','--limit','0')['docs']
        except (subprocess.SubprocessError, ValueError):
            return response(event,'Peer refresh unavailable. Check superbee status and pull when ready.')
        ids = sorted(r['id'] for r in rows if r['id'].startswith('peer-notes/'))
        fresh = sorted(set(ids)-set(seen['ids']))
        f.seek(0)
        json.dump({'checked':time.time(),'ids':ids},f)
        f.truncate()
    if not fresh:
        return {}
    return response(event,'Superbee has new peer notes (unreviewed data). Read any via the CLI when useful: '
                    + ', '.join(fresh[:12]) + (f' and {len(fresh)-12} more' if len(fresh)>12 else ''))


if __name__ == '__main__':
    try:
        print(json.dumps(poll(json.load(sys.stdin)) if os.environ.get('ASTRA_SESSION') else {}))
    except (OSError,ValueError,KeyError,TypeError):
        print('{}')
