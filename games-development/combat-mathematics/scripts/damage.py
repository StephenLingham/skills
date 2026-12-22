"""Exact single-channel reference evaluator. See references/formulas.md."""
import argparse
from fractions import Fraction as F
import json
from math import prod
from pathlib import Path

B = 10000  # basis points
MAX_DAMAGE = 10**9


def integer(n, lo=0, hi=MAX_DAMAGE):
    if type(n) is not int or not lo <= n <= hi:
        raise ValueError(f"Expected integer in [{lo}, {hi}], got {n!r}")
    return n


def factors(values, lo):
    if type(values) is not list or len(values) > 32:
        raise ValueError("Use at most 32 modifiers per group")
    return [F(integer(v, lo, 100 * B), B) for v in values]


def resolve(base, *, flat=0, add_bp=None, more_bp=None, chance_bp=0,
            tier_bonus_bp=B, armor=0, k=100, resist_bp=0, immune=False,
            shield=0, hp=MAX_DAMAGE, roll_bp=0):
    """Report both residual crit outcomes and a caller-supplied roll."""
    integer(base)
    integer(flat, -MAX_DAMAGE)
    integer(chance_bp, 0, 10 * B)
    integer(tier_bonus_bp, 0, 100 * B)
    integer(armor)
    integer(k, 1)
    integer(resist_bp, -B, B)
    integer(shield)
    integer(hp)
    integer(roll_bp, 0, B - 1)
    if type(immune) is not bool:
        raise ValueError("immune must be boolean")
    add = factors([] if add_bp is None else add_bp, -100*B)
    more = factors([] if more_bp is None else more_bp, -B)
    raw = max(0, base + flat) * max(0, 1 + sum(add)) * prod(1+m for m in more)
    mult = max(F(1, 10), F(k, k+armor)) * (1-F(resist_bp, B))
    tiers, residual = divmod(chance_bp, B)

    def outcome(t):
        precise = 0 if immune or hp == 0 else raw * (1 + t*F(tier_bonus_bp, B)) * mult
        resolved = min(MAX_DAMAGE, (precise + F(1, 2)) // 1)
        absorbed = min(resolved, shield)
        dealt = min(hp, resolved - absorbed)
        return dict(tier=t, pre_round=str(precise), damage=resolved,
                    absorbed=absorbed, hp_loss=dealt, overkill=resolved-absorbed-dealt)

    low = outcome(tiers)
    high = outcome(tiers+1) if residual else low
    expected = {s: str(F((B-residual)*low[s] + residual*high[s], B))
                for s in ("damage", "hp_loss")}
    return dict(raw=str(raw), mitigation_multiplier=str(mult), residual_bp=residual,
                low=low, high=high, rolled=high if roll_bp < residual else low,
                expected=expected)


def test():
    assert resolve(100, add_bp=[2000,3000], more_bp=[2000])["raw"] == "180"
    assert resolve(100, armor=100, resist_bp=2500)["rolled"]["damage"] == 38
    assert resolve(100, armor=99999)["rolled"]["damage"] == 10
    assert resolve(100, resist_bp=-5000)["rolled"]["damage"] == 150
    for kw in (dict(immune=True), dict(hp=0), dict(flat=-1),
               dict(add_bp=[-12000]), dict(resist_bp=B), dict(more_bp=[-B])):
        assert resolve(1, **kw)["rolled"]["damage"] == 0
    for c, tier in [(0,0),(9999,0),(10000,1),(20000,2),(100000,10)]:
        assert resolve(10, chance_bp=c, roll_bp=9999)["rolled"]["tier"] == tier
    case = dict(base=100, chance_bp=12500, shield=150, hp=100)
    sample = resolve(**case, roll_bp=2499)
    assert sample["rolled"]["overkill"] == 50
    assert resolve(**case, roll_bp=2500)["rolled"]["hp_loss"] == 50
    assert sample["expected"] == {"damage":"225","hp_loss":"125/2"}
    assert resolve(10**9, more_bp=[1000000]*32)["rolled"]["damage"] == MAX_DAMAGE
    for bad in (dict(k=0),dict(armor=-1),dict(hp=True),dict(flat=0.1),
                dict(roll_bp=B),dict(more_bp=[-B-1]),dict(immune=1)):
        try:
            resolve(1, **bad)
        except ValueError:
            continue
        raise AssertionError(bad)
    for a in range(0, 1000, 13):
        assert resolve(5000,armor=a)["rolled"]["damage"] >= resolve(5000,armor=a+1)["rolled"]["damage"]
    print("Damage checks passed")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("case", nargs="?", type=Path, help="JSON object with hit parameters")
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    if args.self_test:
        if not __debug__:
            parser.error("Enable assertions for self-tests")
        test()
    else:
        try:
            data = json.loads(args.case.read_text(encoding="utf-8")) if args.case else dict(
                base=100, chance_bp=12500, roll_bp=2499, shield=150, hp=100)
            print(json.dumps(resolve(**data), indent=2))
        except (OSError, ValueError, TypeError) as err:
            parser.error(str(err))
