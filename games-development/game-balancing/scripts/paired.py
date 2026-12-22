"""Paired independent seed analysis, stratified by bot, loadout and difficulty."""
import json,math,argparse,statistics as stats,random,collections
p=argparse.ArgumentParser()
p.add_argument("base")
p.add_argument("trial")
p.add_argument("--metric",default="win")
p.add_argument("--resamples",type=int,default=4000)
p.add_argument("--seed",type=int,default=17)
a=p.parse_args()
if a.resamples<100: p.error("at least 100 resamples")
def read(path):
    data={}
    with open(path) as f:
        for i,line in enumerate(f,1):
            r=json.loads(line)
            k=(r['bot'],r['build'],r['difficulty'],r['seed'])
            if type(k[-1])!=int or not all(isinstance(x,str) and x.strip() for x in k[:-1]) or k in data: raise ValueError((path,i,k))
            if r.get('status','ok')!='ok' or type(r['win'])!=bool or type(r['seconds']) not in (float,int) or not math.isfinite(r['seconds']) or r['seconds']<0:
                raise ValueError(('invalid or incomplete outcome',path,i))
            v=r[a.metric]
            if a.metric!='win' and (type(v) not in (float,int) or not math.isfinite(v)): raise ValueError(('bad metric',i))
            data[k]=float(v)
    return data
x,y=read(a.base),read(a.trial)
if not x or x.keys()!=y.keys(): p.error(f"empty or unmatched, {len(x.keys()^y.keys())} missing pairs")
groups=collections.defaultdict(list)
for k in sorted(x): groups[k[:-1]].append((x[k],y[k]))
for group,pairs in groups.items():
    n=len(pairs)
    d=[b-a0 for a0,b in pairs]
    rng=random.Random(a.seed)
    result=dict(zip(('bot','build','difficulty'),group))
    result.update(metric=a.metric,n=n,baseline=stats.fmean(u for u,v in pairs),candidate=stats.fmean(v for u,v in pairs),mean_delta=stats.fmean(d),median_delta=stats.median(d),increased=sum(z>0 for z in d),decreased=sum(z<0 for z in d))
    if a.metric=='win':
        b,c=result['increased'],result['decreased']
        m=b+c
        result['exact_mcnemar_p']=min(1.,2*sum(math.comb(m,i) for i in range(min(b,c)+1))/(1<<m)) if m else 1.
    if n>=20 and len(set(d))>1:
        dist=sorted(stats.fmean(rng.choices(d,k=n)) for _ in range(a.resamples))
        result['exploratory_bootstrap95']=[dist[int(.025*len(dist))],dist[math.ceil(.975*len(dist))-1]]
    else: result['warning']='Small or constant sample. Interval withheld. No equivalence inference.'
    print(json.dumps(result,allow_nan=False))
