"""Independent chests with optional hard pity. Compare exact expectation with observed streaks."""
from loot import odds, unique
import argparse, json, random, math
p=argparse.ArgumentParser()
p.add_argument('table')
p.add_argument('--tier',default='Rare')
p.add_argument('--luck',type=float,default=0)
p.add_argument('--pity',type=int,default=0,help='force on Nth opening, 0 disables')
p.add_argument('--rolls',type=int,default=1,help='keep best of K independent rolls per chest')
p.add_argument('--seed',type=int,default=42)
p.add_argument('--chests',type=int,default=100000)
a=p.parse_args()
with open(a.table) as f: d=odds(json.load(f,object_pairs_hook=unique),a.luck)
if a.tier not in d or a.pity<0 or min(a.chests,a.rolls)<1: p.error('invalid tier, pity, rolls or chests')
prob=min(1,sum(list(d.values())[list(d).index(a.tier):]))
if prob<=0: p.error('no eligible reward')
hit=1 if prob==1 else -math.expm1(a.rolls*math.log1p(-prob))
expected=hit if not a.pity or hit==1 else hit/-math.expm1(a.pity*math.log1p(-hit))
rng=random.Random(a.seed)
miss=longest=hits=forced=0
for _ in range(a.chests):
    if miss+1==a.pity:
        forced+=1
    elif rng.random()>=hit:
        miss+=1
        longest=max(longest,miss)
        continue
    hits+=1
    miss=0
assert not a.pity or longest<a.pity
print(f'{a.tier}+ natural {hit:.5%}, long-run {expected:.5%}, sampled {hits/a.chests:.5%}, forced {forced}, longest dry streak {longest}')
