# Reproduce

Requirements: Lean 4.35.0 (`lean-toolchain`), Python 3.10+ (standard library only), git. No network access beyond
the two clones, and no language model.

```sh
git clone https://github.com/lexifina/sweden-law            # the source (one file per paragraph)
git -C sweden-law checkout 773972bb09                        # the commit this release was built from
git clone https://github.com/GustavFredrikson/lean-swedish-law && cd lean-swedish-law
tools/run_all.sh ../sweden-law
```

`tools/run_all.sh` runs these steps:

1. `tools/sfs_parse.py` reads `laws.csv` and every paragraph file into `build/structure.jsonl`. It reads acts,
   chapters, paragraphs, stycken, punkter, and "har upphävts" statuses.
2. `tools/sfs_refs.py` reads every cross-reference out of the words by fixed rules into `build/refs.jsonl`. It also
   resolves each reference against the structure.
3. `tools/gen_lean.py` writes `SweLaw/S`, `SweLaw/R`, `SweLaw/F` and `results/` (including `by_cited_act.csv` and
   `by_citing_act.csv`). The output is deterministic: the same inputs give the same files.
4. `tools/classify.py` adds the `context` column (`live`, `past_period`, `temporary`, `treaty`), writes
   `results/faults_live.csv`, and adds the split to `results/summary.json`.
5. `lake build` checks every theorem. That takes about 6 minutes on 4 cores and peaks well under 16 GB of RAM.

The Lean kernel is the final check on the Python resolver. In the first full build it rejected one module, because
the source holds a paragraph twice (utlänningslagen 10 kap.). The parser now removes the duplicate.
