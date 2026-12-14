#!/usr/bin/env python3
"""Build static JSON datasets for the GitHub Pages explorer (docs/data/).

Reads results/ and build/{structure,refs}.jsonl and writes compact JSON:
  docs/data/summary.json      headline counts and breakdowns
  docs/data/faults.json       all kernel-proved faults with context, Lean module, and source link
  docs/data/definitions.json  all kernel-proved statutory definitions grouped by term
  docs/data/impact.json       compact incoming/outgoing cross-reference index for blast-radius lookup
  docs/data/terms.json        terms defined in more than one act, with scope wording and scope proof
"""
import csv, json, os, sys
from collections import Counter, defaultdict

ROOT = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "docs", "data")
SRC_COMMIT = open(os.path.join(ROOT, "SOURCE_COMMIT")).read().strip() if os.path.exists(os.path.join(ROOT, "SOURCE_COMMIT")) else "773972bb09"


def dump(name, obj):
    path = os.path.join(OUT, name)
    with open(path, "w", encoding="utf-8") as fh:
        json.dump(obj, fh, ensure_ascii=False, separators=(",", ":"))
    kb = os.path.getsize(path) / 1024
    print(f"  wrote {name}: {kb:.1f} KB")


def dump_terms():
    """Terms with several meanings (results/terms_several_meanings.csv, from tools/terms_several_meanings.py)."""
    os.makedirs(OUT, exist_ok=True)
    rows = []
    with open(os.path.join(ROOT, "results", "terms_several_meanings.csv"), encoding="utf-8") as fh:
        for r in csv.DictReader(fh):
            rows.append([r["term"], int(r["acts"]), r["src_act"], r["src_title"], r["loc"], r["scope_wording"],
                         r["scope_object"], r["scope_proof"], r["words"]])
    dump("terms.json", rows)


def main():
    os.makedirs(OUT, exist_ok=True)

    # 1. Summary
    summary = json.load(open(os.path.join(ROOT, "results", "summary.json"), encoding="utf-8"))
    summary["src_commit"] = SRC_COMMIT
    dump("summary.json", summary)

    # 2. Faults (compact array of dicts)
    faults = []
    with open(os.path.join(ROOT, "results", "faults.csv"), encoding="utf-8") as fh:
        for r in csv.DictReader(fh):
            faults.append({
                "id": r["id"],
                "res": r["result"],
                "ctx": r["context"],
                "sa": r["src_act"],
                "st": r["src_title"],
                "sp": r["src_par"],
                "spath": r["src_path"],
                "w": r["words"],
                "da": r["dst_act"],
                "dt": r["dst_title"],
                "dp": r["dst_par"],
                "note": r["note"],
                "url": r["source_url"],
                "mod": r["lean_module"],
            })
    dump("faults.json", faults)

    # 3. Definitions grouped by term (sorted by number of distinct statutes descending)
    by_term = defaultdict(list)
    with open(os.path.join(ROOT, "results", "definitions.csv"), encoding="utf-8") as fh:
        for r in csv.DictReader(fh):
            by_term[r["term"]].append({
                "sc": r["scope"],
                "sa": r["src_act"],
                "st": r["src_title"],
                "sp": r["src_par"],
                "spath": r["src_path"],
                "w": r["words"],
                "url": r["source_url"],
                "mod": r["lean_module"],
            })
    defs_grouped = []
    for term, items in by_term.items():
        n_acts = len({x["sa"] for x in items})
        defs_grouped.append({"term": term, "acts": n_acts, "items": items})
    defs_grouped.sort(key=lambda x: (-x["acts"], -len(x["items"]), x["term"]))
    dump("definitions.json", defs_grouped)

    dump_terms()

    # 4. Blast-radius / impact index (per-statute incoming & outgoing external cross-references)
    acts = {}
    for l in open(os.path.join(ROOT, "build", "structure.jsonl"), encoding="utf-8"):
        a = json.loads(l)
        acts[a["id"]] = a

    # Map act_id -> integer index for ultra-compact JSON
    # Include every act that is either cited or citing (plus all in-force acts)
    incoming = defaultdict(lambda: defaultdict(list))  # dst_id -> src_id -> list of (src_par, dst_par)
    outgoing = defaultdict(Counter)                    # src_id -> Counter(dst_id)
    seen = set()

    for l in open(os.path.join(ROOT, "build", "refs.jsonl"), encoding="utf-8"):
        r = json.loads(l)
        if r["historical"] or r["scope"] == "internal?":
            continue
        da, dart, dpath = r["dst"]
        sa, spar, spath = r["src"]
        if not da or da == sa or da not in acts or sa not in acts:
            continue
        key = (sa, spar, spath, da, dart)
        if key in seen:
            continue
        seen.add(key)
        incoming[da][sa].append((spar, dart or ""))
        outgoing[sa][da] += 1

    # Build compact node table for all acts involved in external refs
    used_ids = sorted(set(incoming.keys()) | set(outgoing.keys()), key=lambda aid: acts[aid]["sfs"])
    id_to_idx = {aid: i for i, aid in enumerate(used_ids)}

    nodes = []
    for aid in used_ids:
        a = acts[aid]
        nodes.append([
            a["sfs"],
            a["title"],
            a["status"],
            a.get("path", ""),
        ])

    # For each node index, store compact incoming list:
    # [[src_idx, count, [up to 5 "src_par->dst_par" strings], [unique dst chapters]], ...]
    inc_out = {}
    for da, srcs in incoming.items():
        di = id_to_idx[da]
        rows = []
        for sa, pairs in sorted(srcs.items(), key=lambda kv: (-len(kv[1]), acts[kv[0]]["sfs"])):
            chaps = sorted({
                (dp[4:] if dp.startswith("kap-") else dp.split(":", 1)[0])
                for _, dp in pairs if dp and (":" in dp or dp.startswith("kap-"))
            })
            samples = [f"{sp}→{dp}" if dp else sp for sp, dp in pairs[:5]]
            rows.append([id_to_idx[sa], len(pairs), samples, chaps])
        inc_out[str(di)] = rows

    out_out = {}
    for sa, dsts in outgoing.items():
        si = id_to_idx[sa]
        out_out[str(si)] = [[id_to_idx[da], n] for da, n in dsts.most_common(40)]

    dump("impact.json", {
        "nodes": nodes,       # [sfs, title, status, path]
        "inc": inc_out,       # dst_idx -> [[src_idx, count, samples, dst_chaps], ...]
        "out": out_out,       # src_idx -> [[dst_idx, count], ...]
    })


if __name__ == "__main__":
    main()
