"""Finite firing window [0,duration). Last shot starts reload in place of cooldown."""
import argparse, math
p=argparse.ArgumentParser()
for key,v in [('damage',12.),('rate',4.),('reload',1.5),('accuracy',.8),('window',10.),('magazine',6),('pellets',1),('crit',.1),('mult',2.)]:
    p.add_argument('--'+key,type=type(v),default=v)
a=p.parse_args()
if not all(math.isfinite(x) for x in vars(a).values()) or min(a.window,a.magazine,a.pellets,a.rate)<=0 or min(a.damage,a.mult,a.reload,a.crit,a.accuracy)<0 or max(a.crit,a.accuracy)>1:
    p.error('invalid value')
cycle=(a.magazine-1)/a.rate+max(1/a.rate,a.reload)
full=int(a.window/cycle)
tail=max(0,min(a.magazine,math.ceil((a.window-full*cycle)*a.rate-1e-10)))
shots=full*a.magazine+tail
mean=a.damage*a.pellets*a.accuracy*(1+a.crit*(a.mult-1))
print(f'volleys={shots} expected damage={mean*shots:.3f} window DPS={mean*shots/a.window:.3f} sustained DPS={mean*a.magazine/cycle:.3f}')
