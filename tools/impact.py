#!/usr/bin/env python3
"""Blast-radius / legislative-CI CLI: show what breaks across Swedish law if a statute, chapter, or § changes.

Usage:
  python3 tools/impact.py 2010:800          # everything citing skollagen (2010:800)
  python3 tools/impact.py 2010:800 9        # everything citing skollagen 9 kap.
  python3 tools/impact.py 2010:800 9:15     # everything citing skollagen 9 kap. 15 §
  python3 tools/impact.py 1962:700 3:1 --json
"""
import argparse, json, os, sys
from collections import defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def norm_act_id(sfs):
    if sfs.startswith("sfs-"):
        return sfs
    import re
    return "sfs-" + re.sub(r"[^0-9a-z]+", "-", sfs.lower()).strip("-")


def fmt_par(par):
    if not par or par == "ingress":
        return "(ingress)"
    if par.startswith("kap-"):
        return f"{par[4:]} kap."
    if ":" in par:
        k, p = par.split(":", 1)
        return f"{k} kap. {p} §"
    return f"{par} §"


def main():
    ap = argparse.ArgumentParser(description="Show every Swedish statute/§ citing a target SFS statute, chapter, or §.")
    ap.add_argument("sfs", help="Target SFS number (e.g. 2010:800 or 1962:700)")
    ap.add_argument("target", nargs="?", default=None, help="Optional chapter (e.g. 9) or paragraph (e.g. 9:15 or 5)")
    ap.add_argument("--include-internal", action="store_true", help="Include self-references within the same statute")
    ap.add_argument("--json", action="store_true", help="Output JSON")
    ap.add_argument("--limit", type=int, default=30, help="Max citing statutes to print in text mode (default: 30)")
    args = ap.parse_args()

    refs_path = os.path.join(ROOT, "build", "refs.jsonl")
    struct_path = os.path.join(ROOT, "build", "structure.jsonl")
    if not os.path.exists(refs_path) or not os.path.exists(struct_path):
        sys.stderr.write(
            "Missing build/structure.jsonl or build/refs.jsonl.\n"
            "Run tools/sfs_parse.py and tools/sfs_refs.py first (see REPRODUCE.md).\n"
        )
        sys.exit(1)

    acts = {}
    for l in open(struct_path, encoding="utf-8"):
        a = json.loads(l)
        acts[a["id"]] = a

    tid = norm_act_id(args.sfs)
    if tid not in acts:
        sys.stderr.write(f"Unknown SFS statute: {args.sfs} (looked up {tid})\n")
        sys.exit(1)

    target_act = acts[tid]
    want = args.target

    def matches_dst(dart):
        if want is None:
            return True
        if not dart:
            return False
        if ":" in want or not target_act["chaptered"]:
            return dart == want
        return dart == f"kap-{want}" or dart.startswith(f"{want}:")

    by_citing = defaultdict(list)
    seen = set()
    for l in open(refs_path, encoding="utf-8"):
        r = json.loads(l)
        if r["historical"] or r["scope"] == "internal?":
            continue
        da, dart, dpath = r["dst"]
        if da != tid or not matches_dst(dart):
            continue
        sa, spar, spath = r["src"]
        if not args.include_internal and sa == tid:
            continue
        key = (sa, spar, spath, dart, dpath)
        if key in seen:
            continue
        seen.add(key)
        by_citing[sa].append({
            "src_par": spar,
            "src_path": spath,
            "dst_par": dart or "",
            "dst_path": dpath or "",
            "words": r["words"],
            "result": r["result"],
        })

    ranked = sorted(by_citing.items(), key=lambda kv: (-len(kv[1]), acts[kv[0]]["sfs"]))
    total_refs = sum(len(v) for _, v in ranked)

    if args.json:
        out = {
            "target_sfs": target_act["sfs"],
            "target_title": target_act["title"],
            "target_status": target_act["status"],
            "filter": want,
            "citing_statutes": len(ranked),
            "citing_references": total_refs,
            "dependents": [
                {"sfs": acts[sa]["sfs"], "title": acts[sa]["title"], "references": rs}
                for sa, rs in ranked
            ],
        }
        print(json.dumps(out, indent=2, ensure_ascii=False))
        return

    scope_label = f" {fmt_par(want) if ':' in want or not target_act['chaptered'] else want + ' kap.'}" if want else ""
    print(f"Target: {target_act['title']} [{target_act['status']}]{scope_label}")
    print(f"Impact: {total_refs} cross-references across {len(ranked)} external statutes in force\n")
    for sa, rs in ranked[:args.limit]:
        a = acts[sa]
        sample = ", ".join(f"{fmt_par(x['src_par'])} ({x['words']})" for x in rs[:3])
        more = f" (+{len(rs) - 3} more)" if len(rs) > 3 else ""
        print(f"  {len(rs):3d}  {a['sfs']}  {a['title']}")
        print(f"       {sample}{more}")
    if len(ranked) > args.limit:
        print(f"\n... and {len(ranked) - args.limit} more statutes (pass --limit or --json for all).")


if __name__ == "__main__":
    main()
