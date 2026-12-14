#!/usr/bin/env python3
"""Read every cross-reference out of the words of the acts in force, by fixed rules (no language model).

Input: build/structure.jsonl (tools/sfs_parse.py). Output: build/refs.jsonl, one reference per line:
  {"src": [act, art, path], "dst": [act, art, path], "words": "...", "at": [start, end],
   "scope": "internal"|"named"|"sfs"|"act", "range": bool, "historical": bool,
   "result": "ok"|"noArt"|"noSub"|"inactive"|"actInactive"|"unknownAct"}

"at" is where the words stand in the stycke: character offsets into the stycke text as read here, that is with a
broken word such as "socialförsäkrings- balken" joined (tools/export_akn.py maps the offsets back). When the words join two parts of a
longer phrase ("2 kap. 4 § ... offentlighets- och sekretesslagen (2009:400)"), "at" runs from the first word to the last.

What is read:
* "3 kap. 1 §", "1 §", "1 och 2 §§", "1–5 §§" (end points only), each with an optional
  "första stycket", "första och andra styckena", "första stycket 2" (punkt);
* "tredje stycket" without a paragraph: a stycke of the same paragraph;
* what follows decides whose paragraph it is: "denna lag" or nothing (this act), "lagen (2011:1244)" (that act),
  "brottsbalken", "regeringsformen", ... (the balkar and fundamental laws, named without a number);
  "i den lagen", "i samma lag", "lagen om ..." without a number, an EU act: not read (the act is not certain);
* "lagen (1998:204)" and the like on their own: a reference to the act as a whole.
A reference in a stycke that speaks of an earlier wording ("i dess lydelse före", "äldre lydelse", "upphävda") is
marked historical: it is kept, but never counted as a fault.
"""
import json, os, re, sys
from collections import defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
INP = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, "build", "structure.jsonl")
OUT = sys.argv[2] if len(sys.argv) > 2 else os.path.join(ROOT, "build", "refs.jsonl")

ORD = ["första", "andra", "tredje", "fjärde", "femte", "sjätte", "sjunde", "åttonde", "nionde", "tionde", "elfte",
       "tolfte", "trettonde", "fjortonde", "femtonde", "sextonde", "sjuttonde", "artonde", "nittonde", "tjugonde"]
ORDN = {w: i + 1 for i, w in enumerate(ORD)}
ORDRE = "(?:" + "|".join(ORD) + ")"
SEP = r"(?:\s?(?:--|[–-])\s?|,\s|\s(?:och|eller|samt)\s)"
DES = r"\d+(?:\s?[a-z](?![a-zåäö]))?"
STY = rf"(?P<st>{ORDRE}(?:{SEP}{ORDRE})*)\s(?:stycket|styckena)(?:\s(?P<pk>\d+(?:\s?[a-z](?![a-zåäö]))?(?:{SEP}\d+)*)(?![\d§]|\s?kap|\s?§))?"
PAR_REF = re.compile(
    rf"(?<![\d:/.])(?<!§\s)(?<!§)(?:(?P<kap>{DES})\s?kap\.?\s?)?(?P<pars>{DES}(?:{SEP}{DES})*)\s?§§?(?:\s{STY})?")
STY_ONLY = re.compile(rf"(?<!§\s)(?<![a-zåäö])(?P<st0>{ORDRE}(?:{SEP}{ORDRE})*)\s(?:stycket|styckena)"
                      rf"(?:\s(?P<pk0>\d+(?:{SEP}\d+)*)(?![\d§]|\s?kap|\s?§))?")
ACT_REF = re.compile(r"(?<![A-ZÅÄÖ])\b(?P<w>[a-zåäö][a-zåäö-]*-\s+och\s+[a-zåäö-]+|[a-zåäö][a-zåäö-]*)\s\((?P<sfs>\d{4}:\d+)\)")
NAMED = {
    "brottsbalken": "1962:700", "rättegångsbalken": "1942:740", "föräldrabalken": "1949:381",
    "ärvdabalken": "1958:637", "jordabalken": "1970:994", "äktenskapsbalken": "1987:230",
    "utsökningsbalken": "1981:774", "miljöbalken": "1998:808", "socialförsäkringsbalken": "2010:110",
    "handelsbalken": "1736:0123 2", "byggningabalken": "1736:0123 1", "giftermålsbalken": "1920:405",
    "regeringsformen": "1974:152", "tryckfrihetsförordningen": "1949:105", "yttrandefrihetsgrundlagen": "1991:1469",
    "successionsordningen": "1810:0926", "riksdagsordningen": "2014:801",
    # Globally unique Swedish statutes (only one SFS act has ever carried this short name)
    "inkomstskattelagen": "1999:1229", "skatteförfarandelagen": "2011:1244",
    "offentlighets- och sekretesslagen": "2009:400", "fastighetsbildningslagen": "1970:988",
    "ellagen": "1997:857", "spellagen": "2018:1138", "upphovsrättslagen": "1960:729",
}
GENERIC_LAW = {
    "lagen", "balken", "formen", "ordningen", "grundlagen", "förordningen",
    "kungörelsen", "stadgan", "instruktionen", "reglementet", "taxan",
}
TAIL_INTERNAL = re.compile(r"^\s*(?:i\s+|av\s+)?(?:denna|detta)\s+(?:lag|förordning|balk|kungörelse|grundlag|ordning|"
                           r"stadga|instruktion|reglemente|kapitel|förordnings?|tillkännagivande)\b")
TAIL_NAMED = re.compile(r"^\s*(?:i\s+|av\s+)?(?P<name>[a-zåäö-]+-\s+och\s+[a-zåäö-]+|[a-zåäö-]+)(?:\s\((?P<sfs>\d{4}:\d+)\))?")
TAIL_AMBIG = re.compile(r"^\s*(?:i\s+|av\s+)?(?:den|dess|samma|nämnda|sistnämnda|förstnämnda|förutnämnda|denne|"
                        r"nya|gamla|ofvanberörda|af|bilaga|bilagan|artikel|tidigare|äldre|sådan|motsvarande|lagen|förordningen|kungörelsen|"
                        r"Europaparlamentets|rådets|kommissionens|konventionen|avtalet|protokollet|direktivet)\b")
LAW_WORD = re.compile(r"(lagen|balken|formen|ordningen|grundlagen|förordningen|kungörelsen|stadgan|instruktionen|"
                      r"reglementet|taxan)$")
HIST = re.compile(r"(upphävs|upphävas|upphäves|upphör att gälla|ska upphöra|skall upphöra|träder i kraft|trätt i kraft|ersätter|äldre lydelse|i dess lydelse före|i den lydelse som|upphävda|upphävd|tidigare lydelse|"
                  r"den lydelse|övergångsbestämmelse|ikraftträdande|före den \d|i lydelsen före)", re.I)
PREV_KAP = re.compile(rf"\d+\s?[a-z]?\s?kap\.\s?{DES}(?:{SEP}{DES})*\s?§§?(?:\s{ORDRE}[^.;]{{0,40}}?)?\s?(?:och|eller|samt|,)\s?$")


GAP = re.compile(rf"^(?:[\s,]|och|eller|samt|resp\.|respektive|{ORDRE}|meningen|meningarna|stycket|styckena|"
                 r"tilläggsbestämmelse|\d+(?:\.\d+)*|[a-h](?![a-zåäö])|[–-])*$")
TAIL_SKIP = re.compile(rf"^\s*(?:\d+(?:\s?[a-z])?(?=\s[a-zåäö]))?\s*(?:{ORDRE}(?:\s(?:och|–|-)\s{ORDRE})?\s(?:meningen|meningarna))?")
OTHER = re.compile(r"\b[A-ZÅÄÖ]{2,}(?:-[A-ZÅÄÖ]+)?\b|\bKungl\.|\b[a-zåäö-]+(?:lagen|balken|förordningen|kungörelsen|ordningen|formen)\b(?!\s+(?:om|med|för)\b)|"
                   r"\(\d{4}:\d+\)|\b(?:lagen|förordningen)\s+(?:om|med)\b|\b(?:direktiv|förordning)\s+\(?(?:EU|EG|EEG)")


def tail_names_act(tail):
    """The words right after a § reference name its act outright: "vapenlagen (1996:67)", "brottsbalken".
    Then an act named earlier in the stycke ("narkotikastrafflagen (1968:64), c) ... 9 kap. 1 a § andra stycket
    vapenlagen (1996:67)") does not own the reference."""
    tn = TAIL_NAMED.match(tail)
    if not tn:
        return False
    name = tn.group("name").lower()
    return bool(tn.group("sfs") and LAW_WORD.search(name)) or name in NAMED


def des(s):
    return re.sub(r"\s+", "", s).lower()


def split_list(s, item_re):
    """'1, 2 och 5' -> [('1',False),('2',False),('5',False)]; '1–5' -> [('1',True),('5',True)]"""
    items = re.findall(rf"({item_re})|([–-])", s)
    out, rng = [], False
    toks = []
    for a, dash in items:
        if dash:
            rng = True
        else:
            toks.append((a, rng))
            rng = False
    for i, (a, r) in enumerate(toks):
        is_range = r or (i + 1 < len(toks) and toks[i + 1][1])
        out.append((des(a), is_range))
    return out


def sty_list(s):
    words = re.findall(ORDRE + r"|[–-]", s)
    out, toks, rng = [], [], False
    for w in words:
        if w in "–-":
            rng = True
        else:
            toks.append((ORDN[w], rng))
            rng = False
    for i, (n, r) in enumerate(toks):
        out.append((n, r or (i + 1 < len(toks) and toks[i + 1][1])))
    return out


def main():
    acts = {}
    for line in open(INP, encoding="utf-8"):
        a = json.loads(line)
        acts[a["sfs"]] = a
    for a in acts.values():
        a["_arts"] = {x["id"]: x for x in a["arts"]}
        pars = [x["par"] for x in a["arts"] if x["kap"]]
        kaps = {x["kap"] for x in a["arts"] if x["kap"]}
        # chapters whose paragraphs are numbered through the whole act (upphovsrättslagen, växellagen, ...)
        a["continuous"] = len(kaps) > 1 and len(pars) == len(set(pars))
        a["_bypar"] = {x["par"]: x for x in a["arts"] if x["kap"]} if a["continuous"] else {}
    out = open(OUT, "w", encoding="utf-8")
    stats = defaultdict(int)

    def resolve(dst_sfs, kap, par, st, pk):
        """-> (dst triple, result)"""
        t = acts.get(dst_sfs)
        if t is None:
            return [None, None, None], "unknownAct"
        aid = t["id"]
        if t["status"] == "future":
            return [aid, "", ""], "future"   # adopted, not yet in force: a coming reform, not a fault
        if t["status"] != "inForce":
            return [aid, "", ""], "actInactive"
        if par is None:
            return [aid, "", ""], "ok"
        if t["chaptered"] and kap is None:
            return [aid, None, None], "unknownAct"
        art = f"{kap}:{par}" if t["chaptered"] else par
        x = t["_arts"].get(art)
        if x is None and t["continuous"] and kap == "*":
            x = t["_bypar"].get(par)
            art = x["id"] if x else f"*:{par}"
        if x is None:
            if t["chaptered"] and t["chapters"].get(kap) == "repealed":
                return [aid, f"kap-{kap}", ""], "inactive"
            return [aid, art, ""], "noArt"
        if x["status"] != "inForce":
            return [aid, art, ""], "inactive"
        path = ""
        if st is not None:
            path = f"st-{st}" + (f"/p-{pk}" if pk else "")
            if not any(s[0] == path for s in x["subs"]):
                return [aid, art, path], "noSub"
        return [aid, art, path], "ok"

    def emit(src, dst_sfs, kap, par, st, pk, words, scope, rng, hist, at):
        dst, res = resolve(dst_sfs, kap, par, st, pk)
        if res == "unknownAct" and dst[0] is None:
            stats["skip_unknown_act"] += 1
            return
        t = acts.get(dst_sfs)
        if res in ("noArt", "noSub") and t is not None and not t["complete"]:
            res = "notInSource"   # the act has dated or undated versions the source leaves out: not a fault
        rec = {"src": src, "dst": dst, "words": words, "at": list(at), "scope": scope, "range": rng,
               "historical": hist, "result": res}
        out.write(json.dumps(rec, ensure_ascii=False) + "\n")
        stats[res] += 1

    for a in acts.values():
        if a["status"] != "inForce":
            continue
        # Per-act SFS bindings: if this act introduces "skollagen (2010:800)" (and no other SFS under that name),
        # subsequent bare mentions of "skollagen" in the same act resolve unambiguously to that SFS number.
        act_bindings = defaultdict(set)
        for src_text in [a["title"]] + [
            re.sub(r"(\w)- (balken|lagen|förordningen|formen|ordningen|grundlagen)\b", r"\1\2", st)
            for x in a["arts"] if x["status"] == "inForce" for st in x["stycken"]
        ]:
            for bm in ACT_REF.finditer(src_text):
                bw = bm.group("w").lower()
                if LAW_WORD.search(bw) and bw not in GENERIC_LAW:
                    act_bindings[bw].add(bm.group("sfs"))
        for x in a["arts"]:
            if x["status"] != "inForce":
                continue
            for si, text in enumerate(x["stycken"], 1):
                src = [a["id"], x["id"], f"st-{si}"]
                hist = bool(HIST.search(text))
                repeals = bool(re.search(r"\bupphävs\b|\bupphävas\b|\bupphäves\b|\bsk?a(?:ll)? upphöra\b|\bupphör att gälla\b|"
                                         r"\bträder i kraft\b", " ".join(x["stycken"])))
                # an act or paragraph that repeals, or says when something enters into force: its references name
                # what it ends or starts, not law it applies
                repeals = repeals or bool(re.search(r"\bom upphävande av\b", a["title"]))
                hist = hist or repeals
                taken = []
                taken_acts = []
                text = re.sub(r"(\w)- (balken|lagen|förordningen|formen|ordningen|grundlagen)\b", r"\1\2", text)
                listitem = bool(re.match(r"^[-–•]\s|^\d+\s?[a-z]?\s?kap\.?\s", text)) or bool(re.match(rf"^{DES}\s?(?:kap\.?\s?{DES}\s?)?(?:{SEP}{DES})*\s?§", text))
                ms = list(PAR_REF.finditer(text))
                chain_end = [None] * len(ms)
                j = len(ms) - 1
                end = None
                for i in range(len(ms) - 1, -1, -1):
                    if i + 1 < len(ms) and GAP.match(text[ms[i].end():ms[i + 1].start()]):
                        chain_end[i] = chain_end[i + 1]
                    else:
                        chain_end[i] = ms[i].end()
                other_act = bool(OTHER.search(text)) or any(OTHER.search(t) for t in x["stycken"])
                for mi, m in enumerate(ms):
                    taken.append((m.start(), m.end()))
                    raw_tail = text[chain_end[mi]:chain_end[mi] + 90]
                    skip_m = TAIL_SKIP.match(raw_tail)
                    skip_len = skip_m.end() if skip_m else 0
                    tail_offset = chain_end[mi] + skip_len
                    tail = raw_tail[skip_len:]
                    words = m.group(0)
                    at_end = m.end()
                    kap = des(m.group("kap")) if m.group("kap") else None
                    if kap is None and mi > 0 and chain_end[mi - 1] == chain_end[mi]:
                        k = mi - 1
                        while k >= 0 and chain_end[k] == chain_end[mi] and not ms[k].group("kap"):
                            k -= 1
                        if k >= 0 and chain_end[k] == chain_end[mi]:
                            kap = des(ms[k].group("kap"))
                    before = text[max(0, m.start() - 70):m.start()]
                    if re.search(r"[a-zåäö](?:lagens|balkens|förordningens|formens|ordningens)\b|\(\d{4}:\d+\)[^.]{0,65}$", before, re.I) \
                            and not TAIL_INTERNAL.match(tail) and not tail_names_act(tail):
                        stats["skip_act_named_before"] += 1
                        continue
                    if re.match(r"^\s*(?:\d+\s)?mom\.|^\s*[A-ZÅÄÖ]{2,}|^\s*Kungl", tail):
                        stats["skip_ambiguous"] += 1
                        continue
                    if TAIL_INTERNAL.match(tail):
                        dst_sfs, scope = a["sfs"], "internal"
                        if re.match(r"^\s*(?:i\s+)?detta\s+kapitel", tail):
                            if m.group("kap"):
                                stats["skip_ambiguous"] += 1
                                continue
                            kap = x["kap"]
                    else:
                        tn = TAIL_NAMED.match(tail)
                        name = tn.group("name").lower() if tn else ""
                        if tn and tn.group("sfs") and LAW_WORD.search(name):
                            dst_sfs, scope = tn.group("sfs"), "sfs"
                            words += " " + tail[:tn.end()].lstrip()
                            at_end = tail_offset + tn.end()
                            taken_acts.append((tail_offset, tail_offset + tn.end()))
                        elif tn and name in NAMED:
                            dst_sfs, scope = NAMED[name], "named"
                            words += " " + tail[:tn.end()].lstrip()
                            at_end = tail_offset + tn.end()
                        elif tn and LAW_WORD.search(name) and name not in GENERIC_LAW and len(act_bindings.get(name, ())) == 1:
                            dst_sfs, scope = next(iter(act_bindings[name])), "named"
                            words += " " + tail[:tn.end()].lstrip()
                            at_end = tail_offset + tn.end()
                        elif TAIL_AMBIG.match(tail) or (tn and LAW_WORD.search(name)):
                            stats["skip_ambiguous"] += 1
                            continue
                        else:
                            dst_sfs, scope = a["sfs"], "internal"
                            if other_act or listitem or "införande" in a["title"]:
                                scope = "internal?"   # read as this act's, but the paragraph also cites another act
                    if scope.startswith("internal"):
                        if kap is None and a["continuous"]:
                            kap = "*"
                        elif kap is None and x["kap"] is not None:
                            if PREV_KAP.search(text[max(0, m.start() - 120):m.start()]):
                                stats["skip_after_kap_list"] += 1
                                continue
                            kap = x["kap"]
                        if kap is not None and not a["chaptered"]:
                            stats["skip_kap_in_unchaptered"] += 1
                            continue
                    pars = split_list(m.group("pars"), DES)
                    sts = sty_list(m.group("st")) if m.group("st") else [(None, False)]
                    pks = split_list(m.group("pk"), r"\d+(?:\s?[a-z](?![a-zåäö]))?") if m.group("pk") else [(None, False)]
                    if len(pars) > 1 and m.group("st"):
                        sts, pks = [(None, False)], [(None, False)]   # "1 och 2 §§ första stycket": not read below §
                    for p, prng in pars:
                        for s, srng in sts:
                            for k, krng in (pks if s is not None and len(sts) == 1 else [(None, False)]):
                                emit(src, dst_sfs, kap, p, s, k, words, scope, prng or srng or krng, hist,
                                     (m.start(), at_end))
                # a stycke of the same paragraph
                for m in STY_ONLY.finditer(text):
                    if any(s <= m.start() < e for s, e in taken):
                        continue
                    before = text[max(0, m.start() - 40):m.start()]
                    tail = text[m.end():m.end() + 60]
                    if re.search(r"(§|§§|artikel|punkt|bilaga|kap\.)\s*$", before) or TAIL_NAMED.match(tail) and \
                            LAW_WORD.search(TAIL_NAMED.match(tail).group("name") or "") or TAIL_AMBIG.match(tail):
                        continue
                    if re.search(r"§[^.;:]{0,100}$", text[max(0, m.start() - 100):m.start()]):
                        continue   # goes on from a paragraph named before it in the sentence
                    if re.search(r"artikel|art\.|punkt|anvisning|mom\.", before) or \
                            re.search(r"(föregående|ovanstående|nästa|samma)\s$", before):
                        continue
                    sts = sty_list(m.group("st0"))
                    pks = split_list(m.group("pk0"), r"\d+") if m.group("pk0") else [(None, False)]
                    for s, srng in sts:
                        for k, krng in (pks if len(sts) == 1 else [(None, False)]):
                            emit(src, a["sfs"], x["kap"], x["par"], s, k, m.group(0), "same", srng or krng, hist,
                                 m.span())
                # whole acts
                for m in ACT_REF.finditer(text):
                    if not LAW_WORD.search(m.group("w")):
                        continue
                    if re.search(r"ändring i\s+(?:\w+\s+){0,2}$", text[max(0, m.start() - 30):m.start()]):
                        stats["skip_amendment_title"] += 1   # "lagen (1987:508) om ändring i lagen (1957:262)"
                        continue
                    if any(s <= m.start() and m.end() <= e for s, e in taken_acts):
                        continue   # already read as the act of a § reference ("5 § lagen (2011:1244)")
                    emit(src, m.group("sfs"), None, None, None, None, m.group(0), "act", False, hist or repeals, m.span())
    out.close()
    print(dict(stats))


if __name__ == "__main__":
    main()
