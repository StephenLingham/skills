"""Deterministic active-time XP forecast. Decimal rates, one-second awards."""
import argparse, json
from decimal import Decimal, ROUND_HALF_UP

def number(v, positive=False):
    if isinstance(v,bool) or not isinstance(v,(int,float,Decimal)):
        raise ValueError("numeric value required")
    x=Decimal(str(v))
    if not x.is_finite() or x<0 or (positive and x==0):
        raise ValueError("invalid rate, cost or duration")
    if x>=100000 or x.as_tuple().exponent < -6:
        raise ValueError("rates, scale, curve coefficients and minutes must be below 100000 with at most 6 decimal places")
    return x

def cli_decimal(raw):
    try:
        return number(Decimal(raw))
    except (ArithmeticError,ValueError) as e:
        raise argparse.ArgumentTypeError(str(e) if isinstance(e,ValueError) else "expected a decimal number") from e

def costs(cfg):
    if ('costs' in cfg)==('curve' in cfg):
        raise ValueError("choose costs OR curve")
    if 'costs' in cfg:
        out=cfg['costs']
        if not isinstance(out,list) or not out or any(type(x)!=int or x<=0 for x in out):
            raise ValueError("costs must be positive integer list")
        return out
    c=cfg['curve']
    size=c['level_cap']
    if type(size)!=int or not 2<=size<=10000:
        raise ValueError("level_cap must be integer 2..10000")
    base=number(c['base'],True)
    step=number(c['step'])
    quad=number(c.get('quadratic',0))
    return [max(1,int((base+step*i+quad*i*i).to_integral_value(rounding=ROUND_HALF_UP))) for i in range(size-1)]

def simulate(cfg,minutes=None,scale=1):
    fees=costs(cfg)
    duration=number(cfg['minutes'] if minutes is None else minutes,True)*60
    if duration!=int(duration) or duration>86400:
        raise ValueError("use whole seconds up to one day")
    factor=number(scale)
    schedule=[]
    for sec,rate in cfg['rates']:
        if type(sec)!=int or (sec<=schedule[-1][0] if schedule else sec!=0):
            raise ValueError("rates start at 0 then strictly increasing integer seconds")
        schedule.append((sec,number(rate)*factor))
    if not schedule:
        raise ValueError("rates required")
    milestones=[]
    total=Decimal(0)
    spent=idx=previous=0
    for t in range(1,int(duration)+1):
        if idx+1<len(schedule) and schedule[idx+1][0]<=t-1:
            idx+=1
        total+=schedule[idx][1]
        while len(milestones)<len(fees) and total-spent>=fees[len(milestones)]:
            spent+=fees[len(milestones)]
            milestones.append(dict(level=len(milestones)+2,second=t,gap=t-previous,cumulative_cost=spent,seconds_remaining=int(duration)-t))
            previous=t
    return dict(seconds=int(duration),level=1+len(milestones),level_before_deadline=1+sum(m["seconds_remaining"]>0 for m in milestones),earned_xp=str(total),
                unspent_xp=str(total-spent),capped=len(milestones)==len(fees),
                seconds_since_last=int(duration)-previous,level_ups=milestones)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('file')
    p.add_argument('--minutes',type=cli_decimal)
    p.add_argument('--rate-scale',type=cli_decimal,default=1)
    p.add_argument('--json',action='store_true')
    a=p.parse_args()
    try:
        with open(a.file) as f:
            result=simulate(json.load(f,parse_float=Decimal),a.minutes,a.rate_scale)
    except (ValueError,TypeError,KeyError,OSError,ArithmeticError) as e:
        p.error(str(e))
    if a.json:
        print(json.dumps(result))
    else:
        print('level second gap cumulative_cost seconds_remaining')
        for row in result['level_ups']:
            print(*row.values())
        print({k:v for k,v in result.items() if k!='level_ups'})
