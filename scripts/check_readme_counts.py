#!/usr/bin/env python3
"""Check that the headline counts in README.md, REPORT.md, EFFECTS.md and AI_READ_UNPROVED.md match the results.

  python3 -I scripts/check_readme_counts.py [<repo root>]

Checks the number of proved faults ("faults"), of live faults ("faults_by_context.live"), of references proved correct
("references_proved_ok"), and the faults that are not live (faults - live), all from results/summary.json. For the
AI-read layer it checks the faults read ("faults") and the live faults read (sum of "live_final") from
results/ai_read/summary.json, and the faults and live faults not yet read (the differences). Each check is a pattern on
the wording of the docs; a pattern that no longer matches is an error too, so a reworded sentence cannot slip past.
Exits 1 on any mismatch. Standard library only.
"""

import json
import re
import sys
from pathlib import Path

N = r"(\d{1,3}(?:,\d{3})*|\d+)"  # 85,415 or 85415

# (file, key, pattern); each pattern has one group N, and every match of it must equal summary[key].
CHECKS = [
    ("README.md", "faults", r"It finds \*\*" + N + r"\s+references to repealed or expired law"),
    ("README.md", "live", r"\*\*" + N + r"\*\* of them are in\s+provisions that still read as live law"),
    ("README.md", "proved_ok", r"\| " + N + r" cross-references \("),
    ("README.md", "faults", r"\| " + N + r" references to law that is no longer in force"),
    ("README.md", "live", r"the " + N + r" proved faults in provisions that still read as live law"),
    ("README.md", "faults", r"all " + N + r" proved faults, with"),
    ("REPORT.md", "faults", r"\*\*" + N + r" references in Swedish acts in force point at law"),
    ("REPORT.md", "live", r"\*\*" + N + r" of them are in provisions that still read as live law\*\*"),
    ("REPORT.md", "not_live", r"The other " + N + r" are in\s+provisions"),
    ("REPORT.md", "proved_ok", r"\*\*" + N + r" other references are proved correct\*\*"),
    ("REPORT.md", "live", r"\| \*\*Live law\*\* [^|]*\| \*\*" + N + r"\*\* \|"),
    ("REPORT.md", "faults", r"\| \*\*All\*\* \| \*\*" + N + r"\*\* \|"),
    ("REPORT.md", "proved_ok", r"For the " + N + r" references that resolve"),
    ("REPORT.md", "faults", r"For the " + N + r" faults, `decide \+kernel`"),
    ("README.md", "ai_read", r"AI-read, unproved verdict for " + N + r" of the \d+ faults"),
    ("README.md", "faults", r"AI-read, unproved verdict for \d+ of the " + N + r" faults"),
    ("README.md", "not_read", r"\(the " + N + r" found since have none yet\)"),
    ("EFFECTS.md", "faults", r"different from the " + N + r" reference faults"),
    ("EFFECTS.md", "faults", r"; " + N + r" / \d+ now\)"),
    ("EFFECTS.md", "live", r"; \d+ / " + N + r" now\)"),
    ("AI_READ_UNPROVED.md", "ai_read", r"^# AI reading of " + N + r" of the \d+ reference faults"),
    ("AI_READ_UNPROVED.md", "faults", r"^# AI reading of \d+ of the " + N + r" reference faults"),
    ("AI_READ_UNPROVED.md", "faults", r"each of the\s+" + N + r" references in `results/faults.csv`"),
    ("AI_READ_UNPROVED.md", "ai_read", r"The AI read covered the " + N + r" faults of the earlier run"),
    ("AI_READ_UNPROVED.md", "not_read", r"the " + N + r" faults found since are not yet read"),
    ("AI_READ_UNPROVED.md", "live_not_read", r"have no verdict: " + N + r" live \("),
    ("AI_READ_UNPROVED.md", "ai_read", r"over the " + N + r" rows read"),
    ("AI_READ_UNPROVED.md", "ai_read_live", r"\(" + N + r" of today's \d+ live faults\)"),
    ("AI_READ_UNPROVED.md", "live", r"\(\d+ of today's " + N + r" live faults\)"),
    ("AI_READ_UNPROVED.md", "faults", r"not over\s+all " + N + r"\."),
    ("AI_READ_UNPROVED.md", "ai_read", r"\| Faults read \(" + N + r" of \d+\)"),
    ("AI_READ_UNPROVED.md", "faults", r"\| Faults read \(\d+ of " + N + r"\)"),
    ("AI_READ_UNPROVED.md", "ai_read_live", r"In live provisions \(" + N + r" of \d+\) \|"),
    ("AI_READ_UNPROVED.md", "live", r"In live provisions \(\d+ of " + N + r"\) \|"),
    ("AI_READ_UNPROVED.md", "ai_read", r"\| \*\*Total\*\* \| \*\*" + N + r"\*\* \| \*\*\d+\*\* \|"),
    ("AI_READ_UNPROVED.md", "ai_read_live", r"\| \*\*Total\*\* \| \*\*\d+\*\* \| \*\*" + N + r"\*\* \|"),
]


def main(argv):
    root = Path(argv[1]) if len(argv) > 1 else Path(__file__).resolve().parent.parent
    s = json.loads((root / "results" / "summary.json").read_text(encoding="utf-8"))
    want = {
        "faults": s["faults"],
        "live": s["faults_by_context"]["live"],
        "proved_ok": s["references_proved_ok"],
    }
    want["not_live"] = want["faults"] - want["live"]
    ai = json.loads((root / "results" / "ai_read" / "summary.json").read_text(encoding="utf-8"))
    want["ai_read"] = ai["faults"]
    want["ai_read_live"] = sum(ai["live_final"].values())
    want["not_read"] = want["faults"] - want["ai_read"]
    want["live_not_read"] = want["live"] - want["ai_read_live"]

    errors = []
    texts = {}
    for name, key, pattern in CHECKS:
        if name not in texts:
            texts[name] = (root / name).read_text(encoding="utf-8")
        found = [int(m.group(1).replace(",", "")) for m in re.finditer(pattern, texts[name], re.M)]
        if not found:
            errors.append(f"{name}: no text matches /{pattern}/ (the wording changed; update {Path(__file__).name})")
        for got in found:
            if got != want[key]:
                errors.append(f"{name}: {key} is {got:,} in the text, {want[key]:,} from the results (/{pattern}/)")

    if errors:
        print("Doc counts differ from results/summary.json or results/ai_read/summary.json:", file=sys.stderr)
        for e in errors:
            print("  " + e, file=sys.stderr)
        return 1
    print(f"{', '.join(sorted(texts))} match the results: faults {want['faults']:,}, live {want['live']:,}, "
          f"proved ok {want['proved_ok']:,}, AI-read {want['ai_read']:,} (live {want['ai_read_live']:,}) "
          f"({len(CHECKS)} checks)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
