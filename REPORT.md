# Report: a formal audit of references in the Swedish statute book

8 December 2026. Source: `lexifina/sweden-law` at commit `773972bb09`. It holds the SFS acts in force on 28 October
2026, as consolidated by Regeringskansliet (SFST) and published as Riksdagen open data.

## Summary

- **1,683 references in Swedish acts in force point at law that is no longer in force.** For each one, the Lean 4
  kernel proves from the structure of the statute book that the cited act is repealed, or the cited paragraph "har
  upphävts", or the cited chapter was repealed as a whole.
- **607 of them are in provisions that still read as live law**, spread over 337 acts in force. The other 1,076 are in
  provisions that are spent or historical by nature (a past tax year, a transitional act, a treaty, a right granted
  under the old law). Those are kept, but counted apart.
- **87,797 other references are proved correct**: the cited act, paragraph, stycke or punkt exists and is in force.
- **The reading is right about 97% of the time.** In a fresh random sample of 80 live faults, the fixed rules read the
  reference right in 78 (97.5%, 95% CI 91.3–99.3%). In 69 of the 80 (86.3%, CI 77.0–92.1%), the reference is also stale
  in substance, not only in form. The check was done by an AI assistant reading the source text. No lawyer has
  reviewed it.

| Where the citing provision sits | Faults | Cited act repealed | Cited § or chapter repealed |
|---|---:|---:|---:|
| **Live law** (none of the rules below apply) | **607** | 529 | 78 |
| Past period: names a year or period that is over ("för år 1999", "vid 1990 års taxering", "till utgången av 2020") | 489 | 477 | 12 |
| Temporary or transitional act (ikraftträdande, införande, försöksverksamhet, provisoriska, tillfälliga) | 341 | 330 | 11 |
| Earlier law named on purpose ("tillstånd som har meddelats enligt ...", "med stöd av ...") | 130 | 122 | 8 |
| Treaty (dubbelbeskattningsavtal and other agreements, which cite the laws of their day) | 116 | 116 | 0 |
| **All** | **1,683** | 1,574 | 109 |

The split is made by fixed rules on the citing act's title and the citing text (`tools/classify.py`). Lean does not
prove it. The live list is [`results/faults_live.csv`](results/faults_live.csv). The full list, with a `context`
column, is [`results/faults.csv`](results/faults.csv).

## Ten clear examples in live law

Each was read against the source text, including the repealing act's transitional provisions.

1. **Ransoneringslagen (1978:268) 55 §** says "offentlighets- och sekretesslagen (1980:100)". That is the new law's
   name with the old law's number. Sekretesslagen (1980:100) was replaced by offentlighets- och sekretesslagen
   (2009:400). The paragraph was last amended in 2009 (2009:424), and the number was left as it was.
2. **Lagen (1994:1547) om tullfrihet m.m. 8 and 9 §§** apply "4 kap. 5, 16, 17 och 24–43 §§ tullagen (2016:253)".
   Tullagen 4 kap. was repealed as a whole on 7 November 2024 (2024:753).
3. **Lagen (2015:1016) om resolution 18 kap. 20 § and 19 kap. 16 §** cite aktiebolagslagen 8 kap. 6 §. That § was
   repealed on 1 August 2014 (2014:539), before the resolution act was written.
4. **Järnvägsmarknadslagen (2022:365) 2 kap. 5 §** cites lagen (1996:764) om företagsrekonstruktion. It was replaced
   by lagen (2022:964) on 1 August 2022, two months after the railway act came into force.
5. **Utsökningsbalken 5 kap. 6 §** measures funeral money by the prisbasbelopp "enligt lagen (1962:381) om allmän
   försäkring". That act was replaced by socialförsäkringsbalken in 2011.
6. **Offentlighets- och sekretesslagen (2009:400) 28 kap. 7 a §** gives secrecy in cases about vårdnadsbidrag under
   lagen (2008:307), which was repealed on 1 January 2017.
7. **Lagen (2008:854) om åtgärder för att utreda vissa samhällsfarliga brott 1 §** lists crimes under lagen
   (2003:148) om straff för terroristbrott, lagen (2002:444), lagen (2010:299) and lagen (1990:409) om skydd för
   företagshemligheter. All four have been replaced (by terroristbrottslagen (2022:666) and lagen (2018:558)).
   Lagen (1952:98) 1 § has the same terroristbrott reference.
8. **Skollagen (2010:800) 6 a kap. 8 §** cites "9 kap. 5 § vapenlagen (1996:67)". Vapenlagen (2026:408) replaced it
   on 1 June 2026.
9. **Förordningen (2015:284) med instruktion för Socialstyrelsen 18 §** gives its council "ärenden om tillstånd till
   ingående av äktenskap enligt 15 kap. 1 § äktenskapsbalken". That § was repealed on 1 July 2026 (2026:947), though
   permissions granted before then still count.
10. **Förordningen (1988:972) med instruktion för länsstyrelsen i Norrbottens län** cites 16 repealed acts, among them
    the förvaltningslag (1986:223), allmänna ordningsstadgan (1956:617) and lagen (1976:600) om offentlig anställning.
    It is formally in force but has not been kept up to date.

## Conclusions

**Most stale references come from a replaced act, not from a renumbered paragraph.** 529 of the 607 live faults
(87%) cite a whole act that has been repealed, and in all 529 the act has a named successor. Only 78 cite a repealed
paragraph or chapter of an act that is still in force, and 28 of those are inside the citing act itself.

**References stay stale for a long time.** The median cited act was repealed 18 years ago. 355 of the 529 were
repealed 15 or more years ago, and 78 within the last 5 years. In 132 cases, the citing act has been amended since
the cited act was repealed, and the reference was left as it was.

**Förordningar carry most of them.** 434 of the 607 live faults (71%) are in förordningar or kungörelser, which make
up 58% of the acts in force. A government ordinance is easy to leave in force after its subject has moved on. The
worst cases are old agency instructions and support schemes, such as länsstyrelsen i Norrbottens län (1988:972, 16),
arbetslivsutveckling (1992:1333, 13) and Post- och telestyrelsens finansiering (2003:398, 13).

**The faults are concentrated.** 233 of the 337 citing acts have exactly one live fault. The 20 worst acts hold 141
(23%). On the cited side, konkurrenslagen (1993:20) is cited 45 times, almost all from the 1993 block-exemption
förordningar, which are formally still in force. Next come verksförordningen (1995:1322, 16), förvaltningslagen
(1986:223, 14), skollagen (1985:1100, 14), skattebetalningslagen (1997:483, 11) and the 1973 laws on
arbetslöshetsförsäkring and kontant arbetsmarknadsstöd (10 each).

**The 1980s and 1990s are the worst decades.** Per 1,000 resolved references, acts from the 1980s have 19.7 live
faults and acts from the 1990s 13.2. Acts from the 2010s have 2.5, and acts from the 2020s 2.2. The 2020s are not
clean, though: examples 4, 8 and 9 above are all recent.

**What this means.** The proved faults are not misprints that make a law unreadable. In most of them a reader can
see what was meant, and transitional rules often keep the old act alive for old cases. They are places where the
statute book asks the reader to look up a text that no longer applies. A drafter who updates an act could run this
check first, at no cost.

## How the faults are found and what is proved

1. **Structure.** Every act in force is read into acts, chapters, paragraphs, stycken and punkter, each with its
   status. That gives 5,303 acts, 106,829 paragraphs, and 295,660 stycken and punkter. Lean checks that each catalogue
   bucket lists exactly the acts declared in it.
2. **References.** Fixed rules (regular expressions, no language model) read 144,159 references out of the words. For
   example: "3 kap. 5 § andra stycket", "1–5 §§", "lagen (2011:1244)", "brottsbalken", "inkomstskattelagen", and bare
   act names unambiguously bound to an SFS number elsewhere in the same act. A reference is used only when the
   rules can tell for certain which act it means. That leaves out "i den lagen", "lagen om ..." with no number, EU acts,
   lists of another act's paragraphs, repealing clauses, and any reference in a stycke that speaks of an earlier
   wording ("i dess lydelse före"). "5 § lagen (2011:1244)" counts once, as a reference to the paragraph.
3. **Proof.** For the 87,797 references that resolve, `decide +kernel` proves that the cited act, paragraph, stycke or
   punkt exists and is in force. For the 1,683 faults, `decide +kernel` proves from the structure that the cited thing
   is not in force.

A theorem proves the fault **given the reading**. It does not prove that the rules read the reference right, or that
the source text is right.

### How reliable the reading is

Three random samples of live faults were checked by an AI assistant reading the source text. No lawyer reviewed them.

- **Samples A (100) and B (100)** were used to find and fix mistakes in the rules. The fixes were: repealing and
  commencement clauses ("upphävs", "träder i kraft") are no longer read as references; a punkt list after a § ("3 § 2,
  5 och 7") is no longer read as paragraphs; acts not yet in force are no longer faults; a paragraph that "har
  upphävts" but has a dated version still in force is now read as in force.
- **Sample C (80)** was drawn after those fixes and was not used to tune the rules.
  - **Reading right:** 78 of 80, 97.5% (Wilson 95% CI 91.3–99.3%). Both misses were punkt lists read as paragraphs
    ("15 kap. 3 § 2, 5 §", "6 a § 1, 4, 5 och 7 och 9 §"). The first is now fixed.
  - **Stale in substance:** 69 of 80, 86.3% (CI 77.0–92.1%). The other 9 are right readings in provisions that are
    spent in practice, for example a transitional rule that keeps the old act alive for old cases, or a provision that
    names the earlier law on purpose in a way the rules did not catch.

Applied to the 607 live faults, this means roughly 525 (CI 465–560) are references that are stale in substance.

### Kept apart: not proved

- **Unproved candidates** (`results/candidates.jsonl`, 138). These are references to a paragraph (20) or a stycke or
  punkt (118) that is not in the text. A hand-read sample found that most were misreadings. Typical causes are a list
  of another act's paragraphs, a chain cut in the wrong place, or a list printed across several blocks. They are not
  faults until someone checks them.
- **Broken punkt numbering** (a skipped or doubled number) was tested and dropped. Every hit in the sample was a
  misreading, mostly treaty text with its own numbering.
- **AI-flagged contradictions: none.** The pipeline makes no LLM calls. Any future AI-read finding will go in its own
  file and will never be marked proved.

## Limits

- **The source.** The structure is that of `lexifina/sweden-law`. That source leaves out some paragraphs with dated
  or undated versions, and some acts are missing whole chapters (privatuthyrningslagen (2026:772) has no 2 kap.). A
  reference into such an act is never counted as a dangling-reference fault. The authoritative text is the one
  printed in SFS.
- **Repealed paragraphs that were deleted.** When the consolidated text drops a repealed paragraph without a
  "har upphävts" line, a reference to it shows up as an unproved candidate, not as a proved fault.
- **Status as of 28 October 2026.** Acts adopted but not yet in force are not treated as faults when cited. Changes
  after that date, which may already fix some of these faults, are not included.
- **Transitional rules are not read.** A repealing act often says that the old rules still apply to old cases. The
  context split catches the common wordings, not all of them. Skolförordningen's references to skollagen 9 kap.
  (förskoleklassen, repealed 1 July 2026 but applied until 30 June 2028) are an example that stays in the live list.
- **No reading of meaning.** The definitions layer (`SweLaw/D`, 2,365 definitions across 1,848 unique terms, 258
  defined in multiple statutes) captures where terms are defined, but there is no formal encoding of obligations,
  permissions, or logical contradictions yet.

## Credit

The kernel (`SweLaw/Kernel`), the layer design and the method are adapted from Lexifina's
[lean-romania-law](https://github.com/lexifina/lean-romania-law) and [lean-us-law](https://github.com/lexifina/lean-us-law),
both released under CC0. The Swedish text is Lexifina's [sweden-law](https://github.com/lexifina/sweden-law), built from
Riksdagen open data (Källa: Sveriges riksdag). This port is independent, and Lexifina has not reviewed it.

## Next steps

1. Check the 138 candidates against the official text, and promote the confirmed ones.
2. Read transitional provisions, so that a reference kept alive for old cases is not counted as live.
3. Audit the 258 multi-statute defined terms (`results/defined_terms.csv`) for conflicting definitions across acts.
4. Offer the port to Lexifina's global-law effort.
