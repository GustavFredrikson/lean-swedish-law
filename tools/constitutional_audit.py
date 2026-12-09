#!/usr/bin/env python3
"""Complementary Swedish constitutional / normgivningsmakt audits over all förordningar in force.

Deterministic, fixed-rule checks (no language model) extending tools/bemyndigande.py along four axes:

  1. rf87Leakage       Split-basis förordningar ("... och 8 kap. 7 § regeringsformen i fråga om övriga
                       bestämmelser") where a paragraph left in "övriga" prescribes a criminal penalty
                       (böter/penningböter/fängelse), a sanktionsavgift, a statutory fee, or vite.
                       Under RF 8 kap. 2-3 §§, criminal penalties cannot rest on RF 8 kap. 7 §.

  2. forordningPrison  Förordningar or kungörelser formally in force that directly prescribe fängelse
                       (prison). Under RF 8 kap. 3 §, government ordinances cannot introduce prison
                       penalties; surviving hits are pre-1974 remnants (excluding grundlagar).

  3. forordningFine    Inventory of förordningar or kungörelser formally in force that directly
                       prescribe böter or penningböter (candidates for checking statutory delegation).

  4. orphanedForordning
                       Förordningar or kungörelser formally in force WITHOUT a "meddelad med stöd av"
                       clause (the ~2,500+ acts skipped by bemyndigande.py) whose parent act named in
                       the title or opening paragraph is repealed. Split into live-reading vs.
                       past-year/transitional ("för år 19XX", "tillfällig", expired dates).

  5. subdelegMissing   RF 8 kap. 10 § vidaredelegation check: förordningar with a stated statutory
                       basis that sub-delegate substantive (non-verkställighet) rulemaking to an
                       agency or municipality where no cited parent lag contains sub-delegation words.

Input:  build/structure.jsonl and build/refs.jsonl (from tools/sfs_parse.py and tools/sfs_refs.py).
Output: results/constitutional_audit.csv and results/constitutional_audit_summary.json.
"""
import csv
import json
import os
import re
import sys
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUILD = os.path.join(ROOT, "build")
RES = os.path.join(ROOT, "results")
SRC_URL = "https://github.com/lexifina/sweden-law/tree/{commit}/{path}"

# Import bemyndigande.py's clause_stycken and constants for consistency
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bemyndigande as bm

GRUNDLAGAR = {"1949:105", "1974:152", "1810:0926", "1991:1469"}

SPLIT_RF87 = re.compile(
    r"8\s+kap\.\s+7\s*§\s+regeringsformen\s+i\s+fråga\s+om\s+övriga", re.I
)
PENALTY_RX = re.compile(
    r"\b(?:(?:döms|dömes|straffas)\s+(?:till|med)\s+(?:penningböter|böter|fängelse)"
    r"|till\s+(?:penningböter|böter|fängelse)\s+(?:döms|dömes))\b",
    re.I,
)
CONDITIONAL_PENALTY_RX = re.compile(
    r"\b(?:om\s+(?:en\s+tilltalad|någon|den)\b.*?(?:döms|dömes)"
    r"|innan\s+någon\b.*?(?:döms|dömes)"
    r"|som\s+(?:har\s+)?dömts)\b",
    re.I | re.S,
)
FANGELSE_RX = re.compile(r"\bfängelse\b", re.I)

BURDEN_RX = re.compile(
    r"\b(?:döms\s+till\s+(?:penningböter|böter|fängelse)"
    r"|till\s+(?:penningböter|böter|fängelse)\s+döms"
    r"|straffas\s+med\s+(?:penningböter|böter|fängelse)"
    r"|sanktionsavgift\s+ska\s+(?:tas\s+ut|påföras)"
    r"|ska\s+betala\s+(?:en\s+)?(?:års|ansöknings|tillsyns|kontroll)?avgift"
    r"|får\s+förena\s+ett\s+(?:föreläggande|förbud)\s+med\s+vite)\b",
    re.I,
)

SUBDELEG_IN_FORORD = re.compile(
    r"får\s+meddela\s+(?:närmare\s+|ytterligare\s+)?föreskrifter\s+om\b", re.I
)
VERKST_RX = re.compile(r"verkställighet", re.I)
SUBDELEG_IN_LAG = re.compile(
    r"eller\s+den\s+(?:förvaltnings)?myndighet"
    r"|överlåta\s+åt\s+(?:en\s+)?(?:förvaltnings)?myndighet"
    r"|bemyndiga\s+(?:en\s+)?(?:förvaltnings)?myndighet"
    r"|överlämna\s+åt\s+(?:en\s+)?(?:förvaltnings)?myndighet"
    r"|den\s+myndighet\s+som\s+regeringen\s+bestämmer"
    r"|efter\s+regeringens\s+bemyndigande",
    re.I,
)

SFS_REF_RX = re.compile(r"\((\d{4}:\d+)\)")
PAST_YEAR_TITLE_RX = re.compile(
    r"(?:för\s+år\s+(?:19\d\d|20[01]\d|202[0-5])\b"
    r"|medelvärde\s+för\s+år\b"
    r"|omräkningstal\s+för\s+år\b"
    r"|basbelopp\s+för\s+år\b"
    r"|inkomstbasbelopp\s+för\s+år\b"
    r"|prisbasbelopp\s+för\s+år\b"
    r"|för\s+budgetåret\b"
    r"|för\s+redovisningsåret\b"
    r"|för\s+redovisningsperioden\b"
    r"|för\s+kalendaråret\b"
    r"|för\s+kalenderåret\b"
    r"|vid\s+(?:19\d\d|20[01]\d)\s+års\b)",
    re.I,
)


def is_forordning(act):
    if act.get("status") != "inForce" or act.get("sfs") in GRUNDLAGAR:
        return False
    t = (act.get("title") or "").lower()
    return (
        re.search(r"\bförordning(?:en)?\s*\(", t) is not None
        or re.search(r"\bkungörelse(?:n)?\s*\(", t) is not None
        or t.startswith("förordning")
        or t.startswith("kungörelse")
    ) and not re.match(r"^(?:lag|balk)\s*\(", t)


def act_full_text(act):
    return "\n".join(
        " ".join(art.get("stycken") or [])
        for art in act.get("arts", [])
        if not art.get("repealed")
    )


def expand_scope_segment(seg, art_ids):
    """Expand a Swedish paragraph/chapter scope list (e.g. '2-4 kap. och 5 kap. 1-4 §§') into art IDs."""
    covered = set()
    seg = re.split(r";\s", seg)[0]
    cur_kap = None
    for tok in re.split(r",|\boch\b|\bsamt\b", seg):
        tok = tok.strip()
        if not tok:
            continue
        # Chapter range like "2-4 kap."
        krm = re.search(r"(\d+)\s*[-–]\s*(\d+)\s+kap\.", tok)
        if krm:
            k1, k2 = int(krm.group(1)), int(krm.group(2))
            for aid in art_ids:
                km2 = re.match(r"(\d+):", aid)
                if km2 and k1 <= int(km2.group(1)) <= k2:
                    covered.add(aid)
            continue
        km = re.search(r"(\d+)\s+kap\.", tok)
        if km:
            cur_kap = km.group(1)
            tok = tok[km.end():].strip()
            if not tok or re.match(r"^§§?$", tok):
                for aid in art_ids:
                    if aid.startswith(f"{cur_kap}:"):
                        covered.add(aid)
                continue
        if "stycket" in tok or "meningen" in tok:
            tok = re.split(r"§", tok)[0]
        rm = re.search(r"(\d+\s*[a-z]?)\s*[-–]\s*(\d+\s*[a-z]?)", tok)
        if rm:
            s1 = re.sub(r"\s+", "", rm.group(1))
            s2 = re.sub(r"\s+", "", rm.group(2))
            k1 = f"{cur_kap}:{s1}" if cur_kap else s1
            k2 = f"{cur_kap}:{s2}" if cur_kap else s2
            if k1 in art_ids and k2 in art_ids:
                i1, i2 = art_ids.index(k1), art_ids.index(k2)
                for aid in art_ids[min(i1, i2) : max(i1, i2) + 1]:
                    covered.add(aid)
            else:
                n1 = int(re.match(r"\d+", s1).group(0))
                n2 = int(re.match(r"\d+", s2).group(0))
                for aid in art_ids:
                    if cur_kap and not aid.startswith(f"{cur_kap}:"):
                        continue
                    base = aid.split(":")[-1]
                    bm = re.match(r"(\d+)", base)
                    if bm and n1 <= int(bm.group(1)) <= n2:
                        covered.add(aid)
        else:
            for sm in re.finditer(r"\b(\d+\s*[a-z]?)\b", tok):
                s = re.sub(r"\s+", "", sm.group(1))
                k = f"{cur_kap}:{s}" if cur_kap else s
                covered.add(k)
    return covered


def parse_non_rf87_scope(clause_items, act_arts):
    """Return set of art_ids explicitly covered by non-RF-8:7 delegations in the clause."""
    art_ids = [art["id"] for art in act_arts]
    covered = set()
    for _idx, st in clause_items:
        if SPLIT_RF87.search(st) and not re.search(r"i\s+fråga\s+om\s+\d", st):
            continue
        st_clean = re.sub(
            r"(?:,\s*och\s+|\s+och\s+|[-–]\s*)?8\s+kap\.\s+7\s*§\s+regeringsformen\s+i\s+fråga\s+om\s+övriga\s+bestämmelser\.?",
            "",
            st,
            flags=re.I,
        )
        parts = re.split(r"i\s+fråga\s+om\s+", st_clean, flags=re.I)
        for seg in parts[1:]:
            covered |= expand_scope_segment(seg, art_ids)
    return covered


def main():
    commit = open(os.path.join(ROOT, "SOURCE_COMMIT"), encoding="utf-8").read().strip()
    acts, refs = bm.load()
    acts_by_sfs = {a["sfs"]: a for a in acts.values()}

    forordningar = [a for a in acts.values() if is_forordning(a)]
    rows = []
    cnt = Counter()
    n_split_rf87 = 0
    n_no_clause = 0
    n_orphaned_past_year = 0

    for a in sorted(forordningar, key=lambda x: x["sfs"]):
        # Locate bemyndigande clause if any
        clause_art = None
        clause_items = []
        for art in a["arts"]:
            if art.get("repealed"):
                continue
            cs = list(bm.clause_stycken(art))
            if cs:
                clause_art = art
                clause_items = cs
                break

        # ------------------------------------------------------------
        # Check 1: RF 8:7 'övriga' leakage in split-basis förordningar
        # ------------------------------------------------------------
        if clause_items:
            clause_txt = " ".join(st for _, st in clause_items)
            if SPLIT_RF87.search(clause_txt):
                n_split_rf87 += 1
                covered = parse_non_rf87_scope(clause_items, a["arts"])
                for art in a["arts"]:
                    if art.get("repealed") or art["id"] == clause_art["id"]:
                        continue
                    if art["id"] in covered:
                        continue
                    txt = " ".join(art.get("stycken") or [])
                    m = BURDEN_RX.search(txt)
                    if m and not CONDITIONAL_PENALTY_RX.search(txt):
                        cnt["rf87Leakage"] += 1
                        rows.append({
                            "check": "rf87Leakage",
                            "sfs": a["sfs"],
                            "title": a["title"],
                            "par": art["id"],
                            "detail": m.group(0),
                            "related_sfs": "",
                            "snippet": txt[:240].replace("\n", " "),
                            "source_url": SRC_URL.format(commit=commit, path=art.get("file", a["path"])),
                        })

            # ------------------------------------------------------------
            # Check 5: RF 8:10 vidaredelegation (substantive, statutory)
            # ------------------------------------------------------------
            parent_lags = set()
            for idx, _st in clause_items:
                for r in refs[(a["id"], clause_art["id"], f"st-{idx + 1}")]:
                    tid = r["dst"][0]
                    if (
                        tid
                        and tid != a["id"]
                        and tid != bm.RF
                        and tid in acts
                        and acts[tid].get("status") == "inForce"
                    ):
                        parent_lags.add(tid)
            if parent_lags and not any(
                SUBDELEG_IN_LAG.search(act_full_text(acts[pid])) for pid in parent_lags
            ):
                is_split = bool(SPLIT_RF87.search(clause_txt))
                non_rf87_scope = parse_non_rf87_scope(clause_items, a["arts"]) if is_split else None
                for art in a["arts"]:
                    if art.get("repealed"):
                        continue
                    if is_split and art["id"] not in non_rf87_scope:
                        continue
                    # Skip if clause explicitly cites 8 kap. 11 § RF for this paragraph
                    if re.search(rf"8\s+kap\.\s+11\s*§.*?\b{re.escape(art['id'])}\b", clause_txt, re.I):
                        continue
                    for st in art.get("stycken") or []:
                        if (
                            SUBDELEG_IN_FORORD.search(st)
                            and not VERKST_RX.search(st)
                            and not re.search(r"regeringen\s+får\s+meddela", st, re.I)
                        ):
                            cnt["subdelegMissing"] += 1
                            rows.append({
                                "check": "subdelegMissing",
                                "sfs": a["sfs"],
                                "title": a["title"],
                                "par": art["id"],
                                "detail": "substantive agency sub-delegation without statutory sub-delegation words",
                                "related_sfs": ",".join(sorted(acts[p]["sfs"] for p in parent_lags)),
                                "snippet": st[:240].replace("\n", " "),
                                "source_url": SRC_URL.format(commit=commit, path=art.get("file", a["path"])),
                            })
        else:
            n_no_clause += 1
            # ------------------------------------------------------------
            # Check 4: Orphaned förordningar without 'meddelad med stöd av'
            # ------------------------------------------------------------
            title = a.get("title") or ""
            # Look for another act's SFS number in the title (excluding the act's own SFS)
            candidate_parents = [
                m.group(1) for m in SFS_REF_RX.finditer(title) if m.group(1) != a["sfs"]
            ]
            # Also check 1 § / ingress for explicit "ansluter till ... (YYYY:NNN)"
            if not candidate_parents and a["arts"]:
                first_art = a["arts"][0]
                first_txt = " ".join(first_art.get("stycken") or [])
                if re.search(r"\b(?:ansluter\s+till|tillämpningsföreskrifter\s+till|kompletterar)\b", first_txt, re.I):
                    candidate_parents = [
                        m.group(1) for m in SFS_REF_RX.finditer(first_txt) if m.group(1) != a["sfs"]
                    ]
            for psfs in dict.fromkeys(candidate_parents):
                pact = acts_by_sfs.get(psfs)
                if pact and pact.get("status") == "repealed":
                    is_past_year = bool(PAST_YEAR_TITLE_RX.search(title))
                    if is_past_year:
                        n_orphaned_past_year += 1
                        continue
                    cnt["orphanedForordning"] += 1
                    first_txt = " ".join(a["arts"][0].get("stycken") or []) if a["arts"] else ""
                    rows.append({
                        "check": "orphanedForordning",
                        "sfs": a["sfs"],
                        "title": title,
                        "par": a["arts"][0]["id"] if a["arts"] else "",
                        "detail": f"parent {psfs} ({pact['title']}) is repealed",
                        "related_sfs": psfs,
                        "snippet": first_txt[:240].replace("\n", " "),
                        "source_url": SRC_URL.format(commit=commit, path=a["path"]),
                    })

        # ------------------------------------------------------------
        # Checks 2 & 3: Direct criminal penalties in förordningar
        # ------------------------------------------------------------
        fine_recorded = False
        for art in a["arts"]:
            if art.get("repealed"):
                continue
            prison_recorded_par = False
            for st in art.get("stycken") or []:
                if PENALTY_RX.search(st) and not CONDITIONAL_PENALTY_RX.search(st):
                    if FANGELSE_RX.search(st):
                        if not prison_recorded_par:
                            prison_recorded_par = True
                            cnt["forordningPrison"] += 1
                            rows.append({
                                "check": "forordningPrison",
                                "sfs": a["sfs"],
                                "title": a["title"],
                                "par": art["id"],
                                "detail": "prescribes fängelse directly in a förordning",
                                "related_sfs": "",
                                "snippet": st[:240].replace("\n", " "),
                                "source_url": SRC_URL.format(commit=commit, path=art.get("file", a["path"])),
                            })
                    elif not fine_recorded:
                        fine_recorded = True
                        cnt["forordningFine"] += 1
                        rows.append({
                            "check": "forordningFine",
                            "sfs": a["sfs"],
                            "title": a["title"],
                            "par": art["id"],
                            "detail": "prescribes böter/penningböter directly in a förordning",
                            "related_sfs": "",
                            "snippet": st[:240].replace("\n", " "),
                            "source_url": SRC_URL.format(commit=commit, path=art.get("file", a["path"])),
                        })

    order = [
        "rf87Leakage",
        "forordningPrison",
        "orphanedForordning",
        "subdelegMissing",
        "forordningFine",
    ]
    rows.sort(key=lambda r: (order.index(r["check"]), r["sfs"], r["par"]))

    os.makedirs(RES, exist_ok=True)
    csv_path = os.path.join(RES, "constitutional_audit.csv")
    fieldnames = ["check", "sfs", "title", "par", "detail", "related_sfs", "snippet", "source_url"]
    with open(csv_path, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=fieldnames)
        w.writeheader()
        w.writerows(rows)

    summary = {
        "forordningar_in_force": len(forordningar),
        "split_rf87_forordningar": n_split_rf87,
        "without_stated_basis": n_no_clause,
        "orphaned_past_year_excluded": n_orphaned_past_year,
        "counts": {k: cnt[k] for k in order},
        "distinct_acts": {
            k: len({r["sfs"] for r in rows if r["check"] == k}) for k in order
        },
    }
    json_path = os.path.join(RES, "constitutional_audit_summary.json")
    with open(json_path, "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2, ensure_ascii=False)
        f.write("\n")

    print(json.dumps(summary, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
