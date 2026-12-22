"""Synthetic one-currency shop, paired income and replacement offers. Python 3."""
import argparse
import json
import random
from statistics import mean

def validate(c):
    if not isinstance(c,dict):
        raise ValueError("expected a JSON object")
    for key in ("starting","price_step","reroll","target","income","income_percent","items"):
        if key not in c:
            raise ValueError("missing field: "+key)
    def integer(v, lo=0):
        if type(v) is not int or v < lo:
            raise ValueError("Expected integer >= %s" % lo)
    for name in ("starting", "price_step", "reroll", "target"):
        integer(c[name])
    for name in ("income", "income_percent", "items"):
        if not isinstance(c[name], list) or not c[name]:
            raise ValueError("Empty or invalid "+name)
    for pair in c["income"]:
        if not isinstance(pair,list) or len(pair)!=2:
            raise ValueError("income entries must be [minimum, maximum]")
        low, high = pair
        integer(low)
        integer(high, low)
    for pct in c["income_percent"]:
        integer(pct)
    if len(set(c["income_percent"]))!=len(c["income_percent"]):
        raise ValueError("duplicate income percentage")
    for index,item in enumerate(c["items"]):
        if not isinstance(item,dict):
            raise ValueError(f"items[{index}] must be an object")
        for k in ("price", "utility", "weight"):
            if k not in item:
                raise ValueError(f"items[{index}] missing field: {k}")
            integer(item[k], 1 if k=="weight" else 0)

def play(c, scenario, policy, pct):
    wallet = c["starting"]
    r = dict(earned=0, spent=0, fees=0, purchases=0, utility=0, stranded=0, first=None)
    for wave, (income, item, alt) in enumerate(scenario):
        gain = income*pct//100
        wallet += gain
        r["earned"] += gain
        if policy=="reroll" and item["utility"]<c["target"] and wallet>=c["reroll"]:
            wallet -= c["reroll"]
            r["fees"] += c["reroll"]
            item = alt
        price = item["price"]+wave*c["price_step"]
        if wallet<price:
            r["stranded"] += 1
        elif policy!="save" or item["utility"]>=c["target"]:
            wallet -= price
            r["spent"] += price
            r["purchases"] += 1
            r["utility"] += item["utility"]
            if r["first"] is None:
                r["first"] = wave+1
    if wallet<0 or c["starting"]+r["earned"] != wallet+r["spent"]+r["fees"]:
        raise ArithmeticError("wallet mismatch")
    return dict(r, closing=wallet)

def simulate(c, runs, seed):
    validate(c)
    rng = random.Random(seed)
    weights = [i["weight"] for i in c["items"]]
    groups = {(pct,p):[] for pct in c["income_percent"] for p in ("buy","save","reroll")}
    for _ in range(runs):
        scenario = [(rng.randint(lo,hi), *rng.choices(c["items"], weights, k=2)) for lo,hi in c["income"]]
        for (pct, policy), rows in groups.items():
            rows.append(play(c, scenario, policy, pct))
    for (pct, policy), rows in groups.items():
        first = [r["first"] for r in rows if r["first"] is not None]
        avg = {k:round(mean(r[k] for r in rows),3) for k in rows[0] if k!="first"}
        yield dict(policy=policy, income_percent=pct, runs=runs, seed=seed, means=avg,
                   no_purchase_runs=runs-len(first), mean_first_wave_if_buyer=round(mean(first),3) if first else None)

def test():
    a = dict(price=10,utility=1,weight=1)
    b = dict(price=6,utility=3,weight=1)
    c = dict(starting=0,price_step=2,reroll=4,target=3,income=[[8,10]],items=[a,b],income_percent=[100])
    assert play(c,[(10,a,b)],"buy",100)["closing"]==0
    assert play(c,[(9,a,b)],"buy",100)["stranded"]==1
    assert play(c,[(10,a,b)],"save",100)["closing"]==10
    r = play(c,[(10,a,b)],"reroll",100)
    assert (r["fees"],r["utility"],r["closing"])==(4,3,0)
    assert play(c,[(10,a,b),(10,a,b)],"buy",100)["purchases"]==1
    assert list(simulate(c,50,4))==list(simulate(c,50,4))
    try:
        validate(dict(c,reroll=-1))
    except ValueError:
        pass
    else:
        raise AssertionError("invalid fee")
    for bad in (dict(c,income_percent=[100,100]), {}, dict(c,items=[1]),
                dict(c,items=[{}]), dict(c,income=[None]), dict(c,items=[dict(a,price=-1)])):
        try:
            validate(bad)
        except ValueError:
            pass
        else:
            raise AssertionError(bad)
    print("Economy self-test passed")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("sample", nargs="?")
    p.add_argument("--self-test",action="store_true")
    p.add_argument("--runs",type=int,default=500)
    p.add_argument("--seed",type=int,default=1)
    a=p.parse_args()
    if a.self_test:
        test()
    elif not a.sample or a.runs<1:
        p.error("supply a sample and positive run count")
    else:
        try:
            with open(a.sample,encoding="utf8") as f:
                print(json.dumps(list(simulate(json.load(f),a.runs,a.seed)),indent=2))
        except (OSError,ValueError,OverflowError) as exc:
            p.error(str(exc))
