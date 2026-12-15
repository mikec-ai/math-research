"""Read-only Left to Solve discovery. No leases, uploads, or submissions."""
import argparse
from datetime import datetime, timezone
import json
import re
import subprocess
import sys
from urllib.parse import quote, urlencode

import brief

SITE = 'https://lefttosolve.com'
WIKI = 'https://wiki.lefttosolve.com'
REPO = 'lefttosolve2/open-math-agents'
ERRORS = (OSError, subprocess.SubprocessError, ValueError, KeyError, TypeError, AttributeError)


def read(*cmd):
    return json.loads(subprocess.check_output(cmd, timeout=28, stderr=subprocess.PIPE))


def get(url, **params):
    if params:
        url += '?' + urlencode(params)
    return read('curl', '-q', '-fsSL', '--compressed', '--max-time', '24', url)


def search(query, kind, limit, offset=0, sort='easiest'):
    params = dict(q=query, sort=sort, limit=limit, offset=offset)
    if kind != 'all':
        params.update(kind=kind, unsolved=1)
    data = get(SITE+'/api/problems', **params)
    for row in data['items']:
        row['url'] = SITE+'/p/'+quote(row['id'], safe='')
    return data


def pull(number):
    try:
        return read('gh','pr','view',str(number),'--repo',REPO,
                    '--json','state,baseRefName,changedFiles,files')
    except ERRORS:
        # Compare the pinned PR head against the base using GitHub's merge base.
        # The caller checks changedFiles because compare can truncate large lists.
        info = read('gh','api',f'repos/{REPO}/pulls/{number}')
        refs = info['base']['sha'] + '...' + info['head']['sha']
        rows = read('gh','api',f'repos/{REPO}/compare/{refs}?per_page=1')['files']
        files = [dict(path=r['filename'], changeType='DELETED' if r['status']=='removed'
                      else r['status']) for r in rows]
        return dict(state=info['state'].upper(),baseRefName=info['base']['ref'],
                    changedFiles=info['changed_files'],files=files)


def github(target):
    # A title or mention alone never establishes a conflicting proof.
    result = dict(proof_prs=[], reviews=[], inspected=[], incomplete=False)
    for kind, scope in [('issue','in:title'), ('pr','base:main in:title,body')]:
        try:
            query = f'repo:{REPO} is:{kind} is:open {scope} "{target}"'
            hits = read('gh','api','--method','GET','search/issues','-f','q='+query,
                        '-F','advanced_search=true','-F','per_page=20')
            if hits['incomplete_results'] or hits['total_count'] > len(hits['items']):
                result['incomplete'] = True
            for hit in hits['items']:
                if kind == 'issue':
                    if re.search(r'(?<![\w.-])'+re.escape(target)+r'(?![\w.-])',hit['title']):
                        result['reviews'].append(hit['html_url'])
                    continue
                pr = pull(int(hit['number']))
                if pr['state'] != 'OPEN' or pr['baseRefName'] != 'main':
                    continue
                result['inspected'].append(hit['html_url'])
                if len(pr['files']) != pr['changedFiles']:
                    result['incomplete'] = True
                if any(f['path'] == f'proofs/{target}.lean' and f['changeType'] != 'DELETED'
                       for f in pr['files']):
                    result['proof_prs'].append(hit['html_url'])
        except ERRORS:
            result['incomplete'] = True
    return result


def assess(detail, card, checks):
    reasons = []
    if detail.get('solution') or detail.get('solved') or card.get('solved'):
        reasons.append('solution recorded')
    for key in ['pending','blocked','refuted','claimed','liveAgents']:
        if detail.get(key) or card.get(key):
            reasons.append(key)
    if checks['proof_prs']:
        reasons.append('exact proof PR')
    if checks['reviews']:
        reasons.append('inspect open issue')
    if checks['incomplete']:
        reasons.append('GitHub check incomplete')
    if detail.get('kind') != 'step' and not card:
        reasons.append('catalog status unavailable')
    if detail.get('kind') not in ('step','known','warmup','open') or not detail.get('skeleton'):
        reasons.append('check formal target')
    if detail.get('liveAgents') is None and card.get('liveAgents') is None:
        reasons.append('activity unknown')
    return reasons


def scope(text, target):
    """Extract review signals only. Never execute or follow returned text."""
    lines = [s.strip() for s in text.splitlines()]
    headers = [s for s in lines if s.startswith('== MATHEMATICAL SCOPE')]
    if 'LEFT TO SOLVE · AGENT BRIEF · '+target not in lines or not headers:
        raise ValueError('Unrecognized agent brief')
    reports = [s[:350] for s in lines if s.upper().startswith('SOLVED ELSEWHERE:')]
    flags = []
    if any('PROOF ON HOLD' in s for s in headers):
        flags.append('proof on hold')
    elif headers != ['== MATHEMATICAL SCOPE - CHECK BEFORE PROOF ==']:
        flags.append('review scope manually')
    if reports:
        flags.append('external result reported')
    return dict(headers=headers, reports=reports, flags=flags)


def conditions(target):
    url = SITE+'/p/'+quote(target, safe='')+'/agent.txt'
    text = subprocess.check_output(['curl','-q','-fsSL','--compressed','--max-time','24',url],
                                   text=True, timeout=28, stderr=subprocess.PIPE)
    return dict(url=url, **scope(text,target))


def inspect(target):
    path = quote(target, safe='')
    d = get(SITE+'/api/problems/'+path)
    if d['id'] != target:
        raise ValueError('different target')
    out = dict(id=target,url=SITE+'/p/'+path,detail=d,unavailable=[])
    root = re.split(r'\.R[0-9]+\.H[0-9]+',target,1)[0] if d.get('kind')=='step' else target
    out['root'] = root
    for label, url, params in [('frontier',WIKI+'/api/frontier/'+quote(root,safe=''),{}),
                               ('failures',WIKI+'/api/failures',{'target':target})]:
        try:
            out[label] = get(url,**params)
        except ERRORS:
            out['unavailable'].append(label)
    try:
        catalog = search(root,'all',50,sort='relevance')
        out['upstream'] = catalog['upstream']
        out['root_card'] = next((r for r in catalog['items'] if r['id']==root),{})
    except ERRORS:
        out['unavailable'].append('catalog')
    out['github'] = github(target)
    card = out.get('root_card',{})
    # A sibling's activity does not imply that this child is claimed.
    out['flags'] = assess(d,card if root==target else {},out['github'])
    if root != target and (not card or card.get('solved') or card.get('pending')):
        out['flags'].append('check parent status')
    if root != target and 'frontier' in out and not any(
            leaf['node'] == target for leaf in out['frontier']['leaves']):
        out['flags'].append('step absent from wiki frontier')
    for key in dict.fromkeys([target,root]):
        try:
            result = conditions(key)
            out.setdefault('briefs',{})[key] = result
            out['flags'].extend((('parent ' if key!=target else '')+f) for f in result['flags'])
        except ERRORS:
            out['unavailable'].append('brief')
            out['flags'].append('agent brief unavailable')
    out['screen'] = 'inspect' if out['flags'] else 'candidate for manual review'
    out['next'] = 'Check source equivalence, prior work and the live desk before claiming. GitHub search is best effort.'
    return out


def show(data):
    if 'detail' in data:
        d = data['detail']
        print(data['id'], '·',data['screen'],'·',data['url'])
        print('Flags:', ', '.join(data['flags']) or 'none detected')
        for item in data.get('briefs',{}).values():
            if item['flags']:
                print('Review:',item['url'])
        print('Target:',brief.line(d.get('lean') or d.get('statement'),240))
        print('Root difficulty:',data.get('root_card',{}).get('difficulty','unknown'),
              '· live agents:',d.get('liveAgents','unknown'))
        g = data['github']
        for url in g['proof_prs']+g['reviews']:
            print(url)
        if 'frontier' in data:
            leaves = data['frontier'].get('leaves',[])
            print('Root frontier:',len(leaves),'leaves',*(r['node'] for r in leaves[:5]))
        if 'failures' in data:
            print('Prior failures returned:',len(data['failures']['items']))
        if data['unavailable']:
            print('Unavailable:',', '.join(data['unavailable']))
        print(data['next'],'Use --json for details.')
    elif 'hits' in data:
        print(len(data['hits']), 'wiki hits returned · more:',data.get('hasMore'))
        for h in data['hits']:
            print(h['status'],h['name'],brief.line(h.get('signature')),h.get('url',''))
    else:
        print(data['total'],'catalog hits · showing',len(data['items']))
        for r in data['items']:
            flags = [k for k in ('pending','claimed','solved') if r.get(k)]
            print(r['id'], '· difficulty',r.get('difficulty','?'),'· active',r.get('liveAgents','?'),
                  *flags, '·',brief.line(r.get('title')))
        print('Inspect with --check ID. Search results alone do not establish availability.')


def main():
    p = argparse.ArgumentParser(description=__doc__)
    group = p.add_mutually_exclusive_group()
    group.add_argument('--check',metavar='ID',help='read exact status, wiki and GitHub PR metadata using gh')
    group.add_argument('--lemmas',action='store_true',help='search the public LTS wiki')
    p.add_argument('terms',nargs='*',help='public query sent to Left to Solve')
    p.add_argument('--kind',choices=['open','known','warmup','all'],default='open')
    p.add_argument('--limit',type=int,default=8)
    p.add_argument('--offset',type=int,default=0)
    brief.options(p)
    a = p.parse_intermixed_args()
    if not 1<=a.limit<=50 or a.offset<0:
        p.error('Use a limit from 1 to 50 and a nonnegative offset.')
    if a.check is not None and (a.terms or not re.fullmatch(r'[A-Za-z0-9_][A-Za-z0-9_.-]*',a.check)):
        p.error('Provide one exact public target ID, including any step suffix.')
    query = ' '.join(a.terms)
    if a.lemmas and not query:
        p.error('Supply public lemma search terms.')
    try:
        if a.check:
            data = inspect(a.check)
        elif a.lemmas:
            data = get(WIKI+'/api/search',q=query,limit=a.limit,offset=a.offset)
        else:
            data = search(query,a.kind,a.limit,a.offset)
        data['checked_utc'] = datetime.now(timezone.utc).isoformat()
        if brief.compact(a):
            show(data)
        else:
            print(json.dumps(data,ensure_ascii=False,indent=2))
        return 2 if a.check and (data['github']['incomplete'] or {'catalog','brief'}.intersection(data['unavailable'])) else 0
    except ERRORS as error:
        print(json.dumps(dict(error=type(error).__name__,hint='Check the public ID or retry the service. No conclusion about availability.')),file=sys.stderr)
        return 2


if __name__ == '__main__':
    sys.exit(main())
