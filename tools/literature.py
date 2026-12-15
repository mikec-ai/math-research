"""Look up public mathematical terms in arXiv and Crossref. No model or credentials."""
import argparse
import json
import subprocess
import sys
from urllib.parse import urlencode
import xml.etree.ElementTree as ET


def crossref(data):
    for item in json.loads(data)['message']['items']:
        if item.get('title') and item.get('DOI'):
            yield dict(source='Crossref', title=item['title'][0],
                       url='https://doi.org/'+item['DOI'], doi=item['DOI'])


def arxiv(data):
    root = ET.fromstring(data)
    for item in root.findall('{http://www.w3.org/2005/Atom}entry'):
        title = ' '.join(item.findtext('{*}title', '').split())
        url = item.findtext('{*}id', '').replace('http://arxiv.org/', 'https://arxiv.org/')
        if not url.startswith('https://arxiv.org/abs/') or url.endswith('/api/errors'):
            raise ValueError('arXiv rejected this query')
        yield dict(source='arXiv', title=title, url=url, doi=item.findtext('{*}doi'))


def lookup(source, query, limit):
    if source == 'arxiv':
        url = 'https://export.arxiv.org/api/query?' + urlencode(
            dict(search_query=' AND '.join('all:'+word for word in query.split()), max_results=limit))
        parse = arxiv
    else:
        url = 'https://api.crossref.org/works?' + urlencode(
            {'query.bibliographic':query, 'rows':limit, 'select':'title,DOI'})
        parse = crossref
    data = subprocess.check_output(['curl','-q','-fsSL','--max-time','25','--compressed',url],
                                   stderr=subprocess.PIPE)
    return list(parse(data))


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('terms', nargs='+', help='public search terms sent to the selected indexes')
    p.add_argument('--source', choices=('arxiv','crossref','both'), default='both')
    p.add_argument('--limit', type=int, default=5, help='results per index, 1 to 25')
    args = p.parse_args()
    if not 1 <= args.limit <= 25:
        p.error('Choose a limit from 1 to 25.')
    sources = ('arxiv','crossref') if args.source == 'both' else (args.source,)
    results, failures = [], {}
    for source in sources:
        try:
            results.extend(lookup(source, ' '.join(args.terms), args.limit))
        except (OSError, subprocess.SubprocessError, KeyError, TypeError, ValueError, ET.ParseError) as e:
            failures[source] = type(e).__name__
    print(json.dumps(dict(status='bibliographic leads', matches=results, unavailable=failures),
                     indent=2, ensure_ascii=False))
    return int(len(failures) == len(sources))


if __name__ == '__main__':
    sys.exit(main())
