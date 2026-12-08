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
   paragraphs, stycken, punkter, and "har upphävts" statuses.
2. `tools/sfs_refs.py` reads every cross-reference out of the words by fixed rules into `build/refs.jsonl`, and
   resolves each one against the structure.
3. `tools/gen_lean.py` writes `SweLaw/S`, `SweLaw/R`, `SweLaw/F`, the fault lists and `results/summary.json`.
4. `tools/classify.py` adds the `context` column (live, past period, temporary act, earlier law, treaty), and writes
   `results/faults_live.csv`, `results/by_cited_act.csv` and `results/by_citing_act.csv`.
5. `tools/sfs_defs.py` extracts statutory definitions into `SweLaw/D`, `SweLaw/Defs.lean`, `results/definitions.csv`
   and `results/defined_terms.csv`.
6. `lake build` checks every theorem. That takes 5 to 7 minutes on 4 cores and stays well under 16 GB of RAM.

Every step is deterministic: the same source commit gives the same files, so `git status` after a run shows no
changes.

The Lean kernel is the final check on the Python tools. In the first full build it rejected one module, because the
source holds a paragraph twice (utlänningslagen 10 kap.). The parser now removes the duplicate.
