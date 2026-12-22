"""Check that the master's routing table and decision owners agree."""
from pathlib import Path
from collections import Counter
import re

root = Path(__file__).resolve().parents[1]
matrix = (root / "references/responsibilities.md").read_text(encoding="utf8")
routes = (root / "references/specialists.md").read_text(encoding="utf8")
names = [line.split("|")[2].strip() for line in routes.splitlines()
         if line.startswith("|") and not line.startswith(("|Trigger|","|---"))]
errors = []
for name, count in Counter(names).items():
    if count != 1 or not re.fullmatch("[a-z0-9-]+", name):
        errors.append(f"Invalid or repeated routing entry {name}")
    if not re.search(r"(?<![a-z0-9-])" + re.escape(name) + r"(?![a-z0-9-])", matrix):
        errors.append(f"No matrix owner for {name}")
if not names or "references/responsibilities.md" not in (root / "SKILL.md").read_text():
    errors.append("Check the routing table header and master link")
if errors:
    raise SystemExit("\n".join(errors))
print(f"{len(names)} routed skills listed in the responsibility matrix")
