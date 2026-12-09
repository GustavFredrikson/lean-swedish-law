# Stated legal basis of förordningar

A check, by fixed rules and with no language model, of the provision that each förordning in force says it is issued
under ("Förordningen är meddelad med stöd av ..."). It was prompted by Ringe and Folkerts' "legal exploits" (October
2026), who used language models to find German ordinances that do not cite the authorisation that art. 80(1)
sentence 3 of the Basic Law requires, which makes the provision void.

**Result, 9 December 2026:** 469 of the 2,498 förordningar in force state their basis. The check flags 18 of them.
After checking against riksdagen.se, **3 förordningar cite a basis that has moved or no longer exists, 1 probably
cites the wrong paragraph, and 1 is an obsolete covid-era act that cites a repealed law.** In all of them a basis very
likely still exists elsewhere. **None of them is shown to be a rule without a legal basis.**

## Why Sweden is different

- **No duty to cite.** The Swedish constitution has no counterpart to art. 80 GG. The sentence is information to the
  reader. Gröna boken (Ds 2014:1, avsnitt 8.2.2) says only that it *should be considered*, and the
  Konstitutionsutskottet has stressed its value (bet. 2012/13:KU10 s. 78). It became common only in the 2010s. Of
  the förordningar in force, 328 of 511 from the 2020s state a basis, 113 of 664 from the 2010s, and 28 of 1,080 from
  1980-2009.
- **What counts is whether a basis exists.** A förordning needs a delegation from riksdagen where it touches matters
  that need law (RF 8 kap. 2-3 §§), and otherwise rests on the government's own power (RF 8 kap. 7 §). Under RF 11
  kap. 14 § and 12 kap. 10 § a court or authority must not apply a provision that conflicts with a higher-ranking
  one. That turns on the existence of a basis, not on what the förordning says about it (see for example HFD 2023 ref.
  2).
- **So a wrong statement is a defect of transparency, not a void rule.** It becomes a legal question only if no other
  basis exists. This check cannot decide that, because it needs reading the whole delegation landscape.

## What the check does

`tools/bemyndigande.py` reads the clause and the "- ..." list items under it, splits each item into the authority
cited (a paragraph of another act) and the scope ("i fråga om 3-5 §§", paragraphs of the förordning itself), and
classes each authority:

| Class | Meaning | Count |
|---|---|---|
| `repealedAct` | the cited act is not in force (proved: also in `results/faults.csv`) | 1 |
| `noDelegation` | the cited paragraph is in force but has no words giving the government power to issue rules ("regeringen" with "föreskrift", "meddela", "bestämm", "besluta") | 9 citations, 5 acts |
| `changedSince` | the cited paragraph still delegates, but got its present wording after the clause got its own: it may have been renumbered underneath | 17 citations, 13 acts |
| `staleScope` | a scope paragraph of the förordning itself has been repealed (cosmetic) | 4 |
| `rfStale` | regeringsformen 8 kap. 13 §, the government's own power before 2011, now about the Riksbank | 0 |

All rows are in [`results/bemyndigande.csv`](results/bemyndigande.csv), counts in
[`results/bemyndigande_summary.json`](results/bemyndigande_summary.json), and the hand-checked verdicts in
[`results/bemyndigande_verified.csv`](results/bemyndigande_verified.csv). Only `repealedAct` is proved by Lean; the
rest are candidates.

## Checked findings

Checked on 9 December 2026 against data.riksdagen.se and rkrattsbaser.gov.se, which are more recent than the source
text (28 October 2026).

1. **Förordning (2025:813) om batterier, 2 §** cites miljöbalken 15 kap. 12, 13, 14, 15, 21, 39 and 40 §§. The whole
   of 15 kap. was replaced by a new chapter on 1 July 2026 (SFS 2026:507, prop. 2025/26:108). Five of the seven now
   give no power at all: 12 § (the municipality's responsibility), 13 § (collection), 21 § (exemptions), 39 §
   (littering) and 40 § (dumping). The förordning has not been amended.
2. **Förordning (2008:834) om producentansvar för batterier, 1 §** cites 15 kap. 13 § miljöbalken for 21 §. Same
   cause: the clause was written in 2025, under the old numbering.
3. **Förordning (2021:808) om nätkoncession, 1 §** says 19 a § rests on 2 kap. 17 a § ellagen. Since 1 July 2026 the
   delegation is in 2 kap. 17 b § (Lag 2026:404) and the rule is 19 e § (SFS 2026:1050, which renumbered it but did
   not update 1 §). Both halves now point at other provisions.
4. **Förordning (2014:21) om geologisk lagring av koldioxid, 1 §** (probable) bases 47 §, which adds content to the
   miljörapport, on 26 kap. 20 § miljöbalken. Since 2019 that paragraph only imposes the duty to report; the power to
   prescribe content is in 26 kap. 20 b §. The clause was reissued in 2026 (SFS 2026:691) and still says 20 §.
5. **Förordning (2021:1200) om tillfällig nedsättning av banavgifter**, 3 §, cites järnvägslagen (2004:519), repealed 1
   June 2022. The act covers fees for 2020-2021 and was never repealed: obsolete rather than in use.

Most other environmental förordningar that cite 15 kap. were updated in 2026 (e.g. SFS 2026:690, 2026:691,
2026:1462), which is why the batteries förordningar stand out.

For 1-3, a corresponding delegation exists in the new provisions, so the rules very likely still have a basis. The
question a lawyer would ask is whether rules issued under a delegation survive when the delegating paragraph is
replaced by an equivalent one. This check does not answer it.

## Limits

- Only förordningar that state a basis are checked; three quarters of those in force do not.
- `noDelegation` is a word test. It flags hand-over laws (e.g. 2016:989, not an error) and would miss a paragraph that
  delegates in other words.
- `changedSince` finds amended delegations, most of which are still correct. Of the 17, none other than 2025:813
  looked wrong on reading.
- A renumbering where the new paragraph happens to delegate something else passes as `ok` unless it is caught by
  `changedSince`.
- References to renumbered paragraphs elsewhere in a förordning's text (not in the clause) are not checked here.

## Reproduce

```sh
tools/run_all.sh ../sweden-law     # or, after sfs_parse.py and sfs_refs.py:
python3 tools/bemyndigande.py ../sweden-law
```
