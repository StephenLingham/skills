import unittest, subprocess, sys
from pathlib import Path
from decimal import Decimal
from curve import simulate,costs
class Curve(unittest.TestCase):
    def test_multilevel(self):
        r=simulate(dict(minutes=1,costs=[5,3,2],rates=[[0,10],[1,0]]))
        self.assertEqual([e['gap'] for e in r['level_ups']],[1,0,0])
        self.assertTrue(r['capped'])
        self.assertEqual(r['unspent_xp'],'0')
    def test_end(self):
        r=simulate(dict(minutes=1,costs=[60],rates=[[0,0],[30,2]]))
        self.assertEqual(r['level_ups'][0]['second'],60)
        self.assertEqual((r["level"],r["level_before_deadline"],r["level_ups"][0]["seconds_remaining"]),(2,1,0))
    def test_precision(self):
        with self.assertRaisesRegex(ValueError,"6 decimal"):
            simulate(dict(minutes=1,costs=[1],rates=[[0,Decimal("0."+"9"*29)]]))
        r=simulate(dict(minutes=1,costs=[1],rates=[[0,0.999999]]))
        self.assertEqual(r["level_ups"][0]["second"],2)
    def test_cli(self):
        for arg in ["bad","0."+"9"*29]:
            result=subprocess.run([sys.executable,str(Path(__file__).with_name("curve.py")),"unused","--rate-scale",arg],capture_output=True,text=True)
            self.assertEqual(result.returncode,2)
            self.assertIn("argument --rate-scale",result.stderr)
            self.assertNotIn("Traceback",result.stderr)
    def test_scale(self):
        cfg=dict(minutes=1,costs=[30],rates=[[0,1]])
        self.assertEqual(simulate(cfg,scale=0)['level'],1)
        self.assertEqual(simulate(cfg,minutes=2,scale=0.5)['level_ups'][0]['second'],60)
        self.assertEqual(simulate(cfg)['unspent_xp'],'30')
    def test_polynomial(self):
        self.assertEqual(costs(dict(curve=dict(base=1,step=0.5,quadratic=1,level_cap=4))),[1,3,6])
    def test_invalid(self):
        for c,r in [([0],[[0,1]]),([1],[[0,-1]]),([1],[[1,1]]),([1],[[0,1],[0,2]])]:
            with self.assertRaises(ValueError): simulate(dict(minutes=1,costs=c,rates=r))
if __name__=='__main__': unittest.main()
