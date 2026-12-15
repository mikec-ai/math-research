from pathlib import Path
import gzip
E=[tuple(map(int,l.split())) for l in open('smooth.txt')]
assert E==sorted(E,key=lambda e:(e[3],e))
best={}
for line in open('both'):
 _,*ids=map(int,line.split())
 for i,j in enumerate(ids,1):
  if i not in best or j<best[i][0]:best[i]=(j,ids)
used={id(row):row for _,row in best.values()}
with gzip.GzipFile('packing.txt.gz',mode='wb',mtime=0) as f:
 for ids in used.values():
  f.write((' '.join(' '.join(map(str,E[i])) for i in ids)+'\n').encode())
print(len(used),len(best))
