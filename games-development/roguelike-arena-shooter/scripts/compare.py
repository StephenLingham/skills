"""Compare paired JSONL runs. Deltas are candidate minus baseline."""
import sys,json,statistics,collections
from batch import check
def read(path):
    data={}
    with open(path) as f:
        for line in f:
            r=json.loads(line)
            k=check(r)
            if k in data: raise ValueError("duplicate case")
            data[k]=r
    return data
a,b=map(read,sys.argv[1:])
if not a or a.keys()!=b.keys(): raise ValueError("empty or unmatched cases")
groups=collections.defaultdict(list)
for k in a: groups[k[1:]].append(k)
for group,keys in sorted(groups.items()):
    def rate(d): return 100*statistics.mean(d[k]['win'] for k in keys)
    delta=statistics.median(b[k]['seconds']-a[k]['seconds'] for k in keys)
    print(*group,f"n={len(keys)} wins {rate(a):.1f}% -> {rate(b):.1f}% median paired duration delta {delta:+.2f}s")
