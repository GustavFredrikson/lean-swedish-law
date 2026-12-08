#!/usr/bin/env python3
"""Point-in-time legal status CLI: check whether an SFS statute was in force on a given date.

Usage:
  python3 tools/as_of.py 2026-05-31 1996:67
  python3 tools/as_of.py 2026-06-01 1996:67
  python3 tools/as_of.py 2010-01-01 1985:1100
"""
import argparse, csv, os, re, sys

DATE_RE = re.compile(r"^(\d{4})-(\d{2})-(\d{2})$")


def parse_date(s):
    m = DATE_RE.match((s or "").strip())
    return (int(m.group(1)), int(m.group(2)), int(m.group(3))) if m else None


def main():
    ap = argparse.ArgumentParser(description="Check SFS statute validity on a given date (YYYY-MM-DD).")
    ap.add_argument("date", help="Date in YYYY-MM-DD format")
    ap.add_argument("sfs", help="SFS number (e.g. 1996:67 or 2010:800)")
    ap.add_argument("--src", default=None, help="Path to lexifina/sweden-law clone (default: ../sweden-law)")
    args = ap.parse_args()

    dt = parse_date(args.date)
    if not dt:
        sys.stderr.write(f"Invalid date: {args.date} (expected YYYY-MM-DD)\n")
        sys.exit(2)

    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    src = args.src or os.path.join(os.path.dirname(root), "sweden-law")
    laws_csv = os.path.join(src, "laws.csv")
    if not os.path.exists(laws_csv):
        sys.stderr.write(f"Could not find {laws_csv}. Pass --src /path/to/sweden-law.\n")
        sys.exit(1)

    for r in csv.DictReader(open(laws_csv, encoding="utf-8")):
        if r["sfs"].strip() == args.sfs.strip():
            vf = parse_date(r.get("in_force")) or parse_date(r.get("record_from")) or parse_date(r.get("issued"))
            vu = parse_date(r.get("repealed"))
            in_force = (vf is None or vf <= dt) and (vu is None or dt < vu)
            state = "IN FORCE" if in_force else ("NOT YET IN FORCE" if vf and dt < vf else "REPEALED")
            print(f"{r['title']}")
            print(f"  As of {args.date}: {state}")
            print(f"  Effective from: {r.get('in_force') or r.get('record_from') or r.get('issued') or 'unknown'}")
            if r.get("repealed"):
                print(f"  Repealed:       {r['repealed']} (by SFS {r.get('repealed_by') or '?'})")
            return

    sys.stderr.write(f"Unknown SFS statute: {args.sfs}\n")
    sys.exit(1)


if __name__ == "__main__":
    main()
