"""Group independent findings by manually assigned issue key, retaining disagreements."""
import sys,json,collections
groups=collections.defaultdict(list)
levels=('blocker','major','minor','polish')
for path in sys.argv[1:]:
    with open(path) as f:
        for i,line in enumerate(f,1):
            r=json.loads(line)
            for field in ('issue','reviewer','severity','evidence','observation','test','stance'):
                if not isinstance(r.get(field),str) or not r[field].strip(): raise ValueError((path,i,field))
            if r['severity'] not in levels or r['stance'] not in ('observed','counterexample','hypothesis'): raise ValueError((path,i))
            groups[r['issue']].append(r)
if not groups: sys.exit('Supply findings JSONL')
def rank(key):
    return min([levels.index(r['severity']) for r in groups[key] if r['stance']=='observed'] or [4]), key
for k in sorted(groups,key=rank):
    rows=groups[k]
    observed=[r for r in rows if r['stance']=='observed']
    print(json.dumps(dict(issue=k,priority=levels[rank(k)[0]] if observed else 'investigate',reviewers_observing=len({r['reviewer'] for r in observed}),counterexamples=sum(r['stance']=='counterexample' for r in rows),records=rows)))
