"""Run one isolated Godot process per case. Requires the project adapter."""
import argparse, itertools, subprocess, json, pathlib, math
def check(r):
    if type(r['win'])!=bool or type(r['seconds']) not in (int,float) or not math.isfinite(r['seconds']) or r['seconds']<0:
        raise ValueError("invalid win or seconds")
    if type(r['seed'])!=int or any(not isinstance(r[k],str) or not r[k] for k in ('bot','build','difficulty')):
        raise ValueError("invalid case")
    return r['seed'],r['bot'],r['build'],r['difficulty']
def main():
    p=argparse.ArgumentParser()
    p.add_argument('project')
    p.add_argument('output')
    p.add_argument('--godot',default='godot')
    p.add_argument('--bots',default='beginner,aggressive,explorer,defensive,optimiser,random')
    p.add_argument('--builds',default='starter')
    p.add_argument('--difficulty',default='normal')
    p.add_argument('--start',type=int,default=1)
    p.add_argument('--count',type=int,default=3)
    p.add_argument('--timeout',type=int,default=120)
    a=p.parse_args()
    if a.count<1 or not (pathlib.Path(a.project)/'project.godot').is_file(): p.error("check count and project")
    cases=itertools.product(range(a.start,a.start+a.count),a.bots.split(','),a.builds.split(','),[a.difficulty])
    with open(a.output,'x') as out:
        for case in cases:
            cmd=[a.godot,'--headless','--path',a.project,'--','--arena-test',*map(str,case)]
            run=subprocess.run(cmd,capture_output=True,text=True,timeout=a.timeout)
            rows=[line[6:] for line in run.stdout.splitlines() if line.startswith('ARENA ')]
            if run.returncode or len(rows)!=1 or 'ERROR:' in run.stderr:
                raise RuntimeError((case,run.stderr[-1200:],run.stdout[-500:]))
            row=json.loads(rows[0])
            if check(row)!=case: raise ValueError((case,row))
            print(json.dumps(row,allow_nan=False),file=out,flush=True)
if __name__=='__main__': main()
