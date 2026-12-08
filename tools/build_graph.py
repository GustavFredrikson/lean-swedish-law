#!/usr/bin/env python3
"""Build the act-level citation graph for the 3D explorer (docs/graph/data/graph.json).

Reads build/structure.jsonl and build/refs.jsonl (tools/sfs_parse.py, tools/sfs_refs.py), results/faults.csv,
the SweLaw/R Lean modules and, if given, laws.csv from the lexifina/sweden-law clone (for departments):

  tools/build_graph.py [ROOT] [path/to/sweden-law]

Nodes are acts: every act in force, plus each repealed act that a proved fault points at. Edges are the proved
references (result "ok", not historical, not internal) aggregated to (citing act, cited act), weighted by the number
of distinct citing places. Fault edges are the kernel-proved faults of results/faults.csv between two acts, split
into live law and spent provisions (temporary, past period, earlier law, treaty). Everything is deterministic and
uses the standard library only.
"""
import csv, json, os, re, sys
from collections import Counter, defaultdict

ROOT = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.path.dirname(ROOT), "sweden-law")
OUT = os.path.join(ROOT, "docs", "graph", "data")
SRC_COMMIT = "773972bb09"

TYPES = ["Grundlag", "Balk", "Lag", "Förordning", "Kungörelse", "Myndighetsföreskrift", "Övrigt"]
GRUNDLAG = {"1974:152", "1949:105", "1991:1469", "1810:0926"}
AGENCY = re.compile(r"^(riksbankens|statistiska|finansinspektionens|försäkringskassans|försäkringsinspektionens|"
                    r"statens|riksförsäkringsverkets|riksrevisionsverkets|riksskattenämndens|socialstyrelsens|"
                    r"riksförsäkringsanstaltens|bankinspektionens|.*(?:verkets|styrelsens|nämndens|myndighetens|"
                    r"inspektionens|byråns|kollegiets|ämbetets|kontorets|institutets))\b")


SHORT = {"1974:152": "Regeringsform (1974:152)"}


def clean_title(t):
    t = t.split("/Rubriken träder i kraft")[0]
    t = re.sub(r"/[^/]*/", " ", t)
    t = re.sub(r"\*\S*", " ", t)
    t = re.sub(r"\s+", " ", t).strip().rstrip(";").strip()
    return t


def act_type(sfs, title):
    if sfs in GRUNDLAG:
        return 0
    t = re.sub(r"^kungl\.\s*maj:ts\s+", "", title.lower())
    first = t.split(" ")[0] if t else ""
    if first.endswith("balk") or first.endswith("balken"):
        return 1
    if first == "lag":
        return 2
    if first.startswith("förordning"):
        return 3
    if first in ("kungörelse", "tillkännagivande", "kungörelsen"):
        return 4
    if AGENCY.match(t):
        return 5
    if "lag (" in t[:40]:
        return 2
    if "förordning (" in t[:60]:
        return 3
    if "kungörelse (" in t[:80] or "tillkännagivande (" in t[:80]:
        return 4
    return 6


def department(d):
    words = []
    for w in d.split():
        if words and not words[-1].endswith(".") and (w[:1].isupper() or w.startswith("/") or any(c.isdigit() for c in w)):
            break
        words.append(w)
        if w.endswith("departementet"):
            break
    return " ".join(words) or "Okänt"


def chapter_of(art):
    if not art:
        return None
    if art.startswith("kap-"):
        return art[4:]
    if ":" in art:
        return art.split(":", 1)[0]
    return None


def main():
    acts = {}
    by_sfs = {}
    for line in open(os.path.join(ROOT, "build", "structure.jsonl"), encoding="utf-8"):
        a = json.loads(line)
        acts[a["id"]] = a
        by_sfs.setdefault(a["sfs"], a["id"])

    depts = {}
    laws = os.path.join(SRC, "laws.csv")
    if os.path.exists(laws):
        with open(laws, encoding="utf-8") as fh:
            for r in csv.DictReader(fh):
                depts[r["path"]] = department(r["department"]) if r["department"] else "Okänt"
    else:
        print(f"  note: {laws} not found, departments left empty")

    # 1. Proved references, aggregated to act pairs
    edges = Counter()
    chap_in = defaultdict(Counter)   # cited act -> chapter -> distinct citing places from other acts
    seen = set()
    for line in open(os.path.join(ROOT, "build", "refs.jsonl"), encoding="utf-8"):
        r = json.loads(line)
        if r["result"] != "ok" or r["historical"] or r["scope"] == "internal?":
            continue
        sa, spar, spath = r["src"]
        da, dart, _ = r["dst"]
        if not da or da == sa or da not in acts or sa not in acts:
            continue
        key = (sa, spar, spath, da, dart)
        if key in seen:
            continue
        seen.add(key)
        edges[(sa, da)] += 1
        ch = chapter_of(dart)
        if ch:
            chap_in[da][ch] += 1

    # 2. Proved faults
    faults = []
    with open(os.path.join(ROOT, "results", "faults.csv"), encoding="utf-8") as fh:
        for r in csv.DictReader(fh):
            if r["basis"] != "proved":
                continue
            faults.append(r)

    # 3. Lean modules holding each act's proved references (SweLaw/R/R<n>.lean)
    rmods = defaultdict(set)
    rdir = os.path.join(ROOT, "SweLaw", "R")
    first_id = re.compile(r'^\s*⟨⟨[^,]+, \d+, "([^"]+)"')
    for fn in sorted(os.listdir(rdir)):
        m = re.match(r"R(\d+)\.lean$", fn)
        if not m:
            continue
        n = int(m.group(1))
        with open(os.path.join(rdir, fn), encoding="utf-8") as fh:
            for line in fh:
                mm = first_id.match(line)
                if mm:
                    rmods[mm.group(1)].add(n)

    # Node set: acts in force, plus repealed acts that faults point at
    fault_dst = set()
    for f in faults:
        d = by_sfs.get(f["dst_act"])
        if d:
            fault_dst.add(d)
    ids = sorted({a for a, x in acts.items() if x["status"] == "inForce"} | fault_dst,
                 key=lambda a: (acts[a]["year"], acts[a]["sfs"]))
    idx = {a: i for i, a in enumerate(ids)}

    in_refs, in_acts, out_refs, out_acts = Counter(), Counter(), Counter(), Counter()
    for (s, t), w in edges.items():
        out_refs[s] += w; out_acts[s] += 1
        in_refs[t] += w; in_acts[t] += 1

    f_live, f_spent = Counter(), Counter()
    fault_edges = defaultdict(lambda: [0, 0])
    fault_rows = defaultdict(list)
    ctx_code = {"live": 0, "temporary": 1, "past_period": 2, "earlier_law": 3, "treaty": 4, "redirected": 5}
    for f in faults:
        s = by_sfs.get(f["src_act"])
        d = by_sfs.get(f["dst_act"])
        if s not in idx:
            continue
        live = f["context"] == "live"
        (f_live if live else f_spent)[s] += 1
        if d in idx and d != s:
            fault_edges[(s, d)][0 if live else 1] += 1
        par = f["src_par"].replace(":", " kap. ") + " §" if f["src_par"] else ""
        fault_rows[idx[s]].append([
            f["words"], idx.get(d, -1), f["dst_title"] if d not in idx else "", f["dst_par"], par,
            ctx_code.get(f["context"], 9), f["lean_module"], f["result"],
        ])

    dept_names = sorted({depts.get(acts[a].get("path", ""), "Okänt") for a in ids})
    dept_idx = {d: i for i, d in enumerate(dept_names)}

    nodes = []
    for a in ids:
        x = acts[a]
        title = SHORT.get(x["sfs"]) or clean_title(x["title"])
        nodes.append([
            x["sfs"], title, act_type(x["sfs"], title), dept_idx[depts.get(x.get("path", ""), "Okänt")],
            0 if x["status"] == "inForce" else 1, x.get("path", ""),
            in_refs[a], in_acts[a], out_refs[a], out_acts[a], f_live[a], f_spent[a],
            sorted(rmods.get(a, ())),
        ])

    links = [[idx[s], idx[t], w] for (s, t), w in sorted(edges.items(), key=lambda kv: (idx[kv[0][0]], idx[kv[0][1]]))]
    flinks = [[idx[s], idx[t], v[0], v[1]] for (s, t), v in sorted(fault_edges.items(),
                                                                  key=lambda kv: (idx[kv[0][0]], idx[kv[0][1]]))]
    chapters = {str(idx[a]): sorted(c.items(), key=lambda kv: (-kv[1], kv[0]))
                for a, c in sorted(chap_in.items(), key=lambda kv: idx[kv[0]]) if a in idx}
    fault_out = {str(k): v for k, v in sorted(fault_rows.items())}

    meta = {
        "src_commit": SRC_COMMIT,
        "acts": len(nodes),
        "acts_in_force": sum(1 for n in nodes if n[4] == 0),
        "links": len(links),
        "link_refs": sum(edges.values()),
        "fault_links": len(flinks),
        "faults": len(faults),
        "faults_live": sum(f_live.values()),
        "faults_spent": sum(f_spent.values()),
        "contexts": ["live", "temporary", "past period", "earlier law", "treaty", "redirected by a general rule"],
    }
    os.makedirs(OUT, exist_ok=True)
    path = os.path.join(OUT, "graph.json")
    with open(path, "w", encoding="utf-8") as fh:
        json.dump({"meta": meta, "types": TYPES, "depts": dept_names, "nodes": nodes, "links": links,
                   "faultLinks": flinks, "chapters": chapters, "faults": fault_out},
                  fh, ensure_ascii=False, separators=(",", ":"))
        fh.write("\n")
    print(f"  wrote {os.path.relpath(path, ROOT)}: {os.path.getsize(path) / 1024:.0f} KB, "
          f"{meta['acts']} acts, {meta['links']} links ({meta['link_refs']} refs), {meta['fault_links']} fault links")


if __name__ == "__main__":
    main()
