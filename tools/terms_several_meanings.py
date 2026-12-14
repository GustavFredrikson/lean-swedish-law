#!/usr/bin/env python3
"""Terms with several meanings: every term that SweLaw/D shows defined in more than one act, with the stated scope of
each definition, and a kernel check that each scope covers the place where the definition sits (no language model).

Reads results/definitions.csv (written by tools/sfs_defs.py, row order = order of SweLaw/D) and the words of the
defining stycken in build/structure.jsonl, and writes:
  results/terms_several_meanings.csv  one row per definition of a term defined in 2+ acts, with its scope wording
  results/terms_several_meanings.md   a short view: one line per term
  results/terms_scope_not_proved.csv  definitions whose scope is not proved, with the reason
  SweLaw/Scope/Sc<k>.lean             for SweLaw.D.D<k>: each proved scope object covers its definition (decide +kernel)
  SweLaw/Scopes.lean                  top-level import of SweLaw.Scope.*
  results/summary.json                updated with the counts

A scope is proved only when the words are plain: "i denna lag/förordning/balk/..." (scope = that act),
"i detta kapitel" in a paragraph "K:N" (scope = chapter K of that act), "i denna paragraf" (scope = that paragraph).
Anything that names more than the act, chapter or paragraph ("i denna lag och i lagen (...)", "i detta kapitel och
i 5 kap.") or that the fixed rules cannot read is listed as not proved.
"""
import csv, json, os, re, shutil, sys
from collections import defaultdict

ROOT = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DCHUNK = 200  # as in tools/sfs_defs.py

SCOPE_PHRASE = re.compile(
    r"\bi\s+(?P<dem>denna|detta)\s+(?P<sc>lag|förordning|balk|kapitel|paragraf|kungörelse|stadga|instruktion|ordning)\b",
    re.I,
)
P3_LEAD = re.compile(
    r"\bI\s+(?:denna|detta)\s+\w+\s+(?:avses\s+med|betyder|har\s+följande\s+(?:ord|uttryck|begrepp)\s+den\s+betydelse)\b",
    re.I,
)
# words right after the scope phrase that widen or narrow it
EXTENDS = re.compile(r"^\s*(?:,|och\b|samt\b|eller\b|utom\b|med\s+undantag\b|förutom\b|liksom\b|i\s+fråga\s+om\b)", re.I)
SCOPE_KIND = {"kapitel": "chapter", "paragraf": "paragraph"}


def lit(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ") + '"'


def scope_phrase(text, term):
    """The scope phrase of the definition of `term` in `text`: the occurrence closest after the term (P1) or
    the first one (P2/lead-in). Returns (match, rest_of_text) or (None, None)."""
    ms = list(SCOPE_PHRASE.finditer(text))
    if not ms:
        return None, None
    m = ms[0]
    pos = text.lower().find(term)
    if pos >= 0:
        after = [x for x in ms if x.start() > pos]
        if after and re.match(r"^\s*avses\s+$", text[pos + len(term):after[0].start()], re.I):
            m = after[0]
    return m, text[m.end():]


def main():
    defs = list(csv.DictReader(open(os.path.join(ROOT, "results", "definitions.csv"), encoding="utf-8")))
    for i, d in enumerate(defs):
        d["module"] = i // DCHUNK
        d["index"] = i % DCHUNK
    acts_by_term = defaultdict(set)
    for d in defs:
        acts_by_term[d["term"]].add(d["src_act"])
    multi = {t for t, s in acts_by_term.items() if len(s) > 1}
    rows = [d for d in defs if d["term"] in multi]
    # terms whose defining acts cite each other (tools/audit_def_conflicts.py, results/definition_conflicts.md)
    conflicts = {r["term"] for r in csv.DictReader(open(os.path.join(ROOT, "results", "definition_conflicts.csv"),
                                                          encoding="utf-8"))}

    # the words of the defining stycken (and of the lead-in for "I denna lag avses med: <term>: ..." lists)
    need = {d["src_act"] for d in rows}
    text = {}
    act_key = {}
    for line in open(os.path.join(ROOT, "build", "structure.jsonl"), encoding="utf-8"):
        a = json.loads(line)
        if a["sfs"] not in need or a["sfs"] in act_key:
            continue
        act_key[a["sfs"]] = a["id"]
        for x in a["arts"]:
            text[(a["sfs"], x["id"])] = x["stycken"]

    proved = defaultdict(list)  # module -> [(index, term, scope object)]
    out, not_proved = [], []
    counts = defaultdict(int)
    for d in rows:
        st = text.get((d["src_act"], d["src_par"]), [])
        k = int(d["src_path"].split("-")[1]) - 1
        own = st[k] if k < len(st) else ""
        m, rest = scope_phrase(own, d["term"])
        source = "stycke"
        if m is None:
            j = k - 1
            while j >= 0 and not P3_LEAD.search(st[j]):
                j -= 1
            if j >= 0:
                m, rest = scope_phrase(st[j], "\0")
                source = f"lead-in st-{j + 1}"
        wording = m.group(0).lower() if m else ""
        art = d["src_par"]
        reason = ""
        if m is None:
            reason = "scope words not found in the defining stycke or its lead-in"
        else:
            kind = SCOPE_KIND.get(m.group("sc").lower(), "act")
            ext = EXTENDS.match(rest)
            if ext:
                tail = re.sub(r"\s+", " ", rest[:60]).rstrip()
                wording = f"{wording}{tail}..."
                reason = "scope words go on past the act, chapter or paragraph (needs legal reading)"
            elif kind != d["scope"]:
                reason = f"scope words read as {kind}, D layer has {d['scope']}"
            elif kind == "chapter" and ":" not in art:
                reason = "\"i detta kapitel\" in a paragraph without a chapter number"
        if reason:
            obj = ""
            not_proved.append({"term": d["term"], "src_act": d["src_act"], "src_par": art, "src_path": d["src_path"],
                               "scope_d": d["scope"], "scope_wording": wording, "status": "not proved",
                               "reason": reason})
        else:
            key = act_key[d["src_act"]]
            if d["scope"] == "act":
                obj = f".act {lit(key)}"
                shown = f"act {d['src_act']}"
            elif d["scope"] == "chapter":
                kap = art.split(":", 1)[0]
                obj = f".chapter {lit(key)} {lit(kap)}"
                shown = f"chapter {kap} of {d['src_act']}"
            else:
                obj = f".paragraph {lit(key)} {lit(art)}"
                shown = f"paragraph {art} of {d['src_act']}"
            proved[d["module"]].append((d["index"], d["term"], obj))
            counts[d["scope"]] += 1
        out.append({
            "term": d["term"],
            "acts": len(acts_by_term[d["term"]]),
            "in_definition_conflicts": "yes" if d["term"] in conflicts else "",
            "src_act": d["src_act"],
            "src_title": d["src_title"],
            "loc": f"{art} {d['src_path']}",
            "scope": d["scope"],
            "scope_wording": wording,
            "wording_from": source if m else "",
            "scope_object": shown if not reason else "",
            "scope_proof": f"SweLaw.Scope.Sc{d['module']}.covers" if not reason else "not proved",
            "lean_module": d["lean_module"],
            "words": d["words"],
        })

    res = os.path.join(ROOT, "results")
    cols = list(out[0].keys())
    with open(os.path.join(res, "terms_several_meanings.csv"), "w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=cols, lineterminator="\n")
        w.writeheader()
        w.writerows(out)
    with open(os.path.join(res, "terms_scope_not_proved.csv"), "w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=["term", "src_act", "src_par", "src_path", "scope_d", "scope_wording",
                                           "status", "reason"], lineterminator="\n")
        w.writeheader()
        w.writerows(not_proved)

    by_term = defaultdict(list)
    for r in out:
        by_term[r["term"]].append(r)
    order = sorted(by_term, key=lambda t: (-len(acts_by_term[t]), -len(by_term[t]), t))
    n_proved = sum(counts.values())
    md = [
        "# Terms with several meanings",
        "",
        f"{len(multi)} of the {len(acts_by_term)} terms defined in `SweLaw/D` ({len(defs)} definitions) are defined in "
        f"more than one act, by {len(out)} definitions. Each definition states its own scope, so the same word can "
        "mean different things in different acts, and the table keeps them apart.",
        "",
        f"Scope proved by `decide +kernel` (`SweLaw/Scope`): {n_proved} definitions "
        f"({counts['act']} act, {counts['chapter']} chapter, {counts['paragraph']} paragraph). "
        f"Not proved: {len(not_proved)} (`terms_scope_not_proved.csv`, with the reason). "
        "Full rows: `terms_several_meanings.csv`. "
        f"{len(conflicts & multi)} of the terms (marked *) are also in `definition_conflicts.md`: their defining acts "
        "cite each other (`tools/audit_def_conflicts.py`).",
        "",
        "| Term | Acts | Definitions (act, place, scope wording) |",
        "|---|---:|---|",
    ]
    for t in order:
        cells = "; ".join(
            f"{r['src_act']} {r['loc'].split()[0]} \"{r['scope_wording'] or '?'}\"" + ("" if r["scope_object"] else " (not proved)")
            for r in by_term[t])
        md.append(f"| {t}{' *' if t in conflicts else ''} | {len(acts_by_term[t])} | {cells.replace('|', '/')} |")
    with open(os.path.join(res, "terms_several_meanings.md"), "w", encoding="utf-8") as fh:
        fh.write("\n".join(md) + "\n")

    sc_dir = os.path.join(ROOT, "SweLaw", "Scope")
    shutil.rmtree(sc_dir, ignore_errors=True)
    os.makedirs(sc_dir)
    mods = []
    for m in sorted(proved):
        items = ",\n".join(f"  ({i}, {lit(t)}, {o})" for i, t, o in proved[m])
        with open(os.path.join(sc_dir, f"Sc{m}.lean"), "w", encoding="utf-8") as fh:
            fh.write(
                "import SweLaw.Kernel.Scope\n"
                f"import SweLaw.D.D{m}\n\n"
                f"namespace SweLaw.Scope.Sc{m}\nopen SweLaw\n\n"
                f"/-- Definitions in `SweLaw.D.D{m}.defs` (by position) of terms defined in more than one act, with the "
                "act, chapter or paragraph their scope words name. -/\n"
                "def claims : List (Nat × String × ScopeObj) := [\n" + items + "]\n\n"
                "/-- Each claim names its definition's term, and its scope object covers the place of the definition. -/\n"
                f"theorem covers : ScopeObj.checkAll SweLaw.D.D{m}.defs claims = true := by decide +kernel\n\n"
                f"end SweLaw.Scope.Sc{m}\n"
            )
        mods.append(f"SweLaw.Scope.Sc{m}")
    with open(os.path.join(ROOT, "SweLaw", "Scopes.lean"), "w", encoding="utf-8") as fh:
        fh.write("".join(f"import {m}\n" for m in mods))

    sum_path = os.path.join(res, "summary.json")
    s = json.load(open(sum_path, encoding="utf-8"))
    s["terms_several_meanings"] = {
        "terms": len(multi),
        "definitions": len(out),
        "scope_proved": {"act": counts["act"], "chapter": counts["chapter"], "paragraph": counts["paragraph"]},
        "scope_not_proved": len(not_proved),
    }
    s["modules"]["Scope"] = len(mods)
    json.dump(s, open(sum_path, "w", encoding="utf-8"), indent=1, ensure_ascii=False)
    print(f"terms={len(multi)}, definitions={len(out)}, proved={dict(counts)}, not_proved={len(not_proved)}")


if __name__ == "__main__":
    main()
