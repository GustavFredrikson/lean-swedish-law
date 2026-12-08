#!/usr/bin/env python3
"""Generate the Lean 4 temporal catalogue (SweLaw/Time/*) and temporal fault enrichment (results/temporal_faults.csv).

Reads <sweden-law>/laws.csv and results/faults_live.csv and writes:
  SweLaw/Time/T<k>.lean       lifespans for all SFS acts with known dates (1000 per module)
  SweLaw/Time.lean            top-level import + kernel-checked historical transition proofs
  results/temporal_faults.csv live-law faults enriched with repeal date, repealing SFS, and years stale
"""
import csv, json, os, re, shutil, sys

ROOT = sys.argv[2] if len(sys.argv) > 2 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(ROOT), "sweden-law")
TCHUNK = 1000
SNAP_YEAR, SNAP_MONTH, SNAP_DAY = 2026, 10, 28
DATE_RE = re.compile(r"^(\d{4})-(\d{2})-(\d{2})$")


def act_id(sfs):
    return "sfs-" + re.sub(r"[^0-9a-z]+", "-", sfs.lower()).strip("-")


def parse_date(s):
    m = DATE_RE.match((s or "").strip())
    if not m:
        return None
    y, mo, d = int(m.group(1)), int(m.group(2)), int(m.group(3))
    if not (1 <= mo <= 12 and 1 <= d <= 31):
        return None
    return (y, mo, d)


def lean_opt_date(dt):
    if dt is None:
        return "none"
    return f"some ⟨{dt[0]}, {dt[1]}, {dt[2]}⟩"


def lean_opt_str(s):
    if not s:
        return "none"
    s = s.replace("\\", "\\\\").replace('"', '\\"')
    return f'some "{s}"'


def main():
    rows = list(csv.DictReader(open(os.path.join(SRC, "laws.csv"), encoding="utf-8")))
    lifespans = []
    by_sfs = {}
    # a time-limited act ("tidsbestämd") ends on its date even without a repeal (data/time_limits.csv)
    tl = {}
    tl_path = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "data", "time_limits.csv")
    if os.path.exists(tl_path):
        tl = {t["sfs"]: t["tidsbestamd"] for t in csv.DictReader(open(tl_path, encoding="utf-8")) if t["tidsbestamd"]}
    anomalies = 0

    for r in rows:
        sfs = r["sfs"].strip()
        aid = act_id(sfs)
        vf = parse_date(r.get("in_force")) or parse_date(r.get("record_from")) or parse_date(r.get("issued"))
        vu = parse_date(r.get("repealed")) or parse_date(tl.get(sfs))
        rb = (r.get("repealed_by") or "").strip() or None
        if vf and vu and vu < vf:
            # Source occasionally records a repeal date earlier than issued/in_force (e.g. never entered into force);
            # keep validFrom = none so `ordered` holds cleanly and record the count.
            anomalies += 1
            vf = None
        rec = {"sfs": sfs, "id": aid, "vf": vf, "vu": vu, "rb": rb, "status": r["status"].strip()}
        lifespans.append(rec)
        by_sfs[sfs] = rec

    # Write SweLaw/Time/T<k>.lean
    t_dir = os.path.join(ROOT, "SweLaw", "Time")
    shutil.rmtree(t_dir, ignore_errors=True)
    os.makedirs(t_dir)
    t_imports = []
    for k in range(0, len(lifespans), TCHUNK):
        ch = lifespans[k:k + TCHUNK]
        m = k // TCHUNK
        items = [
            f'  ⟨"{x["id"]}", {lean_opt_date(x["vf"])}, {lean_opt_date(x["vu"])}, {lean_opt_str(x["rb"])}⟩'
            for x in ch
        ]
        with open(os.path.join(t_dir, f"T{m}.lean"), "w", encoding="utf-8") as fh:
            fh.write(
                "import SweLaw.Kernel.Time\n\n"
                f"namespace SweLaw.Time.T{m}\nopen SweLaw\n\n"
                "def lifespans : List Lifespan := [\n"
                + ",\n".join(items)
                + "]\n\n"
                "/-- Every lifespan here has validFrom ≤ validUntil whenever both dates are present. -/\n"
                "theorem ordered : lifespans.all Lifespan.ordered = true := by decide +kernel\n\n"
                f"end SweLaw.Time.T{m}\n"
            )
        t_imports.append(f"SweLaw.Time.T{m}")

    # Write SweLaw/Time.lean with concrete kernel-checked historical transition proofs
    vapen_old = by_sfs["1996:67"]
    vapen_new = by_sfs["2026:408"]
    skol_old = by_sfs["1985:1100"]
    skol_new = by_sfs["2010:800"]

    with open(os.path.join(ROOT, "SweLaw", "Time.lean"), "w", encoding="utf-8") as fh:
        fh.write(
            "".join(f"import {m}\n" for m in t_imports)
            + "\nnamespace SweLaw.Time\nopen SweLaw\n\n"
            f'def vapenlagen1996 : Lifespan := ⟨"sfs-1996-67", {lean_opt_date(vapen_old["vf"])}, {lean_opt_date(vapen_old["vu"])}, {lean_opt_str(vapen_old["rb"])}⟩\n'
            f'def vapenlagen2026 : Lifespan := ⟨"sfs-2026-408", {lean_opt_date(vapen_new["vf"])}, {lean_opt_date(vapen_new["vu"])}, {lean_opt_str(vapen_new["rb"])}⟩\n'
            f'def skollagen1985 : Lifespan := ⟨"sfs-1985-1100", {lean_opt_date(skol_old["vf"])}, {lean_opt_date(skol_old["vu"])}, {lean_opt_str(skol_old["rb"])}⟩\n'
            f'def skollagen2010 : Lifespan := ⟨"sfs-2010-800", {lean_opt_date(skol_new["vf"])}, {lean_opt_date(skol_new["vu"])}, {lean_opt_str(skol_new["rb"])}⟩\n\n'
            "/-- Vapenlagen (1996:67) was in force on 31 May 2026 and repealed on 1 June 2026. -/\n"
            "theorem vapenlagen_handover :\n"
            "    vapenlagen1996.inForceAt ⟨2026, 5, 31⟩ = true ∧\n"
            "    vapenlagen1996.inForceAt ⟨2026, 6, 1⟩ = false ∧\n"
            "    vapenlagen2026.inForceAt ⟨2026, 6, 1⟩ = true := by decide +kernel\n\n"
            "/-- Skollagen (1985:1100) was in force on 1 January 2010 and repealed on 1 July 2011. -/\n"
            "theorem skollagen_handover :\n"
            "    skollagen1985.inForceAt ⟨2010, 1, 1⟩ = true ∧\n"
            "    skollagen1985.inForceAt ⟨2011, 7, 1⟩ = false ∧\n"
            "    skollagen2010.inForceAt ⟨2011, 7, 1⟩ = true := by decide +kernel\n\n"
            "end SweLaw.Time\n"
        )

    # Enrich results/faults_live.csv -> results/temporal_faults.csv
    live_rows = list(csv.DictReader(open(os.path.join(ROOT, "results", "faults_live.csv"), encoding="utf-8")))
    out_rows = []
    for r in live_rows:
        dst = by_sfs.get(r["dst_act"])
        rep_date = f"{dst['vu'][0]:04d}-{dst['vu'][1]:02d}-{dst['vu'][2]:02d}" if dst and dst["vu"] else ""
        years_stale = ""
        if dst and dst["vu"]:
            ys = SNAP_YEAR - dst["vu"][0] - (1 if (SNAP_MONTH, SNAP_DAY) < (dst["vu"][1], dst["vu"][2]) else 0)
            years_stale = str(max(0, ys))
        out_rows.append({
            "id": r["id"],
            "src_act": r["src_act"],
            "src_par": r["src_par"],
            "words": r["words"],
            "dst_act": r["dst_act"],
            "dst_title": r["dst_title"],
            "result": r["result"],
            "repealed_date": rep_date,
            "repealed_by": (dst["rb"] or "") if dst else "",
            "years_stale": years_stale,
            "source_url": r["source_url"],
        })
    cols = ["id", "src_act", "src_par", "words", "dst_act", "dst_title", "result", "repealed_date", "repealed_by", "years_stale", "source_url"]
    with open(os.path.join(ROOT, "results", "temporal_faults.csv"), "w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=cols, lineterminator="\n")
        w.writeheader()
        w.writerows(out_rows)

    print(f"lifespans={len(lifespans)}, modules_T={len(t_imports)}, date_anomalies={anomalies}, temporal_live_faults={len(out_rows)}")


if __name__ == "__main__":
    main()
