#!/usr/bin/env python3
"""Write the generated Lean layers from build/structure.jsonl and build/refs.jsonl.

  SweLaw/S/<bucket>.lean, SweLaw/S/<bucket>/P<k>.lean   every act (one bucket per year, decade or century)
  SweLaw/R/R<k>.lean                                    references that resolve, proved by `decide +kernel` (400 a module)
  SweLaw/F/F<k>.lean                                    faults with their evidence, proved by `decide +kernel` (100 a module)
  results/faults.csv, results/faults.jsonl, results/summary.json

Deterministic: the same inputs give the same files. No network, no language model.
"""
import csv, hashlib, json, os, re, shutil, sys
from collections import defaultdict, Counter

ROOT = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC_COMMIT = "773972bb09"
B = os.path.join(ROOT, "build")
RCHUNK, FCHUNK, PART_LINES = 400, 100, 2500
FAULT_SCOPES = {"internal", "named", "sfs", "same", "act"}
# Proved faults published in SweLaw/F: references to what is no longer in force. A hand-read sample found the reading
# right in about nine of ten. References to a paragraph or stycke that is not there, and broken punkt numbering, are
# far more often a misreading (a list of another act's paragraphs, a chain the rules cut wrongly) than a fault: they
# go to results/candidates.jsonl, unproved, for a reader to check.
PROVED_RESULTS = {"inactive", "actInactive"}


def lit(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ") + '"'


def bucket_of(year):
    if year < 1900:
        return f"c{year // 100}"
    if year < 1970:
        return f"d{year // 10}0"
    return f"y{year}"


def main():
    acts = [json.loads(l) for l in open(os.path.join(B, "structure.jsonl"), encoding="utf-8")]
    refs = [json.loads(l) for l in open(os.path.join(B, "refs.jsonl"), encoding="utf-8")]
    for d in ("S", "R", "F"):
        shutil.rmtree(os.path.join(ROOT, "SweLaw", d), ignore_errors=True)
        os.makedirs(os.path.join(ROOT, "SweLaw", d))
    os.makedirs(os.path.join(ROOT, "results"), exist_ok=True)

    # ---- catalogue ------------------------------------------------------------------------------------------------
    buckets = defaultdict(list)
    seen = set()
    for a in acts:
        if a["id"] in seen:
            continue
        seen.add(a["id"])
        if a["status"] == "inForce":
            have = {x["kap"] for x in a["arts"] if x["kap"]}
            for k, st in sorted(a["chapters"].items()):
                if st == "repealed":
                    a["arts"].append({"id": f"kap-{k}", "kap": k, "par": "", "status": "repealed", "subs": [],
                                      "stycken": []})
        else:
            a["arts"] = []
        buckets[bucket_of(a["year"])].append(a)
    pos = {}       # act id -> (bucket, ci)
    apos = {}      # (act id, art id) -> ai
    spos = {}      # (act id, art id, path) -> idx
    byid = {}
    for bk, xs in buckets.items():
        for ci, a in enumerate(xs):
            pos[a["id"]] = (bk, ci)
            byid[a["id"]] = a
            for ai, x in enumerate(a["arts"]):
                apos[(a["id"], x["id"])] = ai
                for si, (p, _) in enumerate(x["subs"]):
                    spos.setdefault((a["id"], x["id"], p), si)

    st_imports = []
    for bk in sorted(buckets):
        xs = buckets[bk]
        parts, cur, n = [], [], 0
        for a in xs:
            lines = [f"noncomputable def «{a['id']}».a{ai} : Art := ⟨{lit(x['id'])}, .{x['status']}, ["
                     + ", ".join(f"({lit(p)}, .{s})" for p, s in x["subs"]) + "]⟩" for ai, x in enumerate(a["arts"])]
            lines.append(f"noncomputable def «{a['id']}».act : Act := ⟨{lit(a['id'])}, .{a['status']}, {a['year']}, ["
                         + ", ".join(f"«{a['id']}».a{ai}" for ai in range(len(a["arts"]))) + "]⟩")
            cur.append("\n".join(lines))
            n += len(lines)
            if n > PART_LINES:
                parts.append(cur); cur, n = [], 0
        if cur:
            parts.append(cur)
        os.makedirs(os.path.join(ROOT, "SweLaw", "S", bk), exist_ok=True)
        for pi, chunk in enumerate(parts):
            with open(os.path.join(ROOT, "SweLaw", "S", bk, f"P{pi}.lean"), "w", encoding="utf-8") as f:
                f.write(f"import SweLaw.Kernel.Basic\n\nnamespace SweLaw.S.{bk}\nopen SweLaw\n\n" + "\n\n".join(chunk)
                        + f"\n\nend SweLaw.S.{bk}\n")
        with open(os.path.join(ROOT, "SweLaw", "S", f"{bk}.lean"), "w", encoding="utf-8") as f:
            f.write("".join(f"import SweLaw.S.{bk}.P{pi}\n" for pi in range(len(parts))) + "import SweLaw.Kernel.Index\n\n"
                    f"namespace SweLaw.S.{bk}\nopen SweLaw\n\n/-- Every act of the bucket `{bk}` held in the catalogue, in force or not. -/\n"
                    "noncomputable def cat : List Act := [" + ", ".join(f"«{a['id']}».act" for a in xs) + "]\n\n"
                    "-- `cat` lists exactly the acts declared under this namespace, each once.\n"
                    f"#index_complete SweLaw.S.{bk}.cat : SweLaw.Act under SweLaw.S.{bk}\n\nend SweLaw.S.{bk}\n")
        st_imports.append(f"SweLaw.S.{bk}")
    with open(os.path.join(ROOT, "SweLaw", "Structure.lean"), "w") as f:
        f.write("".join(f"import {m}\n" for m in st_imports))

    def loc(act, art=None, path=""):
        bk, ci = pos[act]
        if art is None:
            return f"⟨SweLaw.S.{bk}.cat, {ci}, {lit(act)}, none, \"\", \"\", none⟩", bk
        ai = apos[(act, art)]
        idx = "none" if path == "" else f"some {spos[(act, art, path)]}"
        return f"⟨SweLaw.S.{bk}.cat, {ci}, {lit(act)}, some {ai}, {lit(art)}, {lit(path)}, {idx}⟩", bk

    def src_ok(r):
        return (r["src"][0], r["src"][1], r["src"][2]) in spos

    # ---- references -------------------------------------------------------------------------------------------------
    ok_refs, seen = [], set()
    for r in refs:
        if r["result"] != "ok" or r["scope"] == "internal?" or not src_ok(r):
            continue
        key = (tuple(r["src"]), tuple(r["dst"]))
        if key in seen:
            continue
        seen.add(key)
        ok_refs.append(r)
    r_imports = []
    for k in range(0, len(ok_refs), RCHUNK):
        ch = ok_refs[k:k + RCHUNK]
        imps, items = set(), []
        for r in ch:
            s, b1 = loc(*r["src"])
            if r["dst"][1] in ("", None):
                d, b2 = loc(r["dst"][0])
            else:
                d, b2 = loc(r["dst"][0], r["dst"][1], r["dst"][2])
            imps |= {b1, b2}
            items.append(f"  ⟨{s}, {d}⟩")
        m = k // RCHUNK
        with open(os.path.join(ROOT, "SweLaw", "R", f"R{m}.lean"), "w", encoding="utf-8") as f:
            f.write("import SweLaw.Kernel.Basic\n" + "".join(f"import SweLaw.S.{b}\n" for b in sorted(imps))
                    + f"\nnamespace SweLaw.R.R{m}\nopen SweLaw\n\nnoncomputable def refs : List Ref := [\n"
                    + ",\n".join(items) + "]\n\n/-- Every reference here starts at a stycke that exists and lands on a "
                    "paragraph, stycke or act in force. -/\ntheorem ok : refs.all Ref.ok = true := by decide +kernel\n\n"
                    f"end SweLaw.R.R{m}\n")
        r_imports.append(f"SweLaw.R.R{m}")
    with open(os.path.join(ROOT, "SweLaw", "Refs.lean"), "w") as f:
        f.write("".join(f"import {m}\n" for m in r_imports))

    # ---- faults -----------------------------------------------------------------------------------------------------
    def cite(act_id, art):
        a = byid[act_id]
        sfs = a["sfs"]
        if not art:
            return f"SFS {sfs}"
        if art.startswith("kap-"):
            return f"{art[4:]} kap. SFS {sfs}"
        if art == "ingress":
            return f"SFS {sfs}"
        if ":" in art:
            k, p = art.split(":")
            return f"{k} kap. {p} § SFS {sfs}"
        return f"{art} § SFS {sfs}"

    def path_words(p):
        if not p:
            return ""
        out = []
        for seg in p.split("/"):
            if seg.startswith("st-"):
                out.append(f"stycke {seg[3:]}")
            elif seg.startswith("p-"):
                out.append(f"punkt {seg[2:]}")
        return " " + ", ".join(out)

    faults, fseen, candidates = [], set(), []

    def add(kind, family, site_ref, words, ev, ev_imps, note, extra):
        site, b1 = loc(*site_ref)
        fid = hashlib.sha1(json.dumps([kind, site_ref, words, ev], ensure_ascii=False).encode()).hexdigest()[:12]
        if fid in fseen:
            return
        fseen.add(fid)
        faults.append({"id": fid, "kind": kind, "family": family, "site": site, "ev": ev,
                       "imps": {b1} | ev_imps, "words": words, "note": note, **extra})

    for r in refs:
        if r["result"] not in ("noArt", "noSub", "inactive", "actInactive") or r["historical"] \
                or r["scope"] not in FAULT_SCOPES or not src_ok(r):
            continue
        da, dart, dpath = r["dst"]
        if dart and dart.startswith("*:"):
            continue
        if r["result"] not in PROVED_RESULTS:
            candidates.append({**r, "src_act": byid[r["src"][0]]["sfs"], "dst_act": byid[da]["sfs"]})
            continue
        src_c = cite(r["src"][0], r["src"][1]) + path_words(r["src"][2])
        extra = {"src_act": byid[r["src"][0]]["sfs"], "src_title": byid[r["src"][0]]["title"],
                 "src_par": r["src"][1], "src_path": r["src"][2], "dst_act": byid[da]["sfs"],
                 "dst_act_id": da,
                 "dst_title": byid[da]["title"], "dst_par": dart or "", "dst_path": dpath or "", "scope": r["scope"],
                 "result": r["result"], "range": r["range"],
                 "source_url": f"https://github.com/lexifina/sweden-law/tree/{SRC_COMMIT}/{byid[r['src'][0]]['path']}"}
        bk, ci = pos[da]
        if r["result"] == "noArt":
            ev = f".noArt SweLaw.S.{bk}.cat {ci} {lit(da)} {lit(dart)}"
            note = f"{src_c} cites {cite(da, dart)}, which is not in the act's current text."
            add("danglingRef", "reference", r["src"], r["words"], ev, {bk}, note, extra)
        elif r["result"] == "noSub":
            l, _ = loc(da, dart, "")
            ev = f".noSub {l} {lit(dpath)}"
            note = f"{src_c} cites {cite(da, dart)}{path_words(dpath)}, which the paragraph does not have."
            add("danglingRef", "reference", r["src"], r["words"], ev, {bk}, note, extra)
        elif r["result"] == "inactive":
            l, _ = loc(da, dart, "")
            ev = f".inactive {l}"
            what = "a chapter repealed as a whole" if dart.startswith("kap-") else "a paragraph that har upphävts"
            note = f"{src_c} cites {cite(da, dart)}, {what}."
            add("refToInactive", "reference", r["src"], r["words"], ev, {bk}, note, extra)
        else:
            ev = f".actInactive SweLaw.S.{bk}.cat {ci} {lit(da)}"
            note = f"{src_c} cites {byid[da]['title']}, which is {byid[da]['status']}."
            add("refToInactive", "reference", r["src"], r["words"], ev, {bk}, note, extra)

    # Broken punkt numbering (a skipped or doubled number) is not proved here: the stycke and punkt reading is not
    # yet good enough for it (a hand-read sample found mostly misreadings). The kernel keeps `Evidence.gap` and
    # `Evidence.duplicate` for when it is.

    faults.sort(key=lambda f: (f["family"], f["kind"], f["src_act"], f["id"]))
    f_imports = []
    for k in range(0, len(faults), FCHUNK):
        ch = faults[k:k + FCHUNK]
        imps = set().union(*(f["imps"] for f in ch))
        m = k // FCHUNK
        items = [f"  ⟨{lit(f['id'])}, .{f['kind']}, {f['site']}, {lit(f['words'])}, {f['ev']}, {lit(f['note'])}⟩" for f in ch]
        with open(os.path.join(ROOT, "SweLaw", "F", f"F{m}.lean"), "w", encoding="utf-8") as fh:
            fh.write("import SweLaw.Kernel.Fault\n" + "".join(f"import SweLaw.S.{b}\n" for b in sorted(imps))
                     + f"\nnamespace SweLaw.F.F{m}\nopen SweLaw\n\nnoncomputable def faults : List Fault := [\n"
                     + ",\n".join(items) + "]\n\n/-- Every fault here sits on a stycke that exists, and its evidence "
                     "proves it from the structure. -/\ntheorem ok : faults.all Fault.ok = true := by decide +kernel\n\n"
                     f"theorem proved : (faults.filter (·.evidence.proves)).length = {len(ch)} := by decide +kernel\n\n"
                     f"end SweLaw.F.F{m}\n")
        f_imports.append(f"SweLaw.F.F{m}")
    with open(os.path.join(ROOT, "SweLaw", "Faults.lean"), "w") as f:
        f.write("".join(f"import {m}\n" for m in f_imports))
    with open(os.path.join(ROOT, "SweLaw.lean"), "w") as f:
        f.write("import SweLaw.Kernel\nimport SweLaw.Structure\nimport SweLaw.Refs\nimport SweLaw.Faults\n")

    # ---- results ----------------------------------------------------------------------------------------------------
    cols = ["id", "family", "kind", "result", "src_act", "src_title", "src_par", "src_path", "words", "dst_act",
            "dst_title", "dst_par", "dst_path", "scope", "range", "note", "source_url", "lean_module", "basis"]
    with open(os.path.join(ROOT, "results", "faults.csv"), "w", newline="", encoding="utf-8") as fc, \
            open(os.path.join(ROOT, "results", "faults.jsonl"), "w", encoding="utf-8") as fj:
        w = csv.DictWriter(fc, fieldnames=cols, extrasaction="ignore")
        w.writeheader()
        for i, f in enumerate(faults):
            row = {**f, "lean_module": f"SweLaw.F.F{i // FCHUNK}", "basis": "proved"}
            w.writerow(row)
            fj.write(json.dumps({c: row.get(c) for c in cols}, ensure_ascii=False) + "\n")
    with open(os.path.join(ROOT, "results", "candidates.jsonl"), "w", encoding="utf-8") as fh:
        for c in candidates:
            fh.write(json.dumps(c, ensure_ascii=False) + "\n")
    cited_counts = Counter((f["dst_act"], f["dst_title"], byid[f["dst_act_id"]]["status"]) for f in faults)
    with open(os.path.join(ROOT, "results", "by_cited_act.csv"), "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["cited_sfs", "cited_title", "cited_status", "references"])
        for (sfs, title, status), n in sorted(cited_counts.items(), key=lambda kv: (-kv[1], kv[0][0])):
            w.writerow([sfs, title, status, n])
    citing_counts = Counter((f["src_act"], f["src_title"]) for f in faults)
    with open(os.path.join(ROOT, "results", "by_citing_act.csv"), "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["citing_sfs", "citing_title", "references"])
        for (sfs, title), n in sorted(citing_counts.items(), key=lambda kv: (-kv[1], kv[0][0])):
            w.writerow([sfs, title, n])
    inforce = [a for a in acts if a["status"] == "inForce"]
    summary = {
        "acts_in_catalogue": len(acts), "acts_in_force": len(inforce),
        "paragraphs_in_force_acts": sum(len(a["arts"]) for a in inforce),
        "stycken_and_punkter": sum(len(x["subs"]) for a in inforce for x in a["arts"]),
        "references_read": len(refs), "references_proved_ok": len(ok_refs),
        "references_by_result": dict(Counter(r["result"] for r in refs)),
        "faults": len(faults), "unproved_candidates": dict(Counter(c["result"] for c in candidates)), "faults_by_kind": dict(Counter((f["family"] + "/" + f["kind"] + "/" + f["result"]) for f in faults)),
        "modules": {"S": len(st_imports), "R": len(r_imports), "F": len(f_imports)},
    }
    json.dump(summary, open(os.path.join(ROOT, "results", "summary.json"), "w"), indent=1, ensure_ascii=False)
    print(json.dumps(summary, indent=1, ensure_ascii=False))


if __name__ == "__main__":
    main()
