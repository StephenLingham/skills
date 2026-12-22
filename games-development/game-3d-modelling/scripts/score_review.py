"""Check the default visual rubric. This script does not judge images."""
import json
from pathlib import Path
import sys

MINIMUM = dict(brief_fit=4, readability=4, shape_pose=3, finish=3, appeal=4)


def evaluate(record):
    if not isinstance(record, dict) or record.get("evidence_complete") is not True:
        return "UNVERIFIED"
    if not isinstance(record.get("mandatory_violations"), list):
        return "UNVERIFIED"
    scores = record.get("scores")
    if not isinstance(scores, dict) or set(scores) != set(MINIMUM):
        return "UNVERIFIED"
    total = 0
    weak = []
    for key, threshold in MINIMUM.items():
        pair = scores[key]
        if not isinstance(pair, list) or len(pair) != 2:
            return "UNVERIFIED"
        mark, note = pair
        if type(mark) is not int or not 1 <= mark <= 5 or not isinstance(note, str) or not note.strip():
            return "UNVERIFIED"
        total += mark
        if mark < threshold:
            weak.append(key)
    if record["mandatory_violations"]:
        weak.append("mandatory criteria")
    if total < 20:
        weak.append("total")
    label = "REVISE " + ", ".join(weak) if weak else "VISUAL PASS"
    return f"{label} ({total}/25)"


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("Usage: python3 score_review.py completed.json")
    result = evaluate(json.loads(Path(sys.argv[1]).read_text(encoding="utf-8")))
    print(result)
    sys.exit(0 if result.startswith("VISUAL PASS") else 1)
