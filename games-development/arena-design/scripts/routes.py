"""Directed route audit. Edges are [from,to,metres,fixed seconds,required ability]."""
import json,sys,heapq,math,argparse
p=argparse.ArgumentParser()
p.add_argument('file')
p.add_argument('--speed',type=float,default=5)
p.add_argument('--ability',action='append',default=[])
a=p.parse_args()
if not math.isfinite(a.speed) or a.speed<=0:p.error('positive speed required')
with open(a.file) as f: data=json.load(f)
def distances(reverse):
    adj={}
    for x,y,m,t,gate in data['edges']:
        if any(not math.isfinite(v) or v<0 for v in (m,t)): raise ValueError('bad cost')
        if gate and gate not in a.ability:continue
        if reverse:x,y=y,x
        adj.setdefault(x,[]).append((y,m/a.speed+t))
    q=[(0,data['start'])]
    d={}
    while q:
        cost,x=heapq.heappop(q)
        if x in d:continue
        d[x]=cost
        for y,w in adj.get(x,[]):heapq.heappush(q,(cost+w,y))
    return d
out,back=distances(False),distances(True)
for k in data['goals']:
    print(k,'outbound s',out.get(k,'unreachable'),'return s',back.get(k,'unreachable'))
