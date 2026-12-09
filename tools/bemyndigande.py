#!/usr/bin/env python3
"""Check the stated legal basis of every förordning in force, by fixed rules (no language model).

Since about 2010 most new förordningar say which provision gives the government the power to issue them:
"Förordningen är meddelad med stöd av 8 kap. 7 § regeringsformen", or "... med stöd av 15 kap. 14 § miljöbalken
i fråga om 6 kap. 11 §, och 8 kap. 7 § regeringsformen i fråga om övriga bestämmelser". In Sweden this sentence
is information to the reader (Ds 2014:1, avsnitt 8.2.2). The constitution does not require it, unlike art. 80
GG in Germany. A förordning stands or falls on whether a basis exists (RF 8 kap., normprövning under RF 11:14 and
12:10), not on whether it cites it. So what is found here is a stated basis that is wrong, not an invalid rule.
A wrong statement is still worth a look: where the förordning governs matters that need a delegation from
riksdagen (RF 8:2-3), a stated basis that is gone can mean no basis is left.

Input: build/structure.jsonl and build/refs.jsonl (tools/sfs_parse.py, tools/sfs_refs.py), and the clone of
lexifina/sweden-law (argument 1, default ../sweden-law) for the amendment notes ("Lag (2026:507).").
Output: results/bemyndigande.csv and results/bemyndigande_summary.json.

For each förordning in force, the clause (the stycke with "är meddelad med stöd av" and any "- ..." list stycken
that follow it) is split into authority citations (a paragraph of another act) and scope (paragraphs of the
förordning itself, after "i fråga om"). Each authority citation is then classed:

  repealedAct     the cited act is not in force                                    (proved by the structure)
  repealedPar     the cited paragraph or chapter has been repealed                 (proved by the structure)
  missingPar      the cited paragraph is not in the act                            (candidate: may be a misreading)
  noDelegation    the cited paragraph is in force but has no words that give the government power to issue rules
                  ("regeringen" with "föreskrift", "meddela", "bestämm" or "besluta")   (candidate)
  changedSince    the cited paragraph still gives the government power, but it got its present wording after the
                  förordning's clause got its own (candidate: the paragraph may have been renumbered under it)
  rfStale         a regeringsformen paragraph that cannot be a basis for a förordning since the 2011 renumbering
                  (only 8 kap. 3-5, 7, 8 and 11 §§, and the few others listed in RF_OK, can be)
  ok              none of the above
Scope paragraphs of the förordning itself that have been repealed are reported as staleScope (a cosmetic error).
"""
import csv, json, os, re, sys
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUILD = os.path.join(ROOT, "build")
RES = os.path.join(ROOT, "results")
SRC_URL = "https://github.com/lexifina/sweden-law/tree/{commit}/{path}"

CLAUSE = re.compile(r"\b(?:är|har)\s+(?:meddelad|meddelade|meddelats|beslutad)\s+med\s+stöd\s+av\b")
SUBJECT = re.compile(r"(?:förordning|förordningen|bestämmelse|bestämmelserna|föreskrift|kungörelse)", re.I)
DELEG = re.compile(r"regeringen", re.I)
DELEG_VERB = re.compile(r"föreskrift|meddela|bestämm|besluta|förordna", re.I)
RF = "sfs-1974-152"
# Regeringsformen paragraphs a förordning can rest on (current numbering, since 1 January 2011).
RF_OK = {"8:3", "8:4", "8:5", "8:7", "8:8", "8:11", "8:10", "8:13", "9:7", "9:8", "13:6", "15:1", "15:5", "15:6",
         "15:14", "15:15", "10:2", "10:3", "12:1", "12:2", "2:22", "2:23", "11:6"}
# Old numbering (before 2011): 8:13 was the government's own power, 8:7 delegation. These two are the usual
# carry-overs. 8:13 now concerns the Riksbank and 8:7 is still a basis, so only 8:13 can be flagged with confidence.
RF_STALE = {"8:13": "8 kap. 13 § RF gällde före 2011 regeringens restkompetens; i dag handlar den om Riksbanken"}


def load():
    acts = {}
    for line in open(os.path.join(BUILD, "structure.jsonl"), encoding="utf-8"):
        a = json.loads(line)
        acts[a["id"]] = a
    refs = defaultdict(list)
    for line in open(os.path.join(BUILD, "refs.jsonl"), encoding="utf-8"):
        r = json.loads(line)
        refs[tuple(r["src"])].append(r)
    return acts, refs


def clause_stycken(art):
    """Yield (stycke index, text) of the bemyndigande clause in this paragraph."""
    st = art.get("stycken") or []
    for i, t in enumerate(st):
        m = CLAUSE.search(t)
        if not m or not SUBJECT.search(t[:m.start()] + " förordning"):
            continue
        # "som har meddelats med stöd av" describes other rules, not this förordning's basis
        if re.search(r"\b(?:som|vilka|de)\s+(?:har\s+)?$", t[:m.start()]):
            continue
        yield i, t
        j = i + 1
        while j < len(st) and re.match(r"^\s*[-–]\s", st[j]):
            yield j, st[j]
            j += 1


TAG = re.compile(r"(?:Lag|Förordning|Kungörelse)\s*\((\d{4}):(\d+)\)\.?\s*$")


SRC = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(ROOT), "sweden-law")


def file_tag(art, default):
    """last_tag of a paragraph read from its source file (the structure drops the amendment notes)."""
    try:
        text = open(os.path.join(SRC, art["file"]), encoding="utf-8").read()
    except (OSError, KeyError, TypeError):
        text = ""
    return last_tag(text, default)


def last_tag(text, default):
    """The SFS number of the act that last gave this paragraph its wording ("... Lag (2026:507)."), as a sortable
    (year, number) pair; the act's own number when the paragraph has never been amended."""
    for t in reversed([x for x in re.split(r"\n+", text.strip()) if x.strip()]):
        m = TAG.search(t)
        if m:
            return int(m.group(1)), int(m.group(2))
    y, n = re.match(r"(\d{4}):(\d+)", default).groups()
    return int(y), int(n)


def par_text(act, pid):
    for art in act["arts"]:
        if art["id"] == pid:
            return art, " ".join(art.get("stycken") or [])
    return None, ""


def main():
    commit = open(os.path.join(ROOT, "SOURCE_COMMIT")).read().strip()
    acts, refs = load()
    rows, cnt = [], Counter()
    n_forord = n_clause = 0
    clause_acts = set()
    for a in acts.values():
        if a["status"] != "inForce" or not re.match(r"(?:Förordning|Kungörelse)", a["title"]):
            continue
        n_forord += 1
        for art in a["arts"]:
            if art["status"] != "inForce":
                continue
            clause_tag = file_tag(art, a["sfs"])
            for i, text in clause_stycken(art):
                clause_acts.add(a["id"])
                sid = art["subs"][i][0]
                for r in refs.get((a["id"], art["id"], sid), []):
                    if r.get("historical"):
                        continue
                    dst_act, dst_par, dst_sub = r["dst"]
                    pos = text.find(r["words"])
                    before = text[max(0, pos - 14):pos] if pos >= 0 else ""
                    is_scope = dst_act == a["id"] or "fråga om" in before
                    res = r["result"]
                    if is_scope:
                        if dst_act == a["id"] and res == "inactive":
                            kind = "staleScope"
                        else:
                            continue
                    elif res == "actInactive":
                        kind = "repealedAct"
                    elif res == "inactive":
                        kind = "repealedPar"
                    elif res in ("noArt", "noSub", "notInSource"):
                        kind = "missingPar"
                    elif res == "ok" and dst_act == RF:
                        kind = "rfStale" if dst_par in RF_STALE else ("ok" if dst_par in RF_OK else "rfOther")
                    elif res == "ok" and dst_act in acts and dst_par:
                        dart, body = par_text(acts[dst_act], dst_par)
                        if not (DELEG.search(body) and DELEG_VERB.search(body)):
                            kind = "noDelegation"
                        elif file_tag(dart, acts[dst_act]["sfs"]) > clause_tag:
                            kind = "changedSince"
                        else:
                            kind = "ok"
                    elif res == "ok":
                        kind = "ok"
                    else:
                        cnt["skip_" + res] += 1
                        continue
                    cnt[kind] += 1
                    if kind == "ok":
                        continue
                    dst = acts.get(dst_act, {})
                    dart, _ = par_text(dst, dst_par) if dst and dst_par else (None, "")
                    rows.append({
                        "kind": kind, "src_act": a["sfs"], "src_title": a["title"], "src_par": art["id"],
                        "src_stycke": sid, "words": r["words"], "dst_act": dst.get("sfs", dst_act),
                        "dst_title": dst.get("title", ""), "dst_par": dst_par or "", "dst_path": dst_sub or "",
                        "dst_status": dst.get("status", ""),
                        "clause_wording": "%d:%d" % clause_tag,
                        "dst_wording": ("%d:%d" % file_tag(dart, dst["sfs"])) if dart else "",
                        "note": RF_STALE.get(dst_par, "") if dst_act == RF else "",
                        "clause": text.strip()[:400],
                        "source_url": SRC_URL.format(commit=commit, path=os.path.dirname(art["file"]) + "/"),
                    })
    n_clause = len(clause_acts)
    order = ["repealedAct", "repealedPar", "rfStale", "missingPar", "noDelegation", "changedSince", "rfOther",
             "staleScope"]
    rows.sort(key=lambda r: (order.index(r["kind"]), r["src_act"]))
    os.makedirs(RES, exist_ok=True)
    with open(os.path.join(RES, "bemyndigande.csv"), "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()) if rows else ["kind"])
        w.writeheader()
        w.writerows(rows)
    summary = {"forordningar_in_force": n_forord, "with_stated_basis": n_clause, "citations": dict(cnt),
               "flagged_rows": Counter(r["kind"] for r in rows),
               "flagged_acts": len({r["src_act"] for r in rows if r["kind"] != "staleScope"})}
    with open(os.path.join(RES, "bemyndigande_summary.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, ensure_ascii=False, indent=1)
    print(json.dumps(summary, ensure_ascii=False))


if __name__ == "__main__":
    main()
