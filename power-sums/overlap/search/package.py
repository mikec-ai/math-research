"""Package nonnegative weights. Input and output paths are relative to scratch."""
import gzip
from pathlib import Path
import struct
rows = [tuple(map(int,l.split())) for l in open("rows")]
files = sorted(Path("mix").iterdir(),key=lambda p:int(p.name))
with gzip.GzipFile("weights.gz","wb",mtime=0,compresslevel=4) as f:
    f.write(struct.pack("<I",len(rows)))
    for b,*e in rows:
        f.write(struct.pack("<B"+"I"*len(e),b,*e))
    for file in files:
        pairs = [tuple(map(int,l.split())) for l in file.open()]
        f.write(struct.pack("<II",int(file.name),len(pairs)))
        for i,w in pairs:
            f.write(struct.pack("<II",i,w))
