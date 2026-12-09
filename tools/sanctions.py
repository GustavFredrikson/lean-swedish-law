#!/usr/bin/env python3
"""Find penalty, sanction and appeal provisions whose reference does not resolve to law in force. Fixed rules, no
language model.

Why: a broken reference in an ordinary provision is cosmetic, but in a straffbud or a sanktionsavgift it can decide
whether anyone can be punished at all. RF 2 kap. 10 § and BrB 1 kap. 1 § (legality) require the punishable act to be
described in law; a penalty that points at a repealed or missing prohibition may describe nothing.

Input: build/structure.jsonl, build/refs.jsonl (tools/sfs_parse.py, tools/sfs_refs.py), data/time_limits.csv.
Output: results/sanction_candidates.csv, one row per (citing stycke, reference) that is
  * in an act in force and not expired,
  * not marked historical by sfs_refs.py,
  * of result inactive / actInactive (proved: cited §, chapter or act not in force) or noArt / noSub (the cited
    §, stycke or punkt is not in the consolidated text at all: renumbered, never existed, or a parser miss),
  * in a stycke whose words match a penalty, sanction or appeal pattern (column `kind`).
These are candidates, not findings. Each must be read by hand against riksdagen.se, transitional rules included.
"""
import csv, json, os, re, sys
from datetime import date

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TODAY = date(2026, 12, 9).isoformat()

KINDS = [
    ("penalty", re.compile(r"\bdöm(?:s|as|es)\b|\bböter\b|\bfängelse\b|\bstraff(?:et|as|ansvar|bar)?\b|"
                           r"\bförverka(?:s|d|t)?\b|\bförverkande\b|\bansvar enligt\b|\bdagsböter\b", re.I)),
    ("sanction", re.compile(r"sanktionsavgift|straffavgift|överträdelseavgift|förseningsavgift|"
                            r"\bskattetillägg|kontrollavgift|\bvite\b|\bvites\b|tilläggsavgift|särskild avgift|"
                            r"byggsanktionsavgift|marknadsstörningsavgift|ingripandeavgift", re.I)),
    ("appeal", re.compile(r"överklaga|\böverprövning\b|\bbesvär\b", re.I)),
]
BAD = {"inactive", "actInactive", "noArt", "noSub"}


def main():
    expired = set()
    for r in csv.DictReader(open(f"{ROOT}/data/time_limits.csv", encoding="utf-8")):
        if r["tidsbestamd"] and r["tidsbestamd"] < TODAY:
            expired.add(r["sfs"])
    acts, text = {}, {}
    for l in open(f"{ROOT}/build/structure.jsonl", encoding="utf-8"):
        a = json.loads(l)
        acts[a["id"]] = a
        for x in a["arts"]:
            for i, s in enumerate(x["stycken"], 1):
                text[(a["id"], x["id"], f"st-{i}")] = s
            text[(a["id"], x["id"], "_heading")] = x.get("heading") or ""
    rows = []
    for l in open(f"{ROOT}/build/refs.jsonl", encoding="utf-8"):
        r = json.loads(l)
        if r["result"] not in BAD or r["historical"]:
            continue
        a = acts.get(r["src"][0])
        if a is None or a["sfs"] in expired:
            continue
        s = text.get(tuple(r["src"]), "")
        kinds = [k for k, rx in KINDS if rx.search(s)]
        if not kinds:
            continue
        d = acts.get(r["dst"][0]) if r["dst"][0] else None
        rows.append({
            "kind": ";".join(kinds), "result": r["result"],
            "src_act": a["sfs"], "src_title": a["title"], "src_art": r["src"][1], "src_path": r["src"][2],
            "words": r["words"], "dst_act": d["sfs"] if d else "", "dst_title": d["title"] if d else "",
            "dst_art": r["dst"][1] or "", "dst_path": r["dst"][2] or "", "scope": r["scope"],
            "stycke": s[:600],
        })
    order = {"inactive": 0, "actInactive": 1, "noArt": 2, "noSub": 3}
    rows.sort(key=lambda x: ("penalty" not in x["kind"] and "sanction" not in x["kind"], order[x["result"]],
                             x["src_act"], x["src_art"]))
    out = f"{ROOT}/results/sanction_candidates.csv"
    with open(out, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)
    from collections import Counter
    print(len(rows), "candidates ->", out)
    print(Counter((r["kind"], r["result"]) for r in rows).most_common())


if __name__ == "__main__":
    main()
