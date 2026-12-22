"""Verify a batch manifest, optionally compare exact outcomes for a replay."""
import sys,pathlib,json,hashlib
from batch import check
def load(path):
    f=pathlib.Path(path)
    m=json.loads(pathlib.Path(path+'.logs','manifest.json').read_text())
    if m.get('sha256')!=hashlib.sha256(f.read_bytes()).hexdigest(): raise ValueError('modified or incomplete batch')
    runs=[json.loads(line) for line in f.read_text().splitlines()]
    keys=[check(row) for row in runs]
    if not keys or len(set(keys))!=len(keys) or len(keys)!=m['completed'] or keys!=list(map(tuple,m['cases'])): raise ValueError('case mismatch')
    print(path,m['engine'],len(keys),'complete')
    return dict(zip(keys,runs))
first=load(sys.argv[1])
if len(sys.argv)>2:
    second=load(sys.argv[2])
    for k in sorted(first.keys()|second.keys()):
        if first.get(k)!=second.get(k): sys.exit('first different result '+repr(k))
    print('Identical outcome rows. Check state traces separately.')
