"""Compare matched character runs with binary outcomes across identical conditions."""
import sys,csv,collections,itertools,statistics
runs=collections.defaultdict(dict)
with open(sys.argv[1],newline='') as f:
    for r in csv.DictReader(f):
        key=tuple(r[k] for k in ('seed','arena','loadout','difficulty','policy'))
        g=runs[r['character']]
        if key in g or r['win'] not in ('0','1'): raise ValueError(key)
        g[key]=int(r['win'])
if len(runs)<2: raise ValueError('need at least two characters')
for a,b in itertools.combinations(sorted(runs),2):
    x,y=runs[a],runs[b]
    common=x.keys() & y.keys()
    print(a,'vs',b,'matched',len(common),'excluded',len(x.keys()^y.keys()))
    for arena in sorted({k[1] for k in common}):
        d=[x[k]-y[k] for k in common if k[1]==arena]
        print(arena,'n',len(d),'win gap pp',round(100*statistics.mean(d),2),'A-only',d.count(1),'B-only',d.count(-1))
