#!/usr/bin/env python3
"""References that were not updated when the provision they cite was renumbered or repealed. Fixed rules, no
language model.

The checks in sfs_refs.py see a reference to a repealed act or paragraph. They cannot see the quieter case: a
paragraph is renumbered ("nuvarande 17 kap. 12 § betecknas 17 kap. 12 a §") and a new paragraph takes its old
number. A reference elsewhere to the old number still resolves, but now to other words. This tool reads the
amendment register (data/amendments.csv in lexifina/sweden-law) for changes that entered into force in a window,
and flags every reference in law in force that

  renumbered  cites a designation that an amendment in the window moved to a new number, or
  repealed    cites an act repealed in the window (laws.csv, column `repealed`), or a paragraph or chapter that an
              amendment in the window repealed ("upph. 9 kap. 3 b §"),

when the citing paragraph got its present wording before that amendment entered into force (its trailer "Lag
(YYYY:N)." is looked up in the register; no trailer means the act's own date). A citing paragraph that was amended
on or after that day is taken to have been checked and is left out.

Inputs: a clone of lexifina/sweden-law, build/structure.jsonl and build/refs.jsonl, results/redirects.csv,
data/time_limits.csv. Output: results/stale_after_change.csv and a count on stdout.

Not read: transitional provisions that keep the old wording for old cases, and redirect rules other than the
general ones in results/redirects.csv. Every row is a candidate until read against riksdagen.se.
"""
import csv, json, os, re, sys
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(ROOT), "sweden-law")
START = sys.argv[2] if len(sys.argv) > 2 else "2023-01-01"
END = "2026-10-28"   # the source's cut-off
TODAY = "2026-12-09"

DES = r"\d+\s?[a-z]?"
# the last amendment note in the file: "Lag (2026:1259)." can be followed by the next heading, so not anchored at the end
TRAILER = re.compile(r"(?:Lag|Förordning|Kungörelse)\s*\((\d{4}:\d+)\)\.")
NOTE = re.compile(r"^(?:/[^/]*/\s*)?(?:Har betecknats|Ny beteckning|Betecknas)", re.I)
KINDS = [
    ("penalty", re.compile(r"\bdöm(?:s|as|es)\b|\bböter\b|\bfängelse\b|\bstraff|\bförverka|\bvapenbrott|\bbrott enligt\b", re.I)),
    ("sanction", re.compile(r"sanktionsavgift|straffavgift|överträdelseavgift|\bvite\b|särskild avgift|skattetillägg", re.I)),
    ("coercive", re.compile(r"tvångsmedel|avlyssning|övervakning|husrannsakan|beslag|kroppsvisitation|omhänderta|"
                            r"frihetsberöva|förvar|häkt|gripa|anhålla", re.I)),
    ("appeal", re.compile(r"överklaga|\bbesvär\b|överprövning", re.I)),
    ("benefit", re.compile(r"\bersättning\b|\bbidrag\b|\bstöd\b|\bpension|\bförmån|\bavdrag\b|\bskatt", re.I)),
    ("duty", re.compile(r"\bska\b|\bskall\b|\bär skyldig|\bfår inte\b|\bförbjud", re.I)),
]


def norm(d):
    return re.sub(r"\s+", "", d).lower()


def des_list(text):
    """'26 n, 26 o och 26 q §§' or '9 kap. 8, 9 §§, 10 kap. 1 §' or '26 a kap.' -> list of ('kap'|None, 'par'|None)."""
    out = []
    for m in re.finditer(rf"(?:(?P<kap>{DES})\s?kap\.\s*)?(?P<pars>{DES}(?:\s?(?:,|och)\s?{DES})*)\s?§§?|(?P<konly>{DES})\s?kap\.(?!\s*{DES}\s?(?:[,§]|och))", text):
        if m.group("konly"):
            out.append((norm(m.group("konly")), None))
            continue
        kap = norm(m.group("kap")) if m.group("kap") else None
        for p in re.split(r"\s?(?:,|och)\s?", m.group("pars")):
            out.append((kap, norm(p)))
    # "17 kap. 12 §, 21 kap. 7, 15 §§" -> a later item without kap keeps the last kap seen
    last, res = None, []
    for k, p in out:
        if k is not None:
            last = k
        res.append((k if k is not None else (last if p is not None else None), p))
    return res


def main():
    laws = {r["sfs"]: r for r in csv.DictReader(open(f"{SRC}/laws.csv", encoding="utf-8"))}
    amend = defaultdict(dict)      # law -> amending sfs -> in_force (YYYY-MM-DD)
    moved = defaultdict(list)      # law -> [(old_art, new_art, amending, in_force)]
    upph = defaultdict(list)       # law -> [(art or kap-N, amending, in_force)]
    for r in csv.DictReader(open(f"{SRC}/data/amendments.csv", encoding="utf-8")):
        d = r["in_force"][:10]
        amend[r["law"]][r["amending_sfs"]] = d
        if not (START <= d <= END):
            continue
        for part in r["scope"].split(";"):
            part = part.strip()
            m = re.match(r"nuvarande (.+?) betecknas (.+)$", part)
            if m:
                for seg in re.split(r",\s(?=nuvarande )", part):
                    mm = re.match(r"(?:nuvarande )?(.+?) betecknas (.+)$", seg)
                    if not mm:
                        continue
                    a, b = des_list(mm.group(1)), des_list(mm.group(2))
                    if len(a) == len(b):
                        for (ka, pa), (kb, pb) in zip(a, b):
                            moved[r["law"]].append(((ka, pa), (kb, pb), r["amending_sfs"], d))
            if part.startswith("upph."):
                for k, p in des_list(part[5:]):
                    upph[r["law"]].append(((k, p), r["amending_sfs"], d))
    expired = {r["sfs"] for r in csv.DictReader(open(f"{ROOT}/data/time_limits.csv", encoding="utf-8"))
               if r["tidsbestamd"] and r["tidsbestamd"] < TODAY}
    redirected = {r["old_act"] for r in csv.DictReader(open(f"{ROOT}/results/redirects.csv", encoding="utf-8"))}
    acts, arts, sty = {}, {}, {}
    for l in open(f"{ROOT}/build/structure.jsonl", encoding="utf-8"):
        a = json.loads(l)
        acts[a["id"]] = a
        for x in a["arts"]:
            arts[(a["id"], x["id"])] = x
            for i, s in enumerate(x["stycken"], 1):
                sty[(a["id"], x["id"], f"st-{i}")] = s

    def since(a, x):
        """the day the citing paragraph got its present wording"""
        sfs = a["sfs"]
        try:
            raw = open(os.path.join(SRC, x["file"]), encoding="utf-8").read().strip()
        except (OSError, KeyError, TypeError):
            raw = ""
        ms = TRAILER.findall(raw)
        t = ms[-1] if ms else None
        if t and amend.get(sfs, {}).get(t):
            return amend[sfs][t], t
        if t:
            # an amending act the register gives no date for (e.g. one that amends another amending act): the
            # wording is recent, so leave it out rather than guess
            return "9999-12-31", t
        L = laws.get(sfs, {})
        return (L.get("in_force") or L.get("issued") or "")[:10], ""

    def art_key(t, kap, par):
        if par is None:
            return f"kap-{kap}"
        return f"{kap}:{par}" if kap else par

    rows = []
    for l in open(f"{ROOT}/build/refs.jsonl", encoding="utf-8"):
        r = json.loads(l)
        if r["historical"]:
            continue
        a = acts.get(r["src"][0])
        if a is None or a["status"] != "inForce" or a["sfs"] in expired:
            continue
        d = acts.get(r["dst"][0]) if r["dst"][0] else None
        if d is None:
            continue
        # "as-printed": the source holds the act as first printed, not the consolidated text, so neither its own
        # numbering nor its references can be trusted against the register
        if "as-printed" in (laws.get(a["sfs"], {}).get("text_class", ""), laws.get(d["sfs"], {}).get("text_class", "")):
            continue
        hits = []
        dst_art = r["dst"][1] or ""
        L = laws.get(d["sfs"], {})
        rep = (L.get("repealed") or "")[:10]
        if r["result"] == "actInactive" and START <= rep <= END and d["sfs"] not in redirected:
            hits.append(("repealed", f"act repealed {rep} by {L.get('repealed_by', '')}", rep, L.get("repealed_by", "")))
        if dst_art:
            for (k, p), am, day in upph.get(d["sfs"], []):
                key = art_key(d, k, p)
                if key == dst_art or (p is None and dst_art.startswith(f"{k}:")) or dst_art == f"kap-{k}":
                    if r["result"] in ("inactive", "noArt"):
                        hits.append(("repealed", f"{key} repealed {day} by {am}", day, am))
            for (ko, po), (kn, pn), am, day in moved.get(d["sfs"], []):
                old = art_key(d, ko, po)
                if old == dst_art or (po is None and pn is None and dst_art.startswith(f"{ko}:")):
                    if pn is not None and (d["id"], art_key(d, kn, pn)) not in arts:
                        continue   # the source text predates the renumbering (e.g. an "as-printed" act): not read
                    hits.append(("renumbered", f"{old} renumbered {art_key(d, kn, pn)} on {day} by {am}", day, am))
        if not hits:
            continue
        x = arts.get((a["id"], r["src"][1]))
        if x is None:
            continue
        day0, trailer = since(a, x)
        s = sty.get(tuple(r["src"]), "")
        if NOTE.match(s.strip()):
            continue
        for typ, what, day, am in hits:
            if a["sfs"] == am:
                continue
            if day0 and day0 >= day:
                continue   # the citing wording is from the change or later: taken as checked
            if trailer == am:
                continue
            whole = " ".join(x["stycken"])   # the kind is read off the whole paragraph: a list item has no verb
            kinds = [k for k, rx in KINDS if rx.search(whole)]
            rows.append({"type": typ, "change": what, "result": r["result"],
                         "src_act": a["sfs"], "src_title": a["title"], "src_art": r["src"][1], "src_path": r["src"][2],
                         "src_wording_since": day0 or "", "src_trailer": trailer, "words": r["words"],
                         "dst_act": d["sfs"], "dst_title": d["title"], "dst_art": dst_art,
                         "kind": ";".join(kinds), "same_act": a["sfs"] == d["sfs"], "stycke": s[:700]})
    rank = {"penalty": 0, "coercive": 1, "sanction": 2, "appeal": 3, "benefit": 4, "duty": 5}
    rows.sort(key=lambda x: (min([rank[k] for k in x["kind"].split(";") if k] or [9]), x["type"], x["src_act"], x["src_art"]))
    out = f"{ROOT}/results/stale_after_change.csv"
    with open(out, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()) if rows else ["type"])
        w.writeheader()
        w.writerows(rows)
    print(len(rows), "rows ->", out, f"(window {START}..{END})")
    print(Counter(r["type"] for r in rows), Counter(r["result"] for r in rows))
    print("renumberings read:", sum(len(v) for v in moved.values()), "repeals read:", sum(len(v) for v in upph.values()))


if __name__ == "__main__":
    main()
