"""Audit labelled reward events using active game time. Standard library only."""
import argparse
import csv
import json
import math
from collections import defaultdict
from statistics import median

FIELDS = ['run','phase','seconds','event','options','distinct']

def analyse(rows, cluster=5.0):
    if not math.isfinite(cluster) or cluster < 0:
        raise ValueError('cluster window must be finite and nonnegative')
    phases = defaultdict(list)
    clocks={}
    active={}
    run_edges=defaultdict(list)
    for n, row in enumerate(rows,2):
        if len(row)!=6:
            raise ValueError(f'line {n}: expected six columns')
        run, phase, sec, event, shown, distinct = [x.strip() for x in row]
        t, count, choices = float(sec), int(shown), int(distinct)
        if not run or not phase or not math.isfinite(t) or t<0:
            raise ValueError(f'line {n}: invalid identity or time')
        if event not in {'start','end','offer','grant','pickup'}:
            raise ValueError(f'line {n}: unknown event')
        if not 0<=choices<=count or (event!='offer' and count):
            raise ValueError(f'line {n}: invalid option counts')
        if t<clocks.get(run,0):
            raise ValueError(f'line {n}: clock moved backwards in run {run}')
        clocks[run]=t
        if event=='start':
            if run in active or (run,phase) in phases:
                raise ValueError(f'line {n}: repeated or overlapping phase')
            active[run]=phase
            if not run_edges[run]:
                run_edges[run].append(t)
        elif active.get(run)!=phase:
            raise ValueError(f'line {n}: event outside active phase')
        if event=='end':
            del active[run]
        if event=='grant':
            run_edges[run].append(t)
        phases[run,phase].append((t,event,count,choices))
    if not phases:
        raise ValueError('no events')
    if active:
        raise ValueError('unterminated phase')
    drought={}
    for run,edges in run_edges.items():
        edges.append(clocks[run])
        drought[run]=max(b-a for a,b in zip(edges,edges[1:]))
    result=[]
    last_end={}
    for (run,phase), events in sorted(phases.items(),key=lambda x:(x[0][0],x[1][0][0])):
        start,end=events[0][0],events[-1][0]
        boundaries=[e for t,e,_,_ in events if e in ('start','end')]
        if events[0][1]!='start' or events[-1][1]!='end' or boundaries!=['start','end'] or start>=end or start<last_end.get(run,0):
            raise ValueError(f'{run}/{phase}: missing, overlapping or invalid phase boundaries')
        last_end[run]=end
        if any(b[0]<a[0] for a,b in zip(events,events[1:])):
            raise ValueError(f'{run}/{phase}: out-of-order events')
        grants=[t for t,e,_,_ in events if e=='grant']
        offers=[k for t,e,_,k in events if e=='offer']
        spans=[b-a for a,b in zip([start]+grants,grants+[end])]
        gaps=spans[1:-1]
        result.append(dict(run=run,phase=phase,duration_s=end-start,
            pickups=sum(e=='pickup' for _,e,_,_ in events),grants=len(grants),
            first_grant_s=spans[0] if grants else None,
            longest_gap_including_edges_s=max(spans),
            run_longest_gap_including_edges_s=drought[run],
            median_between_grants_s=median(gaps) if gaps else None,
            close_grant_pairs=sum(g<=cluster for g in gaps),offers=len(offers),
            empty_offers=offers.count(0),single_path_offers=offers.count(1),
            multi_path_offers=sum(k>=2 for k in offers)))
    return result

def test():
    rows=[['r','s','0','start','0','0'],['r','s','10','end','0','0']]
    assert analyse(rows)[0]['longest_gap_including_edges_s']==10
    assert analyse(rows)[0]['first_grant_s'] is None
    valid=rows[:1]+[['r','s','2','offer','3','1'],['r','s','2','grant','0','0'],['r','s','7','grant','0','0']]+rows[1:]
    record=analyse(valid)[0]
    assert record['single_path_offers']==1 and record['close_grant_pairs']==1
    assert record['median_between_grants_s']==5
    second=[['r','b','10','start','0','0'],['r','b','19','grant','0','0'],['r','b','20','end','0','0']]
    reports=analyse(valid+second)
    assert [r['longest_gap_including_edges_s'] for r in reports]==[5,9]
    assert all(r['run_longest_gap_including_edges_s']==12 for r in reports)
    assert analyse(rows+second[::2])[0]['run_longest_gap_including_edges_s']==20
    before=[['r','b','0','grant','0','0']]
    after=[['r','b','45','grant','0','0']]
    for bad in [before+second+after,before+second,second+after,second+rows,[],rows[:1],rows[::-1],rows+rows,valid[:1]+[['r','s','1','offer','1','2']]+rows[1:],rows[:1]+[['r','s','nan','grant','0','0']]+rows[1:],valid[:1]+valid[1:-1][::-1]+rows[1:]]:
        try:
            analyse(bad)
        except ValueError:
            continue
        raise AssertionError(bad)
    print('reward audit tests passed')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('csv',nargs='?')
    p.add_argument('--cluster',type=float,default=5.0)
    p.add_argument('--self-test',action='store_true')
    args=p.parse_args()
    if args.self_test:
        test()
    elif not args.csv:
        p.error('supply a CSV or --self-test')
    else:
        with open(args.csv,encoding='utf-8-sig',newline='') as f:
            reader=csv.reader(f)
            if next(reader,None)!=FIELDS:
                p.error('expected '+','.join(FIELDS))
            for report in analyse(reader,args.cluster):
                print(json.dumps(report,allow_nan=False))
