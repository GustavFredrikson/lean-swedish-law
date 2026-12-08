#!/usr/bin/env python3
"""Sort the proved faults by whether the citing provision still reads as live law. Fixed rules, no language model.

Adds a column `context` to results/faults.csv / .jsonl:
  treaty        the citing act is a tax or social-security treaty (dubbelbeskattningsavtal, avtal mellan Sverige och ...),
                which cites the laws of the day it was made
  past_period   the citing act's title names a year before 2025, or the citing stycke or act names a year or period that is over ("för år 1999", "vid 1990 års taxering",
                "budgetåret 1993/94", "före den 1 januari 2001")
  earlier_law   the words name the earlier law on purpose: what was granted, given or registered under it ("lån som
                har beviljats enligt ...", "servitut som har tillkommit enligt ..."), or the law an old regulation was
                made under ("med stöd av ...")
  temporary     the citing act is transitional or temporary by its title (ikraftträdande, införande, försöksverksamhet,
                provisoriska, tillfälliga, övergångs-)
  redirected    the cited act was replaced, and a general redirect rule makes references to it read as references to
                its successor (results/redirects.csv, from tools/redirects.py), e.g. sekretesslagen (1980:100) by
                offentlighets- och sekretesslagen (2009:400), övergångsbestämmelser punkt 2
  live          none of these: the reference reads as part of law in force today
Adds a column `checks`, mechanical tags (fixed rules, not proved), separated by ";":
  invalid_at_enactment   the citing paragraph got its present wording after the cited act, § or chapter was repealed
  inconsistent_update    the citing act cites the repealed act here, and its successor elsewhere
  name_id_mismatch       the name written before the SFS number is not the cited act's name
                         ("offentlighets- och sekretesslagen (1980:100)")
Writes results/faults_live.csv and adds the split to results/summary.json.
"""
import csv, json, os, re, sys
ROOT = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC_YEAR = 2026
# the sweden-law clone, for dates and raw paragraph trailers (optional; without it the `checks` column is not filled)
SRC = sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.path.dirname(ROOT), "sweden-law")
TRAILER = re.compile(r"(?:Lag|Förordning|Kungörelse)\s*\((\d{4}:\d+)\)\.?\s*$")
UPPH_BY = re.compile(r"[Hh]ar upphävts genom (?:lag|förordning|kungörelse) \((\d{4}:\d+)\)")
NAMED = re.compile(r"([A-Za-zÅÄÖåäö-]+(?:\s+och\s+[A-Za-zÅÄÖåäö-]+)?)\s*\((\d{4}:\d+)\)\s*$")
GENERIC = {"lagen", "förordningen", "kungörelsen", "balken", "instruktionen", "stadgan", "ordningen"}
TREATY = re.compile(r"dubbelbeskattning|skatteavtal|avtal mellan Sverige|avtal med \w+|konvention|överenskommelse", re.I)
TEMP = re.compile(r"ikraftträdande|införande|försöksverksamhet|provisorisk|tillfällig|övergångs|försök med", re.I)
YEARS = re.compile(r"(?:för|under|avseende|till och med|t\.o\.m\.)\s+(?:år|åren|kalenderåret|inkomståret|beskattningsåret|budgetåret)\s+(\d{4})"
                   r"|vid\s+(\d{4})\s+års\s+taxering|(\d{4})\s+års\s+(?:taxering|budget|avtal)|budgetåret\s+(\d{4})/"
                   r"|(?:före|efter utgången av|till och med)\s+den\s+\d{1,2}\s+\w+\s+(\d{4})"
                   r"|(?:före|efter|sedan|till)\s+utgången\s+av\s+(?:år\s+|\w+\s+)?(\d{4})", re.I)
# the reference names the earlier law on purpose: what was granted, given or registered under it, or the law a
# regulation was once made under ("med stöd av" in its ingress)
EARLIER = re.compile(r"(?:har|hade|som|tidigare)\s+(?:\w+\s+){0,4}?(?:beviljats|beviljas|lämnats|meddelats|tillkommit|fått|utsetts|getts|"
                     r"registrerats|bildats|beslutats|ingåtts)\b[^;]{0,700}$|(?:är|var)\s+registrerad\s+[^;]{0,80}$"
                     r"|med stöd av\s+[^;]{0,80}$|pensionsrätt\s+[^;]{0,80}$|försöksverksamhet\s+[^;]{0,120}$", re.I)


def title_past(title):
    t = re.sub(r"\(\d{4}:[^)]*\)", "", title)
    ys = [int(y) for y in re.findall(r"\b(1[89]\d{2}|20\d{2})\b", t)]
    return bool(ys) and max(ys) < SRC_YEAR - 1


def past(text):
    ys = [int(y) for m in YEARS.finditer(text) for y in m.groups() if y]
    return bool(ys) and max(ys) < SRC_YEAR - 1


def main():
    S = {}
    for l in open(f"{ROOT}/build/structure.jsonl", encoding="utf-8"):
        a = json.loads(l); S[a["sfs"]] = a
    rows = [json.loads(l) for l in open(f"{ROOT}/results/faults.jsonl", encoding="utf-8")]
    laws, amend_day = {}, {}
    if os.path.isdir(SRC):
        laws = {x["sfs"]: x for x in csv.DictReader(open(os.path.join(SRC, "laws.csv"), encoding="utf-8"))}
        for x in csv.DictReader(open(os.path.join(SRC, "data", "amendments.csv"), encoding="utf-8")):
            d = x["in_force"][:10]
            if re.match(r"\d{4}-\d\d-\d\d$", d):
                amend_day[x["amending_sfs"]] = min(d, amend_day.get(x["amending_sfs"], d))

    def day_of(sfs):
        x = laws.get(sfs)
        return amend_day.get(sfs) or (x and (x["in_force"] or x["issued"])) or ""

    def raw(act, par_id):
        a = S[act]
        x = next((x for x in a["arts"] if x["id"] == par_id), None)
        if not x or not laws:
            return ""
        try:
            return open(os.path.join(SRC, x["file"]), encoding="utf-8").read()
        except OSError:
            return ""

    cites = {}   # citing act -> acts it cites anywhere, from the reference reading
    for l in open(f"{ROOT}/build/refs.jsonl", encoding="utf-8"):
        x = json.loads(l)
        cites.setdefault(x["src"][0], set()).add(x["dst"][0])
    sfs_of_id = {a["id"]: a["sfs"] for a in S.values()}
    redirect = {}
    rp = f"{ROOT}/results/redirects.csv"
    if os.path.exists(rp):
        for x in csv.DictReader(open(rp, encoding="utf-8")):
            redirect.setdefault(x["old_act"], x["rule_act"])
    for r in rows:
        a = S[r["src_act"]]
        x = next((x for x in a["arts"] if x["id"] == r["src_par"]), None)
        st = r["src_path"].split("/")[0] if r["src_path"] else "st-1"
        i = int(st[3:]) - 1
        text = x["stycken"][i] if x and i < len(x["stycken"]) else ""
        whole = " ".join(x["stycken"]) if x else ""
        w = re.split(r"§|[(]", r["words"])[0].strip() or r["words"][:8]
        j = text.find(w)
        before = text[max(0, j - 800):j] if j >= 0 else ""
        if TREATY.search(a["title"]):
            r["context"] = "treaty"
        elif past(text) or title_past(a["title"]) or (past(whole) and not re.search(r"\b20(2[5-9])\b", whole)):
            r["context"] = "past_period"
        elif EARLIER.search(before):
            r["context"] = "earlier_law"
        elif TEMP.search(a["title"]):
            r["context"] = "temporary"
        elif r["result"] == "actInactive" and r["dst_act"] in redirect:
            r["context"] = "redirected"
        else:
            r["context"] = "live"
        r["redirect_rule"] = redirect.get(r["dst_act"], "") if r["result"] == "actInactive" else ""
        checks = []
        if laws:
            src_text = raw(r["src_act"], r["src_par"])
            tm = re.findall(r"(?:Lag|Förordning|Kungörelse)\s*\((\d{4}:\d+)\)\.", src_text)
            wording_day = day_of(tm[-1]) if tm else day_of(r["src_act"])
            if r["result"] == "actInactive":
                gone = (laws.get(r["dst_act"]) or {}).get("repealed", "") or S[r["dst_act"]].get("expired", "")
            else:
                um = UPPH_BY.search(raw(r["dst_act"], r["dst_par"]) if not r["dst_par"].startswith("kap-") else "")
                gone = day_of(um.group(1)) if um else ""
            if gone and wording_day and wording_day[:10] > gone[:10]:
                checks.append("invalid_at_enactment")
            if r["result"] == "actInactive":
                succ = (laws.get(r["dst_act"]) or {}).get("repealed_by", "")
                mine = {sfs_of_id.get(i, "") for i in cites.get(S[r["src_act"]]["id"], ())}
                if succ and succ in mine:
                    checks.append("inconsistent_update")
                j2 = text.find("(" + r["dst_act"] + ")")
                nm = NAMED.search(text[max(0, j2 - 60):j2 + len(r["dst_act"]) + 2]) if j2 >= 0 else None
                if nm and nm.group(1).lower() not in GENERIC:
                    name = nm.group(1).lower()
                    title = re.sub(r"\s*\(.*?\)", "", r["dst_title"]).lower().strip()
                    succ_title = re.sub(r"\s*\(.*?\)", "", (laws.get(succ) or {}).get("title", "")).lower().strip()
                    if not title.startswith(("lag ", "förordning ", "kungörelse ")) and title and \
                            not name.startswith(title[:max(4, len(title) - 2)]) and \
                            succ_title and name.startswith(succ_title[:max(4, len(succ_title) - 2)]):
                        checks.append("name_id_mismatch")
        r["checks"] = ";".join(checks)
    cols = list(rows[0].keys())
    for name, sel in (("faults", rows), ("faults_live", [r for r in rows if r["context"] == "live"])):
        with open(f"{ROOT}/results/{name}.csv", "w", newline="", encoding="utf-8") as fh:
            w = csv.DictWriter(fh, fieldnames=cols); w.writeheader(); w.writerows(sel)
    with open(f"{ROOT}/results/faults.jsonl", "w", encoding="utf-8") as fh:
        for r in rows:
            fh.write(json.dumps(r, ensure_ascii=False) + "\n")
    from collections import Counter
    split = Counter(r["context"] for r in rows)
    live = [r for r in rows if r["context"] == "live"]
    s = json.load(open(f"{ROOT}/results/summary.json"))
    s["faults_by_context"] = dict(split)
    s["live_faults_by_result"] = dict(Counter(r["result"] for r in live))
    s["live_citing_acts"] = len({r["src_act"] for r in live})
    s["live_checks"] = dict(Counter(c for r in live for c in r["checks"].split(";") if c))
    json.dump(s, open(f"{ROOT}/results/summary.json", "w"), indent=1, ensure_ascii=False)
    # tallies: per cited act and per citing act, all faults and live ones
    for name, key, title in (("by_cited_act", "dst_act", "dst_title"), ("by_citing_act", "src_act", "src_title")):
        allc, livec, titles = Counter(), Counter(), {}
        for r in rows:
            k = r[key] if key == "src_act" or r["result"] == "actInactive" else r["dst_act"]
            allc[k] += 1; titles[k] = r[title]
            if r["context"] == "live":
                livec[k] += 1
        with open(f"{ROOT}/results/{name}.csv", "w", newline="", encoding="utf-8") as fh:
            w = csv.writer(fh)
            w.writerow(["sfs", "title", "faults_live", "faults_all"])
            for k in sorted(allc, key=lambda k: (-livec[k], -allc[k], k)):
                w.writerow([k, titles[k], livec[k], allc[k]])
    print(dict(split), s["live_faults_by_result"], s["live_citing_acts"], s["live_checks"])


if __name__ == "__main__":
    main()
