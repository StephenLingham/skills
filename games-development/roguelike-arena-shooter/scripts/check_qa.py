"""Smoke-test three installed QA skills. Arguments are their trusted local paths."""
import json,subprocess,sys,tempfile,pathlib
play,balance,critic=[pathlib.Path(d).resolve() for d in sys.argv[1:]]
def run(*cmd):
    r=subprocess.run(cmd,text=True,capture_output=True,timeout=90)
    if r.returncode or 'ERROR:' in r.stderr: raise RuntimeError((cmd,r.stderr,r.stdout[-500:]))
    return r.stdout.splitlines()
def demo(speed):
    rows=run('godot','--headless','--script',play/'scripts/demo.gd','--','30',str(speed))
    rows=[line[6:] for line in rows if line.startswith('ARENA ')]
    if len(rows)!=180 or not all(json.loads(line)['fixture'] for line in rows): raise ValueError('demo coverage')
    return rows
with tempfile.TemporaryDirectory() as tmp:
    a,b=[pathlib.Path(tmp)/x for x in ('a','b')]
    base=demo(3)
    if base!=demo(3): raise ValueError('outcome replay mismatch')
    a.write_text('\n'.join(base))
    b.write_text('\n'.join(demo(5)))
    stats=[json.loads(x) for x in run(sys.executable,balance/'scripts/paired.py',a,b)]
    if len(stats)!=6 or any(x['n']!=30 for x in stats) or not any(x['decreased'] for x in stats): raise ValueError('comparison')
    issues=[json.loads(x) for x in run(sys.executable,critic/'scripts/triage.py',critic/'assets/example.jsonl')]
    if not any(x['counterexamples'] for x in issues): raise ValueError('lost disagreement')
    print('QA smoke passed: 180 matched pairs, outcome replay and independent triage fixture')
