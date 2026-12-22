"""Check one captured lobby journey against the agreed route manifest."""
import json
import math
import sys


def audit(data):
    errors = []
    required = data["required"]
    observed = data["observed"]
    limits = data["limits"]
    if not isinstance(required, dict) or not required:
        raise ValueError("expected a nonempty route manifest")
    if not isinstance(observed, dict) or not isinstance(limits, dict):
        raise ValueError("invalid observed routes or limits")
    for key in ("duplicate_grants", "forced_repeat_dialogues"):
        if type(data.get(key)) is not int or data[key] != 0:
            errors.append(key)
    for route, metrics in required.items():
        if not route.strip() or not isinstance(metrics, list):
            raise ValueError("invalid route or metric list")
        row = observed.get(route)
        if not isinstance(row, dict) or row.get("completed") is not True:
            errors.append(route + " incomplete")
            continue
        for key in metrics:
            if key not in ("inputs", "retry_s", "walk_s"):
                raise ValueError("unknown metric")
            x, cap = row.get(key), limits.get(key)
            types = (int,) if key == "inputs" else (int, float)
            if any(type(v) not in types or not math.isfinite(v) or v < 0
                   for v in (x, cap)):
                errors.append(f"{route} invalid {key}")
            elif x > cap or (key != "inputs" and x == cap):
                errors.append(f"{route} {key} measured {x}, limit {cap}")
    return errors


def test():
    sample = dict(required={"gate": ["retry_s", "inputs"]},
                  limits=dict(retry_s=5, inputs=3),
                  observed={"gate": dict(completed=True, retry_s=4, inputs=3)},
                  duplicate_grants=0, forced_repeat_dialogues=0)
    assert not audit(sample)
    for key, value in [("observed", {}), ("duplicate_grants", 1),
                       ("forced_repeat_dialogues", 1), ("limits", {})]:
        assert audit(dict(sample, **{key: value}))
    for key, value in [("retry_s", 5), ("inputs", 4), ("completed", False),
                       ("inputs", True), ("retry_s", float("nan"))]:
        row = dict(sample["observed"]["gate"], **{key: value})
        assert audit(dict(sample, observed={"gate": row}))
    print("Lobby checks passed")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("Supply capture.json or --self-test")
    if sys.argv[1] == "--self-test":
        test()
    else:
        try:
            with open(sys.argv[1], encoding="utf8") as source:
                failures = audit(json.load(source))
        except (OSError, ValueError, KeyError, TypeError, OverflowError) as e:
            sys.exit(f"Invalid capture {e}")
        if failures:
            sys.exit("\n".join(failures))
        print("Captured routes passed")
