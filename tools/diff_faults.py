#!/usr/bin/env python3
"""Compare two snapshots of results/faults.csv and results/summary.json to produce a Markdown diff report.

Usage:
  python3 tools/diff_faults.py <old_faults.csv> <new_faults.csv> [<old_summary.json> <new_summary.json>]
"""
import csv, json, sys


def load_faults(path):
    with open(path, encoding="utf-8") as fh:
        return {r["id"]: r for r in csv.DictReader(fh)}


def fmt_delta(new, old):
    d = new - old
    sign = "+" if d > 0 else ""
    return f"{old:,} → **{new:,}** ({sign}{d:,})"


def main():
    if len(sys.argv) < 3:
        sys.stderr.write("Usage: tools/diff_faults.py <old_faults.csv> <new_faults.csv> [old_summary.json new_summary.json]\n")
        sys.exit(2)

    old_f = load_faults(sys.argv[1])
    new_f = load_faults(sys.argv[2])

    added = [r for k, r in new_f.items() if k not in old_f]
    removed = [r for k, r in old_f.items() if k not in new_f]
    added_live = [r for r in added if r.get("context") == "live"]
    removed_live = [r for r in removed if r.get("context") == "live"]

    lines = ["## SFS Sync Diff Report", ""]

    if len(sys.argv) >= 5:
        os_ = json.load(open(sys.argv[3], encoding="utf-8"))
        ns_ = json.load(open(sys.argv[4], encoding="utf-8"))
        lines += [
            "| Metric | Change |",
            "|---|---|",
            f"| Statutes in force | {fmt_delta(ns_['acts_in_force'], os_['acts_in_force'])} |",
            f"| Proved valid references | {fmt_delta(ns_['references_proved_ok'], os_['references_proved_ok'])} |",
            f"| Proved faults (all) | {fmt_delta(ns_['faults'], os_['faults'])} |",
            f"| Proved faults (live law) | {fmt_delta(ns_['faults_by_context']['live'], os_['faults_by_context']['live'])} |",
            f"| Proved definitions | {fmt_delta(ns_.get('definitions_proved', 0), os_.get('definitions_proved', 0))} |",
            "",
        ]

    lines.append(f"### Newly introduced live-law faults ({len(added_live)})")
    if added_live:
        for r in added_live[:30]:
            lines.append(f"- **{r['src_act']} {r['src_par']}** (`{r['words']}`) → {r['dst_act']} ({r['dst_title']})")
        if len(added_live) > 30:
            lines.append(f"- *… and {len(added_live) - 30} more*")
    else:
        lines.append("- None.")
    lines.append("")

    lines.append(f"### Resolved live-law faults ({len(removed_live)})")
    if removed_live:
        for r in removed_live[:30]:
            lines.append(f"- ~~**{r['src_act']} {r['src_par']}** (`{r['words']}`) → {r['dst_act']}~~")
        if len(removed_live) > 30:
            lines.append(f"- *… and {len(removed_live) - 30} more*")
    else:
        lines.append("- None.")

    print("\n".join(lines))


if __name__ == "__main__":
    main()
