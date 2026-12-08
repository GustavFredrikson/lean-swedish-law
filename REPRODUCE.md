# Reproduce

Requirements: Lean 4.35.0 (`lean-toolchain`, installed by `elan`), Python 3.10 or later (standard library only), and
git. No network access is needed beyond the two clones, and no language model is used.

```sh
git clone https://github.com/lexifina/sweden-law             # the source (one file per paragraph)
git -C sweden-law checkout 773972bb09                         # the commit this release was built from
git clone https://github.com/GustavFredrikson/lean-swedish-law
cd lean-swedish-law
tools/run_all.sh ../sweden-law
git status                                                    # nothing should have changed
```

`tools/run_all.sh` runs these steps:

1. `tools/sfs_parse.py` reads `laws.csv` and every paragraph file into `build/structure.jsonl`: acts, chapters,
   paragraphs, stycken, punkter, and "har upphävts" statuses. An act whose "tidsbestämd" date in
   `data/time_limits.csv` has passed is read as no longer in force.
2. `tools/sfs_refs.py` reads every cross-reference out of the words by fixed rules into `build/refs.jsonl`, and
   resolves each one against the structure.
3. `tools/gen_lean.py` writes `SweLaw/S`, `SweLaw/R`, `SweLaw/F`, the fault lists and `results/summary.json`.
4. `tools/redirects.py` finds general redirect rules ("Om det i lag eller annan författning hänvisas till ... som har
   ersatts genom ...") and writes `results/redirects.csv`.
5. `tools/classify.py` adds the `context` column (live, redirected, past period, temporary act, earlier law, treaty)
   and the `checks` column, and writes `results/faults_live.csv`, `results/by_cited_act.csv` and
   `results/by_citing_act.csv`.
6. `tools/sfs_defs.py` extracts statutory definitions into `SweLaw/D`, `SweLaw/Defs.lean`, `results/definitions.csv`
   and `results/defined_terms.csv`.
7. `tools/sfs_time.py` writes the lifespans in `SweLaw/Time` and `results/temporal_faults.csv`, and
   `tools/build_site.py` writes the data for the web explorer in `docs/`.
8. `tools/build_graph.py` writes `docs/graph/data/graph.json` for the 3D graph. If Node.js is installed,
   `tools/graph_layout.mjs` precomputes its layout (`docs/graph/data/layout.json`, about 30 seconds) with the vendored
   d3-force-3d; without it, the page computes the same layout in the browser.
9. `lake build` checks every theorem. That takes 5 to 7 minutes on 4 cores and stays well under 16 GB of RAM.

`data/time_limits.csv` is the one input that does not come from the sweden-law clone, because that source does not
carry the field. It was fetched from Riksdagen's dokumentstatus records on 8 December 2026 with
`tools/fetch_time_limits.py`, the only step that needs network access. It is committed, so the pipeline above runs
offline.

Every step is deterministic: the same source commit gives the same files, so `git status` after a run shows no
changes.

The Lean kernel is the final check on the Python tools. In the first full build it rejected one module, because the
source holds a paragraph twice (utlänningslagen 10 kap.). The parser now removes the duplicate.
