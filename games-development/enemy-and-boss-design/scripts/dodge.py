"""Check lateral sprint from the centre of a locked straight attack. SI units."""
import argparse, math
p=argparse.ArgumentParser()
for k,v in [('speed',5.),('radius',.45),('width',3.),('reaction',.25),('latency',.05),('locked',.75),('acceleration',20.),('margin',.15)]:
    p.add_argument('--'+k,type=float,default=v)
a=p.parse_args()
if not all(math.isfinite(x) and x>=0 for x in vars(a).values()) or not min(a.speed,a.acceleration)>0: p.error('check inputs')
d=a.width/2+a.radius+a.margin
t=a.speed/a.acceleration
travel=math.sqrt(2*d/a.acceleration) if d<=a.speed*t/2 else t+(d-a.speed*t/2)/a.speed
need=travel+a.reaction+a.latency
print(f'clearance {d:.3f} m, minimum locked warning {need:.3f} s, spare {a.locked-need:+.3f} s')
print('CHECK IN ENGINE' if a.locked>=need else 'INSUFFICIENT for this scenario')
