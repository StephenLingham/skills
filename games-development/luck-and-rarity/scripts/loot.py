"""Ordered tier weights, low to high. Python 3.9+."""
import argparse, json, math, random, collections
def unique(pairs):
    if len(dict(pairs)) != len(pairs):
        raise ValueError("duplicate tier")
    return dict(pairs)
def odds(weights,luck):
    if not isinstance(weights,dict) or not weights or not math.isfinite(luck):
        raise ValueError("expected tier mapping and finite luck")
    if any(not k.strip() or type(v) not in (int,float) or not math.isfinite(v) or v<0 for k,v in weights.items()):
        raise ValueError("invalid tier or weight")
    factor=1+max(-50,min(100,luck))/100
    adjusted=[w*factor**i for i,w in enumerate(weights.values())]
    total=sum(adjusted)
    if not 0<total<math.inf:
        raise ValueError("invalid total")
    return dict(zip(weights,[v/total for v in adjusted]))
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('table')
    p.add_argument('--luck',type=float,default=0)
    p.add_argument('--seed',type=int,default=1)
    p.add_argument('--draws',type=int,default=10000)
    a=p.parse_args()
    if a.draws<1: p.error("positive draws required")
    with open(a.table) as f: probs=odds(json.load(f,object_pairs_hook=unique),a.luck)
    counts=collections.Counter(random.Random(a.seed).choices(list(probs),weights=list(probs.values()),k=a.draws))
    for k,v in probs.items(): print(f"{k}: {v:.5%} expected, {counts[k]/a.draws:.5%} observed ({counts[k]})")
