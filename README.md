# lean-swedish-law

The Swedish statute book (Svensk författningssamling, SFS) as Lean 4 code, so that a proof checker can verify what
the statutes say about each other.

The first use is a check that every cross-reference in Swedish law still points at law in force. It finds **924
references to repealed or expired law in acts that are in force**, and proves each one. **305** of them are in
provisions that still read as live law. These are reference anomalies, not proven legal contradictions. One example: lagen (2015:1016) om resolution cites aktiebolagslagen 8 kap. 6 §, which was
repealed a year before the resolution act was written.

A second check looks for faults with real effects: references left behind when the provision they cite was renumbered or
repealed. See [EFFECTS.md](EFFECTS.md).

Read [REPORT.md](REPORT.md) for the findings, hand-checked examples, what they mean, and how reliable they are, or browse
the interactive [Web Explorer](https://gustavfredrikson.se/lean-swedish-law/) (verified findings, faults, blast radius,
and statutory definitions). The [3D graph](https://gustavfredrikson.se/lean-swedish-law/graph/) shows every act in
force as a point and every proved reference between two acts as a link, with the references to repealed law in red:
search an act, click it for what it cites and what cites it, focus its neighbourhood, or find the shortest chain of
citations between two acts.

**Status: pilot release, 8 December 2026.** Text as in force on 28 October 2026. No lawyer has reviewed the results.

## Why Lean?

A Lean theorem is checked by a small trusted kernel, not by the script that wrote it. Here, the Python tools read the
statute book and write Lean files. Lean then checks every claim again from the structure: that a cited paragraph
exists and is in force, or that it has been repealed. If the tools get the structure wrong, the build fails. That has
already caught a real source error (one paragraph printed twice).

## Proved vs. not proved

These are kept strictly apart:

- **Proved faults** ([`results/faults.csv`](results/faults.csv)). Given the reference as fixed rules read it, the Lean
  kernel proves that the cited act, paragraph or chapter is not in force. The theorem does not prove that the rules
  read the words right. In a fresh random sample of 50 live faults, they read it right in all 50.
- **Unproved candidates** ([`results/candidates.jsonl`](results/candidates.jsonl)). References to a paragraph, stycke
  or punkt that is not in the text. Most are misreadings. They are not faults until a person checks them.
- **AI-read, unproved** ([`results/ai_read/verdicts_ai_read_unproved.csv`](results/ai_read/verdicts_ai_read_unproved.csv)).
  Language models read each proved fault and guessed whether it matters. This is a separate file. No row in it is
  proved, and every row says `ai-read, not proved`. The Lean pipeline makes no calls to a language model. See
  [AI_READ_UNPROVED.md](AI_READ_UNPROVED.md).

## What is in it

| Layer | Where | What Lean checks |
|---|---|---|
| Kernel | `SweLaw/Kernel` (handwritten) | Definitions of act, paragraph (§), stycke, punkt, reference and fault, with soundness lemmas |
| Structure | `SweLaw/S` (generated) | All 11,437 SFS acts in the source, in force and repealed. For the 4,732 acts in force, every paragraph with its stycken and punkter and its status. Each catalogue bucket lists exactly the acts declared in it |
| References | `SweLaw/R` (generated) | 85,415 cross-references ("3 kap. 5 § andra stycket", "lagen (2011:1244)", "brottsbalken", "inkomstskattelagen"), each proved to point at something that exists and is in force |
| Faults | `SweLaw/F` (generated) | 924 references to law that is no longer in force, each proved from the structure |
| Definitions | `SweLaw/D` (generated) | 2,296 statutory definitions ("Med X avses i denna lag ...", "I denna lag avses med: ..."), covering 1,809 unique terms (244 defined across multiple acts), each proved to sit on an in-force stycke |
| Rules | `SweLaw/Rules` (handwritten) | Handwritten formalizations linked to kernel-verified `Loc` coordinates: [Inkomstskattelagen (1999:1229)](SweLaw/Rules/Inkomstskattelagen.lean) (`63:3`, `65:5`, `67:6–8`, proving two negative *jobbskatteavdrag* kinks at `8.08 × PBB` and `5.24 × PBB` — confirmed by *Finansdepartementet* on 9 Dec 2026) and [Semesterlagen (1977:480)](SweLaw/Rules/Semesterlagen.lean) (`4 §`, `7 §`, `12 §`, `18 §`, `21 §`). The theorems prove properties of the hand-written encoding; whether it matches the statute is checked by reading, not by Lean |
| Time | `SweLaw/Time` (generated) | Temporal lifespans (`validFrom`, `validUntil`, `repealedBy`) for all 11,437 SFS acts (`Date`, `inForceAt`, `TransitionalRule`), proved date-ordered via `decide +kernel` with historical handover theorems |

`lake build` checks it all: Lean 4.35, core library only, no `sorry`, no `native_decide`, and no axioms beyond
Lean's standard ones.

## Results

| File | Holds |
|---|---|
| [`results/faults_live.csv`](results/faults_live.csv) | the 305 proved faults in provisions that still read as live law |
| [`results/faults.csv`](results/faults.csv) (and `.jsonl`) | all 924 proved faults, with the quoted words, the cited act, a link to the source, and a `context` column (live, redirected, past period, temporary act, earlier law, treaty) and a `checks` column |
| [`results/by_cited_act.csv`](results/by_cited_act.csv) | repealed acts still cited, by number of faults |
| [`results/by_citing_act.csv`](results/by_citing_act.csv) | acts in force that cite repealed law, by number of faults |
| [`results/definitions.csv`](results/definitions.csv) | 2,296 statutory definitions extracted by fixed rules, with quoted text, scope, and Lean module |
| [`results/defined_terms.csv`](results/defined_terms.csv) | 1,809 unique defined terms ranked by how many distinct statutes define them (244 defined in 2+ acts) |
| [`results/redirects.csv`](results/redirects.csv) | general redirect rules found in the text, and the replaced acts they cover |
| [`data/time_limits.csv`](data/time_limits.csv) | the "tidsbestämd" end date of each act in force, from Riksdagen open data (fetched 8 December 2026) |
| [`results/candidates.jsonl`](results/candidates.jsonl) | unproved candidates |
| [`results/summary.json`](results/summary.json) | all counts |
| [`results/bemyndigande.csv`](results/bemyndigande.csv) | förordningar whose stated legal basis ("meddelad med stöd av ...") points at a repealed act, a paragraph that gives no power to issue rules, or one changed since; hand-checked verdicts in [`results/bemyndigande_verified.csv`](results/bemyndigande_verified.csv), write-up in [BEMYNDIGANDE.md](BEMYNDIGANDE.md) |
| [`results/ai_read/verdicts_ai_read_unproved.csv`](results/ai_read/verdicts_ai_read_unproved.csv) | AI-read, unproved verdict for 921 of the 924 faults (the 3 found since have none yet): real defect, redirected, legacy but harmless, parser false positive or unverifiable, with a quoted evidence snippet; method and spot check in [AI_READ_UNPROVED.md](AI_READ_UNPROVED.md) |
| [`results/constitutional_audit.csv`](results/constitutional_audit.csv) | complementary constitutional checks across all 2,611 förordningar/kungörelser in force: `RF 8:7` leakage of criminal penalties (`2019:383 12:1-4`), direct prison sentences (`1956:413`, `1958:272`), orphaned förordningar without a stated basis (21 acts), and `RF 8:10` sub-delegation; write-up in [CONSTITUTIONAL_AUDIT.md](CONSTITUTIONAL_AUDIT.md) |

Each row in `faults.csv` names the Lean module that proves it (`lean_module`) and links to the source paragraph.

## Akoma Ntoso export

`tools/export_akn.py` writes each of the 4,732 acts in force as an [Akoma Ntoso 3.0](https://docs.oasis-open.org/legaldocml/akn-core/v1.0/)
XML file: act > chapter > section (§) > paragraph (stycke) > point (punkt), with eIds such as
`chp_3__sec_5a__para_2__point_4` and FRBR metadata (SFS number, issue date, entry into force, text as on
28 October 2026). The cross-references that the rules read become `<ref href>` to the target's eId, at the place
where the rules read them (138,855 of 139,084; the rest are merged or not placed, see the report); one to another act uses that act's FRBR work URI and
`#eId`. All 924 proved faults are marked: each has a `<noteRef>` to a `<note>` that gives the fault id, its context
and the Lean module that proves it, after its `<ref class="repealed-target">` (or at the end of its stycke if its
words were not placed; none in this run). The exporter exits with an error if a published fault is not marked or an
act in force is not exported. It also reads back every stycke from the XML it wrote and exits with an error if the
words differ from the source (all 205,464 match). Each file also has the source's headings (chapter titles as
`<heading>`, the others as `<hcontainer name="crossheading">`), the transitional provisions (`<transitional>`, plain
text), the annexes (`<attachments>`) and the act's history from the amendment register (`<lifecycle>`).

Six sample acts are in [`data/akn-sample/`](data/akn-sample/). CI exports every act, checks each file against the
official OASIS XSD (vendored in [`schemas/akn30/`](schemas/akn30/), with its source and licence), and keeps the full
set as the workflow artifact `akn-sfs-<source commit>`. To run it yourself:

```sh
tools/run_all.sh ../sweden-law                        # or only tools/sfs_parse.py and tools/sfs_refs.py
python3 -I tools/export_akn.py ../sweden-law build/akn
pip install --require-hashes -r tools/requirements-akn.txt   # lxml, for the validator
python3 -I tools/validate_akn.py build/akn
```

**Identifiers are local and unofficial.** Sweden has no official Akoma Ntoso naming, so the URIs are made here
(scheme `lsl-local-1`, declared in each file as `<lsl:naming scheme="lsl-local-1" official="false">`): the work is
`/akn/se/act/<issue date>/<SFS number with "-">`, e.g. `/akn/se/act/1977-06-09/1977-480`. Each work also names the
official identifiers that exist: `FRBRalias name="SFS"` (the SFS number) and `name="officialSource"` (the source URL).
`work_uris.csv`, written with the export, lists every work URI the files use. If an official scheme comes,
`tools/remap_akn.py <export> <map.csv> <out>` rewrites every href and FRBR URI from a map of old to new work URIs;
eIds do not change.

The export is a format conversion of what the parser reads. It is not an official text, the Lean kernel does not
check it, and the references in transitional provisions and annexes are not linked. See [REPORT.md](REPORT.md#akoma-ntoso-export)
for the counts and limits.

## VLRS

[`vlrs/`](vlrs/README.md) gives the proved faults as rows of [VLRS](https://github.com/checkablelaw/vlrs), a draft
standard for dated, checkable references in law. Each row adds the day the citing text took its words and the day
the cited act or unit ended, read from the amendment register at rkrattsbaser.gov.se, so a fault says whether the
reference broke after it was written or was dead from the start. The rows are checkable by schema with
[Checkable CLI](https://github.com/checkablelaw/checkable-cli): `check law vlrs`. They claim no conformance level:
VLRS has no annex for Sweden yet.

These rows come from an outside contributor (Mischa Sigtermans, PR #25). They use register dates only, nobody here has
reviewed them, and they are separate from the kernel-proved results: they live in `vlrs/` only.

## Build

You need Lean 4.35.0 (installed by `elan` from `lean-toolchain`) and Python 3.10 or later.

```sh
lake build                      # check the committed Lean files (about 6 minutes on 4 cores)
tools/run_all.sh ../sweden-law  # regenerate everything from a clone of lexifina/sweden-law, then build
python3 tools/impact.py 2010:800 9  # blast-radius check: what cites skollagen 9 kap.?
python3 tools/as_of.py 2026-05-31 1996:67  # point-in-time validity check
```

GitHub Actions runs the same `lake build` on every push, and fails if `sorry`, `admit`, `native_decide` or a new
`axiom` appears. See [REPRODUCE.md](REPRODUCE.md) for the full steps.

## Credit

This is an independent port of the kernel and method of [lexifina/lean-romania-law](https://github.com/lexifina/lean-romania-law)
and [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law), both released under CC0 by Lexifina. The Swedish
text comes from Lexifina's [lexifina/sweden-law](https://github.com/lexifina/sweden-law), built from Riksdagen's open
data. Lexifina has not reviewed or endorsed this work.

## Disclaimer

This is an independent research project. It is not legal advice, and no lawyer has reviewed it. The findings are
reference anomalies and transparency defects found by fixed rules: they do not show that any rule is void or
unenforceable, or that any authority has acted wrongly. The authoritative text of Swedish law is the one printed in
SFS. Corrections are welcome as issues or pull requests.

## Licence

CC0 1.0 Universal (see `LICENSE`), the same as the upstream kernel. Swedish statutes are not protected by copyright
(upphovsrättslagen (1960:729) 1 kap. 9 §). Source: Sveriges riksdag, via lexifina/sweden-law.

Exception: the Akoma Ntoso schema files in `schemas/akn30/` are OASIS (and W3C, `xml.xsd`) licensed, not CC0. See
[`schemas/akn30/README.md`](schemas/akn30/README.md).
