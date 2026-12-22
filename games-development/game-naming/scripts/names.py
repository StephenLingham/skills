"""Audit one project locale. A pass still needs editorial and in-game review."""
import argparse
import json
import re
import unicodedata


def normal(s):
    """Fold case, compatibility forms, punctuation and spacing."""
    # Strip zero-width spaces before folding, retaining ZWJ and ZWNJ for shaping.
    s = unicodedata.normalize("NFKC", s.replace("\u200b", "")).casefold()
    return " ".join("".join(
        " " if unicodedata.category(c)[0] in "PZ" else c for c in s
    ).split())


def required(obj, key):
    value = obj.get(key)
    if not isinstance(value, str) or not normal(value):
        raise ValueError("expected nonempty string " + key)
    return value


def audit(data):
    if not isinstance(data, dict) or not isinstance(data.get("style"), dict):
        raise ValueError("expected one style object")
    style = data["style"]
    tone = required(style, "id")
    if not re.fullmatch("[a-z0-9]+(?:-[a-z0-9]+)*", tone):
        raise ValueError("style.id must be one lowercase slug")
    required(style, "locale")
    limit = style.get("max_chars")
    if type(limit) is not int or limit < 1:
        raise ValueError("max_chars must be a positive integer")
    blocked = style.get("forbidden", [])
    if not isinstance(blocked, list) or any(not isinstance(v, str) or not normal(v) for v in blocked):
        raise ValueError("forbidden must list nonempty phrases")
    entries = data.get("entries")
    if not isinstance(entries, list) or not entries:
        raise ValueError("expected nonempty entries array")
    ids, names, issues = {}, {}, []
    for row, entry in enumerate(entries, 1):
        try:
            if not isinstance(entry, dict):
                raise ValueError("expected an object")
            uid, _, tag, name = [required(entry, k) for k in ("id", "type", "style", "name")]
        except ValueError as exc:
            issues.append(f"row {row}: {exc}")
            continue
        label = f"row {row} ({uid})"
        if tag != tone:
            issues.append(f"{label}: expected style {tone}, found {tag}")
        if len(name) > limit:
            issues.append(f"{label}: {len(name)} characters exceeds {limit}")
        text = normal(name)
        for phrase in blocked:
            if " " + normal(phrase) + " " in " " + text + " ":
                issues.append(f"{label}: forbidden phrase {phrase!r}")
        for field, value, seen in [("ID", uid.strip().casefold(), ids), ("name", text, names)]:
            if value in seen:
                issues.append(f"{label}: duplicate {field} of row {seen[value]}")
            else:
                seen[value] = row
    return issues


def tests():
    profile = {"id":"maritime", "locale":"en", "max_chars":22, "forbidden":["rat","cold brew"]}
    row = {"id":"a", "style":"maritime", "type":"item", "name":"Pirate Compass"}
    cases = [({"name":"Tide Gauge"}, None), ({"name":"pirate—COMPASS"}, "duplicate name"),
             ({"id":"A","name":"Salt Wind"}, "duplicate ID"), ({"name":"   "},"nonempty"),
             ({"name":"COLD-brew"},"forbidden"), ({"name":"a"*23},"exceeds"),
             ({"style":"joke"},"expected style")]
    for patch, expected in cases:
        found = audit({"style":profile, "entries":[row, {**row, "id":"b", **patch}]})
        if not (any(expected in issue for issue in found) if expected else not found):
            raise AssertionError((patch, found))
    profile["forbidden"].append("fridge magnets")
    base = {**row, "name":"Rimeglass Lance"}
    invisible_cases = [("\u200b", "nonempty"), ("Rimeglass\u200b Lance", "duplicate name"),
                       ("Fridge\u200b Magnets", "forbidden")]
    for name, expected in invisible_cases:
        found = audit({"style":profile, "entries":[base, {**row, "id":"b", "name":name}]})
        if not any(expected in issue for issue in found):
            raise AssertionError((name, found))
    for joiner in ("\u200c", "\u200d"):
        if joiner not in normal("a" + joiner + "b"):
            raise AssertionError("lost meaningful joiner")
    print("Passed", len(cases) + len(invisible_cases) + 2, "catalogue checks")


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("catalogue", nargs="?")
    p.add_argument("--self-test", action="store_true")
    args = p.parse_args()
    if args.self_test:
        tests()
    elif args.catalogue:
        try:
            with open(args.catalogue, encoding="utf-8") as src:
                issues = audit(json.load(src))
        except (ValueError, OSError) as exc:
            p.error(str(exc))
        for issue in issues:
            print(issue)
        print(len(issues), "mechanical issues. Review voice and fit manually.")
        raise SystemExit(int(bool(issues)))
    else:
        p.error("provide a catalogue or --self-test")
