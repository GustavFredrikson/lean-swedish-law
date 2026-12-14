#!/usr/bin/env python3
"""Check that the headline counts in README.md and REPORT.md match results/summary.json.

  python3 -I scripts/check_readme_counts.py [<repo root>]

Checks the number of proved faults ("faults"), of live faults ("faults_by_context.live"), of references proved correct
("references_proved_ok"), and the faults that are not live (faults - live). Each check is a pattern on the wording of
the docs; a pattern that no longer matches is an error too, so a reworded sentence cannot slip past. Exits 1 on any
mismatch. Standard library only.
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

    errors = []
    texts = {}
    for name, key, pattern in CHECKS:
        if name not in texts:
            texts[name] = (root / name).read_text(encoding="utf-8")
        found = [int(m.group(1).replace(",", "")) for m in re.finditer(pattern, texts[name])]
        if not found:
            errors.append(f"{name}: no text matches /{pattern}/ (the wording changed; update {Path(__file__).name})")
        for got in found:
            if got != want[key]:
                errors.append(f"{name}: {key} is {got:,} in the text, {want[key]:,} in results/summary.json "
                              f"(/{pattern}/)")

    if errors:
        print("README/REPORT counts differ from results/summary.json:", file=sys.stderr)
        for e in errors:
            print("  " + e, file=sys.stderr)
        return 1
    print(f"README.md and REPORT.md match results/summary.json: faults {want['faults']:,}, live {want['live']:,}, "
          f"proved ok {want['proved_ok']:,} ({len(CHECKS)} checks)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
