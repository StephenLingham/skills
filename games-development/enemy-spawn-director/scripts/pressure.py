"""Discrete one-second budget probe. Fixed lifetimes proxy kill speed, no spatial model."""
import argparse,json,random,math,collections
p=argparse.ArgumentParser()
p.add_argument('config')
p.add_argument('--seed',type=int,default=1)
p.add_argument('--seconds',type=int,default=150)
p.add_argument('--life',type=int,default=6)
p.add_argument('--cap',type=int,default=30)
a=p.parse_args()
with open(a.config) as f: cfg=json.load(f)
waves,roles=cfg['waves'],cfg['roles']
if min(a.life,a.seconds,a.cap)<1 or not waves or not roles: p.error('empty scenario')
last=-1
for start,income,limit in waves:
    if not all(type(x)==int for x in (start,income,limit)) or start<=last or income<0 or limit<1: p.error('invalid wave')
    last=start
if waves[0][0]!=0: p.error('start at zero')
for row in roles.values():
    if len(row)!=3 or any(type(x)!=int or x<=0 for x in row): p.error('invalid role')
rng=random.Random(a.seed)
live=[]
bank=0
for sec in range(a.seconds):
    start,income,limit=max(w for w in waves if w[0]<=sec)
    if sec==start:
        bank=0
        peak=blocked=over=0
        counts=collections.Counter()
    live=[x for x in live if x[0]>sec]
    bank=min(limit,bank+income)
    threat=sum(roles[r][0] for _,r in live)
    over+=int(threat>limit)
    active=collections.Counter(r for _,r in live)
    while bank and len(live)<a.cap:
        options=[r for r,(cost,weight,cap) in roles.items() if cost<=min(bank,limit-threat) and active[r]<cap]
        if not options: break
        r=rng.choices(options,weights=[roles[r][1] for r in options])[0]
        bank-=roles[r][0]
        threat+=roles[r][0]
        live.append((sec+a.life,r))
        active[r]+=1
        counts[r]+=1
    blocked+=int(bank>0)
    peak=max(peak,threat)
    assert len(live)<=a.cap and all(active[r]<=roles[r][2] for r in roles)
    if sec+1==a.seconds or any(w[0]==sec+1 for w in waves):
        print(f'{start}-{sec}s peak={peak} limit={limit} carryover_over_limit_s={over} unspent_s={blocked} spawns={dict(counts)}')
