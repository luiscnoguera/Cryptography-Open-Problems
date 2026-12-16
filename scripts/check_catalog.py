import csv
import re
from collections import Counter
from pathlib import Path

root = Path(__file__).resolve().parents[1]
with (root / "catalog/problems.tsv").open(encoding="utf-8", newline="") as handle:
    rows = list(csv.DictReader(handle, delimiter="\t"))
assert len({r["id"] for r in rows}) == len(rows), "Duplicate source ID"
assert all(all(r[field] for field in ("id", "category", "short_title", "status", "source", "locator")) for r in rows)
assert all(r["evidence"] for r in rows if r["status"] in {"literature", "preprint", "partial", "project"}), "Missing evidence"
counts = Counter(r["status"] for r in rows)
allowed = {"excluded", "unreviewed", "partial", "literature", "preprint", "project"}
assert not counts.keys() - allowed, "Unknown status"
readme = (root / "README.md").read_text(encoding="utf-8")
matches = re.findall(r"^(\d+)\. ([✅⬜🔁]) .*?`((?:CAR|SIM15)-[\d.]+)`", readme, flags=re.M)
ids = {r["id"]: r["status"] for r in rows if r["status"] != "excluded"}
assert len(matches) == len(ids) and {i for _, _, i in matches} == ids.keys(), "README IDs do not match"
assert sorted(int(n) for n, _, _ in matches) == list(range(1, len(ids) + 1)), "README numbering has gaps or repeats"
symbols = {"unreviewed": "⬜", "partial": "🔁", "literature": "✅", "preprint": "✅", "project": "✅"}
assert all(symbol == symbols[ids[i]] for _, symbol, i in matches), "README status does not match"
expected = {
    "Total in scope": len(ids),
    "✅ Literature-only answers": counts["literature"] + counts["preprint"],
    "✅ Project solutions": counts["project"],
    "🔁 Partial or model-specific": counts["partial"],
    "⬜ To review or work on": counts["unreviewed"],
}
for label, value in expected.items():
    assert re.search(r"^\| " + re.escape(label) + r"(?: \([^\n]*\))? \| " + str(value) + r" \|$", readme, re.M), label
print(f"{len(ids)} numbered entries checked; {counts['excluded']} excluded.")
