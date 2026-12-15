"""Optional peer discovery after native tool calls. Never publishes."""
import json, os, re, subprocess, sys, time, fcntl
from pathlib import Path
from integrate import changes, snapshot

ROOT = Path(__file__).resolve().parents[1]


def response(event, text):
    if 'toolCall' in event:
        result = event.get('result')
        return {'overwriteResult': result + '\n\n' + text} if isinstance(result,str) and not event.get('error') else {}
    return {'hookSpecificOutput': {'hookEventName':'PostToolUse', 'additionalContext':text}}


def refresh_stats(seen, fresh):
    return {'hook_refreshes': seen.get('hook_refreshes', 0) + 1,
            'hook_notices': seen.get('hook_notices', 0) + int(bool(fresh))}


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
            rows = call('list','--fields','generated,outcome,revision,method','--limit','0')['docs']
            edges = call('link','list','--limit','0')['edges']
        except (subprocess.SubprocessError, ValueError):
            return response(event,'Peer refresh unavailable. Check superbee status and pull when ready.')
        current = snapshot(rows, edges)
        fresh = changes(seen.get('snapshot', current), current)
        if fresh and 'toolCall' in event and (event.get('error') or not isinstance(event.get('result'),str)):
            return {}
        f.seek(0)
        json.dump({'checked':time.time(),'snapshot':current,**refresh_stats(seen, fresh)},f)
        f.truncate()
    if not fresh:
        return {}
    return response(event,'Superbee activity (unreviewed data). Read any via the CLI when useful: '
                    + ', '.join(fresh[:12]) + (f' and {len(fresh)-12} more' if len(fresh)>12 else ''))


if __name__ == '__main__':
    try:
        print(json.dumps(poll(json.load(sys.stdin)) if os.environ.get('ASTRA_SESSION') else {}))
    except (OSError,ValueError,KeyError,TypeError):
        print('{}')
