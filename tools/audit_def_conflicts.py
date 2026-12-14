#!/usr/bin/env python3
"""Cross-join statutory definitions (results/definitions.csv) with the cross-reference graph (build/refs.jsonl)
to find terms defined in 2+ statutes where the defining statutes directly cite each other.

Writes results/definition_conflicts.md.
"""
import csv, json, os, sys
from collections import defaultdict

ROOT = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def main():
    defs_by_term = defaultdict(list)
    for r in csv.DictReader(open(os.path.join(ROOT, "results", "definitions.csv"), encoding="utf-8")):
        defs_by_term[r["term"]].append(r)

    acts_by_id = {}
    for l in open(os.path.join(ROOT, "build", "structure.jsonl"), encoding="utf-8"):
        a = json.loads(l)
        acts_by_id[a["id"]] = a["sfs"]

    edges = set()
    for l in open(os.path.join(ROOT, "build", "refs.jsonl"), encoding="utf-8"):
        r = json.loads(l)
        if r["historical"] or r["scope"] == "internal?":
            continue
        sa, da = r["src"][0], r["dst"][0]
        if sa and da and sa != da and sa in acts_by_id and da in acts_by_id:
            edges.add((acts_by_id[sa], acts_by_id[da]))

    linked = []
    for term, items in defs_by_term.items():
        sfs_set = sorted({x["src_act"] for x in items})
        if len(sfs_set) < 2:
            continue
        pairs = [(a, b) for a in sfs_set for b in sfs_set if a != b and (a, b) in edges]
        if not pairs:
            continue
        # Measure lexical divergence: count distinct normalized wordings
        wordings = {x["words"].strip().lower() for x in items}
        linked.append((len(pairs), len(wordings), len(sfs_set), term, pairs, items))

    linked.sort(key=lambda x: (-x[0], -x[1], x[3]))

    lines = [
        "# Cross-Statute Statutory Definition Overlap & Divergence Audit",
        "",
        f"Cross-joining the **kernel-checked statutory definitions** (`SweLaw/D`) with the SFS cross-reference graph "
        f"identifies **{len(linked)} legal terms** defined in 2+ statutes where the defining statutes **directly cite each other**.",
        "",
        "Some of these are intentional harmonization (e.g. `EES`, `unionstullkodexen`, `polymer`). Others are **divergences**: "
        "connected statutes give the same term different meanings. Each definition is scoped to its own act or chapter "
        "(\"i denna lag\", \"i detta kapitel\"), so a divergence is not a contradiction in law. It is a place where a reader "
        "moving between the acts must take care, and where a drafter may want to check that the difference is intended.",
        "",
        "## Highlighted divergences",
        "",
        "1. **`företag` (10 statutes, 11 direct cross-ref pairs, incl. `1999:1229` ↔ `2011:1244`):**",
        "   - `1998:1620` 1 §: *\"Med företag avses i denna lag **fysiska och juridiska personer**.\"*",
        "   - `2011:1244` (*Skatteförfarandelagen*) 33 a kap. 3 §: *\"Med företag avses i detta kapitel **inte en fysisk person**.\"*",
        "   - `1999:1229` (*Inkomstskattelagen*) 11 a kap. 2 §: restricted to Swedish *aktiebolag* or equivalent foreign company with permanent establishment.",
        "   - `2022:1461` 1 kap. 4 §: anyone approved for F-skatt under `2011:1244` 9 kap. 1 §.",
        "2. **`hälso- och sjukvård` (7 statutes, 13 direct cross-ref pairs):**",
        "   - `2010:659` (*Patientsäkerhetslagen*) and `1996:799` include dental care (*tandvårdslagen*) and circumcision (*2001:499*); "
        "`2014:821` (*Patientlagen*) and `2017:30` (*Hälso- och sjukvårdslagen*) define it as medical prevention/treatment + ambulance transport; "
        "`2023:30` scopes it to regional responsibility while `2023:490` scopes it to municipal responsibility.",
        "3. **`värdeöverföring` (5 statutes, 5 direct cross-ref pairs, incl. `1999:1229` ↔ `2005:551` ↔ `2010:800`):**",
        "   - `2005:551` (*Aktiebolagslagen*) 17 kap. 1 § and `1999:1229` 43 kap. 5 § enumerate four corporate distributions; "
        "`2010:800` (*Skollagen*) 2 a kap. 17 § defines it broadly as any business transaction reducing net assets attributable to a school unit.",
        "",
        "## Top 25 cross-referencing multi-statute terms",
        "",
        "| Term | Statutes | Direct citing pairs | Distinct wordings | Sample citing pairs |",
        "|---|---:|---:|---:|---|",
    ]
    for n_pairs, n_words, n_acts, term, pairs, _ in linked[:25]:
        sample = ", ".join(f"`{a}`→`{b}`" for a, b in pairs[:3])
        lines.append(f"| **{term}** | {n_acts} | {n_pairs} | {n_words} | {sample} |")

    out_path = os.path.join(ROOT, "results", "definition_conflicts.md")
    with open(out_path, "w", encoding="utf-8") as fh:
        fh.write("\n".join(lines) + "\n")
    with open(os.path.join(ROOT, "results", "definition_conflicts.csv"), "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh, lineterminator="\n")
        w.writerow(["term", "acts", "citing_pairs", "distinct_wordings"])
        for n_pairs, n_words, n_acts, term, _, _ in linked:
            w.writerow([term, n_acts, n_pairs, n_words])
    print(f"Wrote {out_path} ({len(linked)} cross-referencing multi-statute terms)")


if __name__ == "__main__":
    main()
