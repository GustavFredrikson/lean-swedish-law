#!/usr/bin/env python3
"""Extract statutory definitions from Swedish acts in force by fixed rules (no language model).

Reads build/structure.jsonl and writes:
  SweLaw/D/D<k>.lean        definitions proved to sit on an in-force stycke via `decide +kernel` (200 a module)
  SweLaw/Defs.lean          top-level import of SweLaw.D.*
  results/definitions.csv   every extracted definition with quoted words and source link
  results/defined_terms.csv terms defined across Swedish law, ranked by number of distinct statutes
  results/summary.json      updated with definition counts
"""
import csv, json, os, re, shutil, sys
from collections import defaultdict

ROOT = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
B = os.path.join(ROOT, "build")
SRC_COMMIT = open(os.path.join(ROOT, "SOURCE_COMMIT")).read().strip() if os.path.exists(os.path.join(ROOT, "SOURCE_COMMIT")) else "773972bb09"
DCHUNK = 200

SCOPE_WORDS = r"(?P<sc>lag|förordning|balk|kapitel|paragraf|kungörelse|stadga|instruktion|ordning)"
# Pattern 1: "Med <term> avses i denna lag/förordning/balk/kapitel/paragraf ..."
P1 = re.compile(
    rf"\bMed\s+(?P<term>[^,.;:()]{{2,65}}?)\s+avses\s+i\s+(?:denna|detta)\s+{SCOPE_WORDS}\b",
    re.I,
)
# Pattern 2: "I denna lag/förordning/... avses med <term> <det/en/ett/...>"
P2 = re.compile(
    rf"\bI\s+(?:denna|detta)\s+{SCOPE_WORDS}\s+(?:avses\s+med|betyder)\s+(?P<term>[^,.;:()]{{2,65}}?)"
    r"(?:\s+(?:en|ett|den|det|de|sådan|sådant|sådana|följande|varje|all|allt|alla|någon|något)\b|:)",
    re.I,
)
# Pattern 3: Lead-in "I denna lag avses med" / "I denna lag betyder" followed by colon-separated items "<term>: <meaning>"
P3_LEAD = re.compile(
    rf"\bI\s+(?:denna|detta)\s+{SCOPE_WORDS}\s+(?:avses\s+med|betyder|har\s+följande\s+(?:ord|uttryck|begrepp)\s+den\s+betydelse)\b",
    re.I,
)
TRAILER = re.compile(r"^(?:Lag|Förordning|Kungörelse|Föreskrift)\s*\(\d{4}:", re.I)
STRIP_PREFIX = re.compile(r"^(?:uttrycket|begreppet|ordet|termen|beteckningen)\s+", re.I)


def lit(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ") + '"'


def bucket_of(year):
    if year < 1900:
        return f"c{year // 100}"
    if year < 1970:
        return f"d{year // 10}0"
    return f"y{year}"


def norm_scope(word):
    w = word.lower()
    if w == "kapitel":
        return "chapter"
    if w == "paragraf":
        return "paragraph"
    return "act"


def clean_term(raw):
    t = raw.strip()
    t = re.sub(r"^(?:\d+\.\s*|[-–•]\s*)", "", t)
    t = STRIP_PREFIX.sub("", t).strip()
    t = t.strip('"\'“”«» ')
    t = re.sub(r"\s+", " ", t).lower()
    if len(t) < 2 or len(t) > 60:
        return None
    if t[0].isdigit() or any(ch in t for ch in "§:/()[]"):
        return None
    if len(t.split()) > 6:
        return None
    if t in ("detta", "det", "den", "de", "följande", "sådan", "sådant", "sådana", "annat", "andra", "ovannämnda"):
        return None
    return t


def main():
    acts = [json.loads(l) for l in open(os.path.join(B, "structure.jsonl"), encoding="utf-8")]

    # Mirror gen_lean.py's exact catalogue ordering and positional indices
    buckets = defaultdict(list)
    seen = set()
    for a in acts:
        if a["id"] in seen:
            continue
        seen.add(a["id"])
        if a["status"] == "inForce":
            for k, st in sorted(a["chapters"].items()):
                if st == "repealed":
                    a["arts"].append({"id": f"kap-{k}", "kap": k, "par": "", "status": "repealed", "subs": [], "stycken": []})
        else:
            a["arts"] = []
        buckets[bucket_of(a["year"])].append(a)

    pos, apos, spos = {}, {}, {}
    for bk, xs in buckets.items():
        for ci, a in enumerate(xs):
            pos[a["id"]] = (bk, ci)
            for ai, x in enumerate(a["arts"]):
                apos[(a["id"], x["id"])] = ai
                for si, (p, _) in enumerate(x["subs"]):
                    spos.setdefault((a["id"], x["id"], p), si)

    defs = []
    seen_defs = set()

    def record(a, x, path, term, scope, text):
        if (a["id"], x["id"], path) not in spos:
            return
        key = (a["id"], x["id"], path, term)
        if key in seen_defs:
            return
        seen_defs.add(key)
        words = re.sub(r"\s+", " ", text).strip()
        if len(words) > 200:
            words = words[:197].rstrip() + "..."
        defs.append({
            "term": term,
            "scope": scope,
            "act_id": a["id"],
            "src_act": a["sfs"],
            "src_title": a["title"],
            "src_par": x["id"],
            "src_path": path,
            "words": words,
            "source_url": f"https://github.com/lexifina/sweden-law/tree/{SRC_COMMIT}/{a['path']}",
        })

    for a in acts:
        if a["status"] != "inForce":
            continue
        for x in a["arts"]:
            if x["status"] != "inForce":
                continue
            stycken = x["stycken"]
            i = 0
            while i < len(stycken):
                st = stycken[i]
                path = f"st-{i + 1}"
                m1 = P1.search(st)
                if m1:
                    term = clean_term(m1.group("term"))
                    if term:
                        record(a, x, path, term, norm_scope(m1.group("sc")), st)
                    i += 1
                    continue
                m3 = P3_LEAD.search(st)
                if m3:
                    sc = norm_scope(m3.group("sc"))
                    found_list = False
                    j = i + 1
                    while j < len(stycken):
                        nxt = stycken[j]
                        if TRAILER.match(nxt):
                            break
                        if ":" in nxt[:75]:
                            raw_term = nxt.split(":", 1)[0]
                            term = clean_term(raw_term)
                            if term:
                                record(a, x, f"st-{j + 1}", term, sc, nxt)
                                found_list = True
                                j += 1
                                continue
                        break
                    if found_list:
                        i = j
                        continue
                    m2 = P2.search(st)
                    if m2:
                        term = clean_term(m2.group("term"))
                        if term:
                            record(a, x, path, term, norm_scope(m2.group("sc")), st)
                i += 1

    defs.sort(key=lambda d: (d["term"], d["src_act"], d["src_par"], d["src_path"]))

    # Write SweLaw/D/D<k>.lean
    d_dir = os.path.join(ROOT, "SweLaw", "D")
    shutil.rmtree(d_dir, ignore_errors=True)
    os.makedirs(d_dir)
    d_imports = []
    for k in range(0, len(defs), DCHUNK):
        ch = defs[k:k + DCHUNK]
        m = k // DCHUNK
        imps, items = set(), []
        for d in ch:
            bk, ci = pos[d["act_id"]]
            ai = apos[(d["act_id"], d["src_par"])]
            idx = spos[(d["act_id"], d["src_par"], d["src_path"])]
            imps.add(bk)
            loc = f"⟨SweLaw.S.{bk}.cat, {ci}, {lit(d['act_id'])}, some {ai}, {lit(d['src_par'])}, {lit(d['src_path'])}, some {idx}⟩"
            items.append(f"  ⟨{lit(d['term'])}, .{d['scope']}, {loc}, {lit(d['words'])}⟩")
            d["lean_module"] = f"SweLaw.D.D{m}"
        with open(os.path.join(d_dir, f"D{m}.lean"), "w", encoding="utf-8") as fh:
            fh.write(
                "import SweLaw.Kernel.Def\n"
                + "".join(f"import SweLaw.S.{b}\n" for b in sorted(imps))
                + f"\nnamespace SweLaw.D.D{m}\nopen SweLaw\n\nnoncomputable def defs : List Def := [\n"
                + ",\n".join(items)
                + "]\n\n/-- Every definition here has a non-empty term and sits on an in-force stycke. -/\n"
                "theorem ok : defs.all Def.ok = true := by decide +kernel\n\n"
                f"end SweLaw.D.D{m}\n"
            )
        d_imports.append(f"SweLaw.D.D{m}")

    with open(os.path.join(ROOT, "SweLaw", "Defs.lean"), "w", encoding="utf-8") as fh:
        fh.write("".join(f"import {m}\n" for m in d_imports))

    # Write results/definitions.csv and results/defined_terms.csv
    cols = ["term", "scope", "src_act", "src_title", "src_par", "src_path", "words", "source_url", "lean_module"]
    with open(os.path.join(ROOT, "results", "definitions.csv"), "w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=cols, extrasaction="ignore", lineterminator="\n")
        w.writeheader()
        w.writerows(defs)

    by_term = defaultdict(list)
    for d in defs:
        by_term[d["term"]].append(d)
    term_rows = []
    for term, ds in by_term.items():
        unique_acts = sorted({d["src_act"] for d in ds})
        term_rows.append((len(unique_acts), len(ds), term, ", ".join(unique_acts[:8])))
    term_rows.sort(key=lambda r: (-r[0], -r[1], r[2]))
    with open(os.path.join(ROOT, "results", "defined_terms.csv"), "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh, lineterminator="\n")
        w.writerow(["term", "acts", "definitions", "sample_acts"])
        for n_acts, n_defs, term, sample in term_rows:
            w.writerow([term, n_acts, n_defs, sample])

    # Update results/summary.json
    sum_path = os.path.join(ROOT, "results", "summary.json")
    s = json.load(open(sum_path, encoding="utf-8"))
    s["definitions_proved"] = len(defs)
    s["unique_defined_terms"] = len(by_term)
    s["multi_act_defined_terms"] = sum(1 for n_acts, _, _, _ in term_rows if n_acts >= 2)
    s["modules"]["D"] = len(d_imports)
    json.dump(s, open(sum_path, "w", encoding="utf-8"), indent=1, ensure_ascii=False)
    print(f"definitions={len(defs)}, unique_terms={len(by_term)}, multi_act_terms={s['multi_act_defined_terms']}, modules_D={len(d_imports)}")


if __name__ == "__main__":
    main()
