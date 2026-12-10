#!/usr/bin/env python3
"""Read lexifina/sweden-law (one file per paragraph) into a structure catalogue.

No network and no language model: every step is a fixed rule over the text.

Output (JSON lines, one act per line) in build/structure.jsonl:
  {"sfs": "1962:700", "id": "sfs-1962-700", "status": "inForce"|"repealed"|..., "year": 1962,
   "title": ..., "chaptered": bool,
   "arts": [{"id": "3:1" | "1", "kap": "3" | null, "par": "1", "status": "inForce"|"repealed",
             "subs": [["st-1","inForce"], ["st-1/p-2","inForce"], ...],
             "file": "1962/700/kap-3/1.md", "stycken": [text, ...]}],
   "chapters": {"3": "inForce", "1": "repealed"}}

A paragraph (§) is an `Art`. Its stycken are the blank-line separated blocks of its text, leaving out headings
and the closing amendment marker ("Lag (2019:907)."); a block that starts "1. " is a punkt of the stycke before it.
A paragraph whose words are "har upphävts" / "upphävd" is repealed. A chapter heading "N kap. har upphävts" records
the chapter as repealed.
"""
import csv, glob, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(ROOT), "sweden-law")
OUT = sys.argv[2] if len(sys.argv) > 2 else os.path.join(ROOT, "build", "structure.jsonl")

SOURCE_DATE = "2026-10-28"   # the day the source text runs to
STATUS = {"in force": "inForce", "in force (repeal set)": "inForce", "repealed": "repealed",
          "future": "future", "never in force": "neverInForce", "undated": "future", "error": "unknown"}

PAR_HEAD = re.compile(r"^(\d+\s?[a-z]?)\s§\s*(.*)$", re.S)
# also "/Upphör att gälla U:2028-10-01 genom lag (2024:562)./" and "//Upphör ...": 159 paragraphs carry those forms
DATED = re.compile(r"/{1,2}(Upphör att gälla|Träder i kraft) [UI]:[0-9-]+(?: (?:genom (?:lag|förordning) \(\d{4}:\d+\)\.?|eller den tidigare dag som regeringen bestämmer))?/\s*")
TRAILER = re.compile(r"^(Lag|Förordning|Kungörelse|Instruktion|Stadga|Reglemente|Tillkännagivande|Kungl\. Maj:ts \w+|"
                     r"Förordningen|Lagen|Cirkulär|Brev|Resolution)\s*\(\d{4}:[0-9a-z .]+\)\.?$", re.I)
REPEALED_PAR = re.compile(r"^\d+\s?[a-z]?\s§\s+(har upphävts|Har upphävts|upphävd|Upphävd|har upphört|Har upphört)")
REPEALED = re.compile(r"^(har upphävts|Har upphävts|upphävd|Upphävd|har upphört|Har upphört|upphävs|Upphävs)")
PUNKT = re.compile(r"^(\d+)\s?([a-z])?\.\s")
CHAP_REPEALED = re.compile(r"^#+\s*(\d+\s?[a-z]?)\s*kap\.?\s+(har upphävts|upphävd|har upphört)", re.I)
CHAP_HEAD = re.compile(r"^#+\s*(\d+\s?[a-z]?)\s*kap\.", re.I)


def norm_des(s):
    """'3 a' -> '3a'"""
    return re.sub(r"\s+", "", s).lower()


def act_id(sfs):
    return "sfs-" + re.sub(r"[^0-9a-z]+", "-", sfs.lower()).strip("-")


def read_par(path):
    txt = open(path, encoding="utf-8").read()
    blocks = [b.strip() for b in re.split(r"\n\s*\n", txt) if b.strip()]
    heads = [b for b in blocks if b.startswith("#")]
    body = [b for b in blocks if not b.startswith("#")]
    return heads, body


def parse_par(body):
    """-> (status, stycken list of (text, [punkt ids]))"""
    if not body:
        return None
    first = DATED.sub("", body[0])
    m = PAR_HEAD.match(first)
    if not m:
        return None
    rest = m.group(2).strip()
    status = "repealed" if REPEALED.match(rest) else "inForce"
    blocks = [rest]
    for b in body[1:]:
        b = DATED.sub("", b)
        if PAR_HEAD.match(b) and re.match(r"^\d+\s?[a-z]?\s§\s+[A-ZÅÄÖ]", b):
            break   # the next paragraph, printed in the same file (kept by parse_file)
        blocks.append(b)
    stycken = []
    for b in blocks:
        b2 = TRAILER.sub("", b).strip()
        if not b2 or TRAILER.match(b.strip()):
            continue
        pm = PUNKT.match(b2)
        if pm and stycken:
            v = int(pm.group(1))
            # a list broken by a block that is not a punkt ("a) ...", a sentence inside the list) goes on in the
            # stycke where the punkt before it is
            if v > 1 and str(v - 1) not in [re.sub("[a-z]", "", q) for q in stycken[-1][1]]:
                for k in range(len(stycken) - 2, -1, -1):
                    if stycken[k][1] and re.sub("[a-z]", "", stycken[k][1][-1]) == str(v - 1):
                        for t, q in stycken[k + 1:]:
                            stycken[k][0].extend(t); stycken[k][1].extend(q)
                        del stycken[k + 1:]
                        break
            stycken[-1][1].append(pm.group(1) + (pm.group(2) or ""))
            stycken[-1][0].append(b2)
        else:
            stycken.append([[b2], []])
    return status, stycken


INLINE = re.compile(r"(?:(?<=[.:;])\s+|^)(?P<pre>[^.:;§]{0,120}?\s)?(?P<d>\d+\s?[a-z]?)\s§\s+(?=[A-ZÅÄÖ])")


def split_inline(body, first):
    """A paragraph printed inside the block of the one before ("86 § ... . 87 § Tillsynsmyndigheten ..."), or after a
    heading printed in the same block ("Inkomstpension ... 3 § När ..."), is split off as its own block. Only a
    designation that comes after the file's own paragraph is split, so references in the words are left alone."""
    out = []
    last = first
    for bi, b in enumerate(body):
        pieces, start = [], 0
        for m in INLINE.finditer(b):
            if bi == 0 and m.start() == 0 and not m.group("pre"):
                continue
            d = norm_des(m.group("d"))
            if sort_key(d) <= sort_key(last):
                continue
            pre_end = m.start("d") if m.group("pre") is None else m.start("pre")
            if m.group("pre") and m.start() != 0:
                continue   # a heading only counts at the start of a block
            pieces.append(b[start:pre_end].strip())
            start = m.start("d")
            last = d
        pieces.append(b[start:].strip())
        out.extend(p for p in pieces if p)
    return out


def add_art(arts, r, rel, kap, par, status, stycken):
    subs = []
    if status == "inForce":
        for i, (txts, punkter) in enumerate(stycken, 1):
            subs.append([f"st-{i}", "inForce"])
            for pk in punkter:
                subs.append([f"st-{i}/p-{pk}", "inForce"])
    arts.append({"id": f"{kap}:{par}" if kap else par, "kap": kap, "par": par, "status": status,
                 "subs": subs, "file": r["path"] + rel, "stycken": ["\n\n".join(t) for t, _ in stycken]})


def sort_key(des):
    m = re.match(r"(\d+)([a-z]?)", des)
    return (int(m.group(1)), m.group(2)) if m else (10**9, des)


def main():
    rows = list(csv.DictReader(open(os.path.join(SRC, "laws.csv"), encoding="utf-8")))
    undated = {r["law"] for r in csv.DictReader(open(os.path.join(SRC, "data", "undated.csv"), encoding="utf-8"))}
    # acts time-limited ("tidsbestämd") to a day that has passed are no longer law, though the register lists no
    # repeal: data/time_limits.csv, fetched from Riksdagen by tools/fetch_time_limits.py
    tl_path = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "data", "time_limits.csv")
    expired = {}
    if os.path.exists(tl_path):
        for t in csv.DictReader(open(tl_path, encoding="utf-8")):
            if t["tidsbestamd"] and t["tidsbestamd"] <= SOURCE_DATE:
                expired[t["sfs"]] = t["tidsbestamd"]
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    n_acts = n_arts = 0
    with open(OUT, "w", encoding="utf-8") as out:
        for r in rows:
            st = STATUS.get(r["status"], "unknown")
            if st == "inForce" and r["sfs"] in expired:
                st = "repealed"
            sfs = r["sfs"]
            ym = re.match(r"(\d{4})", sfs)
            rec = {"sfs": sfs, "id": act_id(sfs), "status": st, "year": int(ym.group(1)) if ym else 0,
                   "title": r["title"], "chaptered": False, "arts": [], "chapters": {}, "path": r["path"],
                   "text_class": r["text_class"], "expired": expired.get(sfs, ""),
                   # the source holds every paragraph of the act's consolidated text: no dated or undated versions left out
                   "complete": r["text_class"] == "plain" and sfs not in undated
                               and not re.search(r"\bändring(ar)? i\b|\bom ändring\b", r["title"])}
            d = os.path.join(SRC, r["path"])
            if st == "inForce" and os.path.isdir(d):
                files = []
                for root, _, fs in os.walk(d):
                    for f in fs:
                        if not f.endswith(".md") or "~" in f or f in ("overgang.md", "ingress.md") \
                                or f.startswith("bilaga") or f.startswith("README"):
                            continue
                        rel = os.path.relpath(os.path.join(root, f), d)
                        files.append(rel)
                chapters = {}
                arts = []
                for rel in files:
                    parts = rel.split(os.sep)
                    kap = None
                    if len(parts) == 2 and parts[0].startswith("kap-"):
                        kap = norm_des(parts[0][4:])
                    elif len(parts) != 1:
                        continue
                    heads, body = read_par(os.path.join(d, rel))
                    # dated versions ("3~2.md") beside the file: if the file says "har upphävts" but a version is
                    # still law, read that version instead (e.g. 1949:381 19 kap. 3 §, re-enacted by 2026:490)
                    stem = os.path.join(d, rel)[:-3]
                    vers = sorted(glob.glob(glob.escape(stem) + "~*.md"))
                    if vers and any(REPEALED_PAR.match(DATED.sub("", b)) for b in body[:2]):
                        for v in reversed(vers):
                            vh, vb = read_par(v)
                            if not any(REPEALED_PAR.match(DATED.sub("", b)) for b in vb[:2]):
                                heads, body = [h for h in vh if not CHAP_REPEALED.match(h)], vb
                                break
                    for h in heads:
                        cm = CHAP_REPEALED.match(h)
                        if cm:
                            chapters[norm_des(cm.group(1))] = "repealed"
                        else:
                            ch = CHAP_HEAD.match(h)
                            if ch:
                                chapters.setdefault(norm_des(ch.group(1)), "inForce")
                    groups, cur = [], []
                    body = split_inline(body, norm_des(parts[-1][:-3]))
                    for b in body:
                        if cur and re.match(r"^\d+\s?[a-z]?\s§\s+[A-ZÅÄÖ]", DATED.sub("", b)):
                            groups.append(cur); cur = []
                        cur.append(b)
                    if cur:
                        groups.append(cur)
                    for gi, g in enumerate(groups):
                        p = parse_par(g)
                        if p is None:
                            continue
                        status, stycken = p
                        par = norm_des(parts[-1][:-3]) if gi == 0 else norm_des(PAR_HEAD.match(DATED.sub("", g[0])).group(1))
                        if gi > 0 and any(a["id"] == (f"{kap}:{par}" if kap else par) for a in arts):
                            continue
                        add_art(arts, r, rel, kap, par, status, stycken)
                    if kap:
                        chapters.setdefault(kap, "inForce")
                    continue
                    par = None
                    subs = []
                    if status == "inForce":
                        for i, (txts, punkter) in enumerate(stycken, 1):
                            subs.append([f"st-{i}", "inForce"])
                            for pk in punkter:
                                subs.append([f"st-{i}/p-{pk}", "inForce"])
                    arts.append({"id": f"{kap}:{par}" if kap else par, "kap": kap, "par": par, "status": status,
                                 "subs": subs, "file": r["path"] + rel,
                                 "stycken": ["\n\n".join(t) for t, _ in stycken]})
                    if kap:
                        chapters.setdefault(kap, "inForce")
                # a paragraph split off from the file before it, which also has a file of its own: keep its own file
                own = {(x["kap"], x["par"]) for x in arts if os.path.basename(x["file"])[:-3].replace(" ", "").lower() == x["par"]}
                arts = [x for x in arts if (x["kap"], x["par"]) not in own
                        or os.path.basename(x["file"])[:-3].replace(" ", "").lower() == x["par"]]
                top = [a for a in arts if not a["kap"]]
                if top and len(top) < len(arts) and len({a["par"] for a in arts}) == len(arts):
                    # paragraphs both outside and inside a "kap-" folder, numbered through: one sequence (a source
                    # artefact, e.g. 1982:569)
                    for a in arts:
                        a["kap"] = None; a["id"] = a["par"]
                    chapters = {}
                arts.sort(key=lambda a: (sort_key(a["kap"] or "0"), sort_key(a["par"])))
                if not arts and os.path.exists(os.path.join(d, "ingress.md")):
                    # an act written without paragraphs: its words are one unit, "ingress"
                    _, body = read_par(os.path.join(d, "ingress.md"))
                    blocks = [b for b in body if not TRAILER.match(b.strip())]
                    if blocks:
                        arts.append({"id": "ingress", "kap": None, "par": "ingress", "status": "inForce",
                                     "subs": [[f"st-{i}", "inForce"] for i in range(1, len(blocks) + 1)],
                                     "file": r["path"] + "ingress.md", "stycken": blocks})
                if any("~" in f for f in os.listdir(d)) or any("~" in f for _, _, fs in os.walk(d) for f in fs):
                    rec["complete"] = False   # dated versions held beside the text: paragraphs may be left out
                rec["arts"] = arts
                rec["chapters"] = chapters
                rec["chaptered"] = any(a["kap"] for a in arts)
                n_arts += len(arts)
            out.write(json.dumps(rec, ensure_ascii=False) + "\n")
            n_acts += 1
    print(f"{n_acts} acts, {n_arts} paragraphs -> {OUT}")


if __name__ == "__main__":
    main()
