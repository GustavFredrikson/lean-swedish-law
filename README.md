# lean-swedish-law

[![CI](https://github.com/GustavFredrikson/lean-swedish-law/actions/workflows/ci.yml/badge.svg)](https://github.com/GustavFredrikson/lean-swedish-law/actions/workflows/ci.yml)

Swedish statutes (Svensk författningssamling, SFS) written out in Lean 4. A proof checker can then check what the
statutes say about themselves and find where a reference no longer holds.

**Status: first pilot release (8 December 2026).** Structure and references cover every act in force. The fault layer
covers only one kind of fault for now: references to law that is no longer in force. See [REPORT.md](REPORT.md).

This is an independent port of the method and kernel of [lexifina/lean-romania-law](https://github.com/lexifina/lean-romania-law)
and [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law), both released under CC0 by Lexifina. The Swedish text
comes from Lexifina's [lexifina/sweden-law](https://github.com/lexifina/sweden-law), which builds on Riksdagen's open
data. Lexifina has not reviewed or endorsed this work.

## What is in it

| Layer | Where | What the kernel checks |
|---|---|---|
| Kernel | `SweLaw/Kernel` (handwritten) | Definitions of act, paragraph (§), stycke, punkt, place, reference and fault, with soundness lemmas |
| Structure | `SweLaw/S` (generated) | All 11,437 SFS acts in the source, both in force and repealed. For the 5,303 acts in force, every paragraph with its stycken and punkter and its status ("har upphävts" or not). Each catalogue bucket is proved to list exactly the acts declared in it (`#index_complete`) |
| References | `SweLaw/R` (generated) | 85,306 cross-references read from the text ("3 kap. 5 § andra stycket", "lagen (2011:1244)", "brottsbalken"). For each one, `decide +kernel` proves that the citing stycke exists and the cited act, paragraph, stycke or punkt exists and is in force |
| Faults | `SweLaw/F` (generated) | 1,986 references to law that is no longer in force, 788 of them in provisions that still read as live law. Each is proved from the structure: the cited act is repealed, or the cited paragraph "har upphävts", or the cited chapter was repealed as a whole |

`lake build` checks all of it: 395 modules, Lean 4.35, core only. There is no `sorry`, no `native_decide`, and no
axiom beyond Lean's standard ones.

## Proved vs. not proved

These are kept strictly apart:

- **Proved** (`results/faults.csv`, column `basis = proved`). Given the reference as the fixed rules read it, the Lean
  kernel proves the fault from the structure. A theorem does not prove that the reading is right. A hand-read random
  sample found the reading right in about 9 of 10 cases (see REPORT.md).
- **Unproved candidates** (`results/candidates.jsonl`). References to a paragraph, stycke or punkt that is not in the
  text. Most of these are misreadings, for example a list of another act's paragraphs. They are not faults until a
  person checks them.
- **AI-flagged contradictions: none.** The pipeline makes no LLM calls. Any future layer of AI-read "potential
  contradictions" will go in its own file and will never be marked proved.

## Results

| File | Holds |
|---|---|
| [`results/faults_live.csv`](results/faults_live.csv) | the 788 proved faults in provisions that still read as live law |
| [`results/faults.csv`](results/faults.csv) (.jsonl) | every proved fault, with its quoted words, the cited act, a link to the source, and a `context` column (live, past period, temporary act, treaty) |
| [`results/by_cited_act.csv`](results/by_cited_act.csv) | repealed acts still cited, by number of references |
| [`results/by_citing_act.csv`](results/by_citing_act.csv) | acts in force that cite repealed law, by number of references |
| [`results/candidates.jsonl`](results/candidates.jsonl) | unproved candidates (dangling paragraph or stycke references) |
| [`results/summary.json`](results/summary.json) | counts |

## Build

```
lake build                      # check the Lean layers as committed
tools/run_all.sh ../sweden-law  # regenerate everything from a clone of lexifina/sweden-law, then build
```

The full build takes about 6 minutes on 4 cores with 16 GB RAM. See [REPRODUCE.md](REPRODUCE.md).

## Licence

CC0 1.0 Universal (see `LICENSE`), the same as the upstream kernel. Swedish statutes are not protected by copyright
(upphovsrättslagen (1960:729) 1 kap. 9 §). Source: Sveriges riksdag, via lexifina/sweden-law.
