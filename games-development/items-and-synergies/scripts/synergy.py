"""Matched factorial outcomes. Higher is better. Positive lift means super-additive."""
import csv,sys,statistics,math
groups={}
with open(sys.argv[1],newline='') as f:
    for row in csv.DictReader(f):
        k=row['context'],row['seed']
        case=row['kit']
        v=float(row['score'])
        if not math.isfinite(v) or case in groups.setdefault(k,{}) or case not in ('base','A','B','AB'):
            raise ValueError((k,case))
        groups[k][case]=v
if not groups: raise ValueError('no data')
results={}
for (ctx,seed),g in groups.items():
    if len(g)!=4: raise ValueError(('missing arm',ctx,seed))
    lift=g['AB']-g['A']-g['B']+g['base']
    results.setdefault(ctx,[]).append(lift)
for ctx,a in results.items():
    print(ctx,'matched sets',len(a),'mean additive lift',round(statistics.mean(a),4),'range',min(a),max(a))
