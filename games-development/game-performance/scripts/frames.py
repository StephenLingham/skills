"""Nearest-rank frame percentiles. One CSV per matched capture."""
import argparse, csv, math
p=argparse.ArgumentParser()
p.add_argument('files',nargs='+')
p.add_argument('--fps',type=float,default=60)
a=p.parse_args()
if not math.isfinite(a.fps) or a.fps<=0: p.error('positive fps required')
budget=1000/a.fps
for path in a.files:
    with open(path,encoding='utf-8-sig',newline='') as f:
        rows=list(csv.DictReader(f))
    values=[float(r['frame_ms']) for r in rows]
    if not values or any(not math.isfinite(v) or v<=0 for v in values): p.error('invalid frame times')
    worst=values.index(max(values))
    values.sort()
    n=len(values)
    print(path,'frames',n,'p50/p95/p99/max ms',*[round(values[math.ceil(n*q)-1],3) for q in (.5,.95,.99,1)])
    print('over budget',sum(v>budget for v in values),'worst row (1-based)',worst+1,{k:rows[worst][k] for k in ('enemies','projectiles') if k in rows[worst]})
    if n<100: print('Short trace: collect more frames for tail analysis.')
