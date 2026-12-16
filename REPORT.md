# Report: a formal audit of references in the Swedish statute book

8 December 2026. Source: `lexifina/sweden-law` at commit `773972bb09`. It holds the SFS acts in force on 28 October
2026, as consolidated by Regeringskansliet (SFST) and published as Riksdagen open data. The "tidsbestämd" end dates of
time-limited acts come from Riksdagen's dokumentstatus records, fetched on 8 December 2026
([`data/time_limits.csv`](data/time_limits.csv)).

## Summary

- **924 references in Swedish acts in force point at law that is no longer in force.** For each one, the Lean 4
  kernel proves from the structure of the statute book that the cited act is repealed or has expired, or the cited
  paragraph "har upphävts", or the cited chapter was repealed as a whole.
- **305 of them are in provisions that still read as live law**, spread over 213 acts in force. The other 619 are in
  provisions that are spent or historical by nature, or covered by a general redirect rule. Those are kept, but
  counted apart.
- **85,415 other references are proved correct**: the cited act, paragraph, stycke or punkt exists and is in force.
- **These are reference anomalies, not proven legal contradictions.** The rules read the reference right in all 50
  of a fresh random sample of live faults (95% CI 92.9–100%). But only about half of them (25 of 50, CI 37–63%) are
  defects that a drafter should fix. The rest are legacy references: they name old law on purpose, for old cases, old
  loans or a spent support scheme. The check was done by an AI assistant reading the source text. No lawyer has
  reviewed it.

| Where the citing provision sits | Faults | Cited act repealed or expired | Cited § or chapter repealed |
|---|---:|---:|---:|
| **Live law** (none of the rules below apply) | **305** | 239 | 66 |
| Redirected: a general rule makes references to the old act read as references to its successor | 20 | 20 | 0 |
| Past period: names a year or period that is over ("för år 1999", "vid 1990 års taxering", "till utgången av 2020") | 285 | 274 | 11 |
| Temporary or transitional act (ikraftträdande, införande, försöksverksamhet, provisoriska, tillfälliga) | 78 | 73 | 5 |
| Earlier law named on purpose ("tillstånd som har meddelats enligt ...", "med stöd av ...") | 120 | 113 | 7 |
| Treaty (dubbelbeskattningsavtal and other agreements, which cite the laws of their day) | 116 | 116 | 0 |
| **All** | **924** | 835 | 89 |

The split is made by fixed rules on the citing act's title and text and on the redirect rules found in the statute
book (`tools/classify.py`, `tools/redirects.py`). Lean does not prove it. The live list is
[`results/faults_live.csv`](results/faults_live.csv). The full list, with `context` and `checks` columns, is
[`results/faults.csv`](results/faults.csv).

**Faults with effects** are in [EFFECTS.md](EFFECTS.md): references that were not updated when the provision they
cite was renumbered or repealed in 2023–2026. Three are verified, among them a straffbud that since 1 July 2026 no longer
covers the conditions it was written to cover (lagen (1966:314) om kontinentalsockeln 11 §), and preventive secret
coercive measures that cite the repealed vapenlagen (1996:67).

Two parser fixes add 5 live faults since the first numbers of this release (919 / 300): dated-version markers of the
form "/Upphör att gälla U:... genom lag (...)./" (3), and a § reference followed straight by the name of its act, as
in "5 § lagen (1975:417)" (2). Sample D below was drawn from the 300.

### What changed since v0.1.0

v0.1.0 reported 1,642 faults, 589 of them live. Two errors made those numbers too high. An outside check of the
ten examples, read against Riksdagen's own records, found both.

- **Expired acts were counted as in force.** 571 of the 5,303 acts that the source lists as in force are
  time-limited ("tidsbestämd") to a day that has passed. 453 of them are förordningar, and the median end date is
  1 October 2001. They are no longer law, but the source has no field for that. Their references are now left out,
  and a reference *to* one of them now counts as a reference to law that has ended. That leaves 4,732 acts in force.
  Two of the ten v0.1.0 examples came from such acts: lag (2008:854), which ended on 1 January 2015, and the
  Norrbotten county instruction (1988:972), which ended on 1 July 1991.
- **Redirect rules were not read.** Many replacing acts say that references to the old act shall be read as
  references to the new one. For example, lagen (2010:111) om införande av socialförsäkringsbalken 1 kap. 7 § and
  2 kap. 4 § do this, and so do offentlighets- och sekretesslagen's övergångsbestämmelser, punkt 2. The rules now
  find 147 such provisions, which cover 144 replaced acts, and mark the faults they cover as "redirected".

## Examples, checked against the text

Each example was read against the source text, including the repealing act's transitional provisions.

### Reference defects

1. **Lagen (2015:1016) om resolution 18 kap. 20 § and 19 kap. 16 §** require Riksgäldskontoret to set the board's
   rules of procedure "i enlighet med 8 kap. 6 § aktiebolagslagen (2005:551)". That § was repealed on 1 August 2014
   (2014:539), before the resolution act was written. *Stale when written.*
2. **Lagen (1994:1547) om tullfrihet m.m. 8 and 9 §§** apply "4 kap. 5, 16, 17 och 24–43 §§ tullagen (2016:253)".
   Tullagen 4 kap. was repealed as a whole on 7 November 2024 (2024:753), when the customs powers moved to
   tullbefogenhetslagen (2024:710).
3. **Skollagen (2010:800) 6 a kap. 8 §** cites "9 kap. 5 § vapenlagen (1996:67)". Vapenlagen (2026:408) replaced it
   on 1 June 2026, and the matching rule in 5 kap. 23 § was updated to "18 kap. 12 § vapenlagen (2026:408)".
   *Inconsistent update.*
4. **Lagen (1996:810) om registrering av riksdagsledamöters åtaganden och ekonomiska intressen 16 §** applies the
   rules on correction and damages "i personuppgiftslagen (1998:204)". That act was repealed on 25 May 2018, and the
   same act cites its successor, lagen (2018:218), elsewhere. *Inconsistent update.*
5. **Lagen (2005:807) om ersättning för viss mervärdesskatt för kommuner, regioner, kommunalförbund och
   samordningsförbund 17 §** refers to "mervärdesskattelagen (1994:200)". It was replaced by mervärdesskattelagen
   (2023:200) on 1 July 2023, which the same act cites elsewhere. *Inconsistent update.*
6. **Miljötillsynsförordningen (2011:13) 3 kap. 5 §** cites "3 § 2 förordningen (2018:1939) om invasiva främmande
   arter". That förordning was replaced on 15 May 2026 (2026:311), which the same förordning cites elsewhere.
   *Inconsistent update.*
7. **Ransoneringslagen (1978:268) 55 §** says "offentlighets- och sekretesslagen (1980:100)". That is the new law's
   name with the old law's number. Sekretesslagen (1980:100) was replaced by offentlighets- och sekretesslagen
   (2009:400), and the paragraph was last amended in 2009 (2009:424). The outside check found the same wording in the
   printed SFS 2009:424. OSL's redirect rule limits the legal effect, so this one is counted as "redirected", not
   live. *Name and number mismatch.*

### Legacy references: stale in form, meaning kept

8. **Järnvägsmarknadslagen (2022:365) 2 kap. 5 §** cites lagen (1996:764) om företagsrekonstruktion, replaced by
   lagen (2022:964) on 1 August 2022. The old act still applies to reconstructions begun before then, so the
   reference works for old cases but misses new ones.
9. **Utsökningsbalken 5 kap. 6 §** measures funeral money by the prisbasbelopp "enligt lagen (1962:381) om allmän
   försäkring". Lagen (2010:111) 2 kap. 4 § makes that mean prisbasbelopp under socialförsäkringsbalken. *Redirected.*
10. **Offentlighets- och sekretesslagen (2009:400) 28 kap. 7 a §** gives secrecy in cases about vårdnadsbidrag under
    lagen (2008:307), which has been repealed. Secrecy can still matter for old cases. The outside check also reports
    that SFS 2015:757 gives an earlier repeal date than Riksdagen's register. That is not verified here.
11. **Förordningen (2015:284) med instruktion för Socialstyrelsen 18 §** gives its council "ärenden om tillstånd till
    ingående av äktenskap enligt 15 kap. 1 § äktenskapsbalken". That § was repealed on 1 July 2026 (2026:947), but
    transitional rules keep some applications and earlier permissions alive.

## Mechanical checks

Each fault carries tags in the `checks` column. They come from fixed rules and are not proved.

| Check | Rule | Live | All |
|---|---|---:|---:|
| `invalid_at_enactment` | the citing paragraph got its present wording after the cited act, § or chapter ended | 70 | 131 |
| `inconsistent_update` | the citing act cites the repealed act here, and its successor elsewhere | 21 | 84 |
| `name_id_mismatch` | the name before the SFS number is the successor's name, not the cited act's | 0 | 1 |

These tags point at likely defects, but they don't prove them. A förordning from 2026 that lists the covid support
schemes of 2020–2021 is "stale when written" on purpose (förordningen (2026:162) 11 kap. 8 §).

The other categories in the outside check's list are handled like this:
- *Reference to a repealed act or section*: the `result` column.
- *Redirected by transitional law*: the "redirected" context.
- *Historical applicability*: the "earlier law" context, which is partial.
- *Expired source act*: excluded.
- *Incorrect source metadata*: not detected.

## Conclusions

**These are anomalies to check, not errors to count.** Half of the live faults in the sample are real defects. The
other half name old law on purpose, so the same mechanical result covers both. A reader has to look at each one.
Treat the 305 as a worklist, with roughly 150 (CI 110–190) defects in it.

**Most stale references come from a replaced act.** 239 of the 305 live faults (78%) cite a whole act that has been
repealed or has expired. In 219 of them the act has a named successor. Only 66 cite a repealed paragraph or chapter
of an act that is still in force, and 27 of those are inside the citing act itself.

**References stay stale for a long time.** The median cited act ended 14 years ago. 107 of the 239 ended 15 or more
years ago, and 67 within the last 5 years. In 70 live cases the citing paragraph was reworded after the cited law
ended, and the reference was carried along.

**Förordningar carry most of them.** 211 of the 305 live faults (69%) are in förordningar or kungörelser, which make
up 61% of the acts in force.

**The faults are spread thin.** 168 of the 213 citing acts have exactly one live fault, and the 20 worst acts hold
85 (28%). The repealed or expired acts cited most often are skattebetalningslagen (1997:483, 11), vattenlagen
(1983:291, 9), taxeringslagen (1956:623, 8), personuppgiftslagen (1998:204, 6), lagen om ny anmälan om avstämning av
stöd vid korttidsarbete (2021:937, 6; time-limited, expired 1 January 2023) and mervärdesskattelagen (1994:200,
5). Other acts make 9 live references to repealed paragraphs of skollagen (2010:800).

**Acts from the 1970s and 1980s are the worst.** Per 1,000 resolved references, acts from the 1980s have 8.3 live
faults and acts from the 1970s 6.3. Acts from the 2010s have 1.7, and acts from the 2020s 2.8. The 2020s figure is
higher than the 2010s because recent replacements, like vapenlagen and mervärdesskattelagen, have not yet been
followed up everywhere.

**Expiry matters as much as repeal.** One act in nine that the source calls "in force" has in fact ended. Any
analysis of Swedish law built on consolidated texts alone will count those acts as law.

## How the faults are found and what is proved

1. **Structure.** Every act in force is read into acts, chapters, paragraphs, stycken and punkter, each with its
   status. That gives 4,732 acts, 102,279 paragraphs, and 282,147 stycken and punkter. Lean checks that each catalogue
   bucket lists exactly the acts declared in it.
2. **References.** Fixed rules (regular expressions, no language model) read 139,084 references out of the words. For
   example: "3 kap. 5 § andra stycket", "1–5 §§", "lagen (2011:1244)", "brottsbalken". A reference is used only when the
   rules can tell for certain which act it means. That leaves out "i den lagen", "lagen om ..." with no number, EU acts,
   lists of another act's paragraphs, repealing clauses, and any reference in a stycke that speaks of an earlier
   wording ("i dess lydelse före"). "5 § lagen (2011:1244)" counts once, as a reference to the paragraph.
3. **Proof.** For the 85,415 references that resolve, `decide +kernel` proves that the cited act, paragraph, stycke or
   punkt exists and is in force. For the 924 faults, `decide +kernel` proves from the structure that the cited thing
   is not in force.

A theorem proves the fault **given the reading and the source's statuses**. It does not prove that the rules read
the reference right, that the source text and dates are right, or that the reference matters legally.

### How reliable the reading is

Random samples of live faults were checked by an AI assistant reading the source text. No lawyer reviewed them.

- **Samples A, B and C (v0.1.0)** were used to find and fix mistakes in the rules. They did not catch the expired
  acts, because the text of an expired act looks like the text of an act in force.
- **Sample D (50, drawn from the 300 live faults of v0.2.1; later parser fixes moved the count to 305)**:
  - **Reading right:** 50 of 50 (Wilson 95% CI 92.9–100%).
  - **Defect:** 25 of 50 (CI 36.6–63.4%). The reference points at ended law in a provision that is still meant to
    apply, for example jäv under förvaltningslagen (1986:223) in a rule last changed in 2015, or rules on läkarintyg
    that point to a 2007 förordning replaced in 2012.
  - **Legacy:** 25 of 50. The provision names the old law on purpose, for loans granted, support decided or claims
    made under it, or it belongs to a spent scheme that was never formally repealed.

### Kept apart: not proved

- **Unproved candidates** (`results/candidates.jsonl`, 112). These are references to a paragraph (15) or a stycke or
  punkt (97) that is not in the text. A hand-read sample found that most were misreadings. They are not faults until
  someone checks them.
- **AI-flagged contradictions: none.** The pipeline makes no LLM calls. Any future AI-read finding will go in its own
  file and will never be marked proved.

## Terms with several meanings

A word does not have to mean the same thing in every act, and here it does not. The definitions layer
(`SweLaw/D`) holds 2,296 definitions of 1,809 terms; 244 terms are defined in more than one act, by 714
definitions. `tools/terms_several_meanings.py` lists each of them with its act, its place and its scope words
("i denna lag", "i denna förordning", "i denna balk", "i detta kapitel", "i denna paragraf") in
`results/terms_several_meanings.csv` (short view: `results/terms_several_meanings.md`). Each definition is kept
apart from the others: `företag` in 1998:1620 and `företag` in 33 a kap. of skatteförfarandelagen are two `Def`s
with two scopes, not one meaning. The column `in_definition_conflicts` marks the 127 terms of
[`results/definition_conflicts.md`](results/definition_conflicts.md) (from `tools/audit_def_conflicts.py`), whose
defining acts cite each other: there a reader moving between the acts meets both meanings.

**Proved** (`SweLaw/Scope`, `decide +kernel`): for 710 of the 714 definitions, the scope object that the words name
covers the place of the definition. 664 act scopes: the scope is the act the definition sits in. 41 chapter scopes
("i detta kapitel"): the definition sits in a paragraph "K:N" of that act, and the scope is chapter K of that act.
5 paragraph scopes: the scope is that paragraph. `ScopeObj.checkAll_sound` states what the check gives.

**Not proved** (`results/terms_scope_not_proved.csv`, 4, with the reason): scope words that go on past the act or
paragraph ("i denna lag, om inte annat anges, ...", "i denna paragraf och 20 § ..."). Those need legal reading.
The proof says where a scope applies; it does not say whether two definitions of a term differ in substance, nor
does it read narrower rules inside a definition ("1. i 8 a, 8 b och 25 b kap., ...").

## Limits

- **The source.** The structure is that of `lexifina/sweden-law`. That source leaves out some paragraphs with dated
  or undated versions, and some acts are missing whole chapters. A reference into such an act is never counted as a
  dangling-reference fault. The authoritative text is the one printed in SFS.
- **Dates.** Repeal dates come from the source's register data and end dates from Riksdagen. Neither is checked
  against the printed SFS. The outside check found one case where the two may differ (2008:307).
- **Status as of 28 October 2026.** Acts adopted but not yet in force are not treated as faults when cited. Changes
  after that date, which may already fix some of these faults, are not included.
- **Transitional rules are read only in part.** General redirect rules are found. Rules that keep the old act for
  old cases are not, which is why half of the live list is legacy. Skolförordningen's references to skollagen 9 kap.
  (förskoleklassen, repealed 1 July 2026 but applied until 30 June 2028) are an example that stays in the live list.
- **Little reading of meaning.** The definitions layer (`SweLaw/D`) captures where terms are defined. The hand-written
  Rules layer (`SweLaw/Rules`) encodes some rules of two statutes (inkomstskattelagen, semesterlagen), but Lean only checks the encoding, not that it matches
  the statute. There is no general encoding of obligations, permissions, or logical contradictions.

## Akoma Ntoso export

`tools/export_akn.py` converts the structure and references above into Akoma Ntoso 3.0 XML, one file per act in
force. `tools/validate_akn.py` checks the files against the official OASIS schema (`schemas/akn30/`) and checks that
every eId is unique and every link to an eId lands on one. Counts for source commit `773972bb09` (CI writes them to
`export_summary.json` in the artifact):

| | Count |
|---|---|
| Acts exported (all acts in force) | 4,732 |
| Files that pass the XSD and the link checks | 4,732 of 4,732 |
| References read by the rules (`build/refs.jsonl`) | 139,084 |
| ... written as `<ref>` in the text, where the rules read them | 138,855 |
| ... of which cut at a block boundary (words printed across lines of a table) | 12 |
| ... merged with a reading of the same words and target | 226 |
| ... not placed (their words cross those of another reading) | 3 |
| `<ref>` that resolve to something in force | 133,711 |
| ... of which the act is certain | 86,704 |
| ... of which the rules were not sure which act is meant (`class="uncertain-scope"`, not in `SweLaw/R`) | 47,007 |
| Proved faults marked (`<noteRef>` to a note) | 924 of 924 in `results/faults.jsonl`: all 924 after a `<ref class="repealed-target">` (954 such `<ref>`), 0 at the end of the stycke |
| Other references to law not in force (`repealed-target-unproved`: earlier wording, or not certain) | 966 |
| References whose target was not found (`unresolved-target`; href to the nearest place that exists) | 3,217 |
| References to acts not yet in force (`future-target`) | 7 |
| Links to an eId in another act, checked | 29,019 |
| Stycken read back from the XML and compared with the source (whitespace left out) | 205,464, 0 differ |
| Chapter titles (`<heading>`) / other headings (`<hcontainer name="crossheading">`) | 3,942 / 59,606 |
| Headings not exported (not followed by the start of a § or stycke) | 917 |
| Acts with transitional provisions / `<transitional>` groups / their blocks | 2,028 / 7,737 / 78,432 |
| Annexes (`bilaga*.md`, as `<attachments>`) | 6 |
| Amending acts in `<lifecycle>` (`<passiveRef>`) / dated amendment events | 29,934 / 26,639 |
| ... register rows without an entry-into-force date (listed, no event) / taking effect after 28 October 2026 (left out) | 3,295 / 437 |

The fault count is computed from the references with the rule of `tools/gen_lean.py`, and the exporter stops if it
differs from `results/faults.jsonl`. A fault whose words are not placed as a `<ref>` (not found, or merged with another
reading) gets its `<noteRef>` at the end of its stycke, with `class="repealed-target-not-inline"`. After the run the
exporter exits with an error if the faults marked differ from the faults published, or the acts exported from the acts
in force. CI runs the full export, so both checks run on every push.

Limits:

- **A conversion, not a proof.** The Lean kernel checks the faults, not the XML. The XSD checks the form of each
  file, not whether the parser read the act right. The structure is that of `tools/sfs_parse.py`, with its limits
  (see above).
- **Read from the source files, not the parser:** headings, transitional provisions (`overgang.md`), annexes
  (`bilaga*.md`) and the history (`data/amendments.csv`). A chapter title ("## 3 kap. Title") is the chapter's
  `<heading>`; every other heading is an `<hcontainer name="crossheading">` before the chapter, § or stycke it is
  printed above (eIds `hcontainer_N`, `chp_3__hcontainer_N`, `chp_3__sec_5__hcontainer_N`; no earlier eId changed).
  917 headings are not exported: the block after them is not the start of a § or stycke (mostly a punkt the parser
  joined to the stycke before). Transitional provisions are one `<transitional>` per amending act ("1985:86"), each
  block a `<paragraph>` of plain text: the rules do not read references there, so they have no `<ref>`. Annex text
  that the source prints inside a paragraph file ("## Bilaga 1" after the last §) stays in that § as the parser reads
  it; only the 6 `bilaga*.md` files are `<attachments>`. `<lifecycle>` has the act's issue and each amendment in the
  register that took effect by 28 October 2026, with a `<passiveRef>` to the amending act; it says which act changed
  the text and when, not what each change was.
- **Left out:** versions other than the text as on 28 October 2026. A section or chapter that har upphävts is kept with
  `status="removed"`; a removed chapter with no sections left gets `<heading>har upphävts</heading>`.
- **Text check.** The exporter reads each stycke back from the XML it wrote (the `<num>` of each punkt and the words of
  each `<p>`) and stops if it differs from the parsed stycke, whitespace left out. This ties the words of the XML to
  the source; it does not check the parser.
- **Local identifiers.** Sweden has no official Akoma Ntoso naming, so the identifiers cannot be official. They are
  declared instead (see "Identifiers" below).

### Identifiers

The naming scheme is `lsl-local-1`. It is built in one block of `tools/export_akn.py` (`NAMING`, `work_uri_of`,
`expression_uri_of`, `manifestation_uri_of`, `AUTHORS`), and each file says so in
`<proprietary><lsl:naming scheme="lsl-local-1" official="false"/>`.

| Level | URI | `FRBRauthor` |
|---|---|---|
| Work | `/akn/se/act/<issue date>/<number>`; the number is the SFS number with `-` for `:` and spaces (`1977:480` -> `/akn/se/act/1977-06-09/1977-480`); the year alone if there is no issue date | `#sfs`: the series, Svensk författningssamling |
| Expression | `<work>/swe@2026-10-28` (the consolidated text as the source runs to it) | `#rkrattsbaser`: the database the consolidated text comes from |
| Manifestation | `<expression>.akn` | `#lean-swedish-law`: this exporter |

`FRBRauthor` names the series and the database, not the body that enacted the act (riksdagen or the government);
that is a local choice too. The identifiers that are official are kept beside the local ones, on the Work:
`FRBRnumber` and `FRBRalias name="SFS"` hold the SFS number, and `FRBRalias name="officialSource"` the source URL
from `laws.csv` (data.riksdagen.se for 4,727 of the acts exported, rkrattsbaser.gov.se for the rest).

`work_uris.csv` (written with the export, and in `data/akn-sample/`) lists every work URI the files name: each act
exported (`exported=true`, with its expression URI) and each cited or amending act a file only links to
(`exported=false`). Columns:
`sfs, work_uri, expression_uri, official_url, exported, naming`. If an official scheme comes, build a map
`old_work_uri,new_work_uri` from it and run `tools/remap_akn.py <export> <map.csv> <out>`: it rewrites every `href`
and FRBR `value` that is an old work URI or starts with one (expression and manifestation URIs, `<work>#eId` links),
keeps the eIds, marks the files `scheme="remapped-from-lsl-local-1"`, and does not touch the text.
`tools/validate_akn.py` checks that every file has the SFS alias and the naming marker, that every `<eventRef>` source
names an eId, and that `work_uris.csv` matches the files and covers every cross-act and `<passiveRef>` link.
- **Where a `<ref>` sits.** `tools/sfs_refs.py` records where it read each reference (`"at"`: character offsets in
  the stycke), and the exporter puts the `<ref>` there; it does not search for the words. It stops if the words at
  those offsets are not the reference's words. For a reference whose words the rules joined from parts of a longer
  phrase ("2 kap. 4 § första meningen offentlighets- och sekretesslagen (2009:400)"), the `<ref>` covers the whole
  phrase. Words printed across a block boundary (12, all in tables flattened into lines) are cut at the boundary:
  the `<ref>` holds the cited designation, not the act name in the next line. 3 references are not placed: their
  words cross those of another reading of the same text ("första stycket 1 och 9-11 §§"), and XML elements cannot
  cross. References read from one list ("1 och 2 §§") become an `<mref>`, with each `<ref>` on its own number, its
  stycke ordinal ("första eller andra stycket") or its punkt number ("första stycket 2, 3 och 6") where it can be
  found. A `<ref>` can sit inside another (1,117 do): mostly a reference to an act inside one to a paragraph of it
  ("5 § lagen (2011:1244)"), and some readings of the same words that have no number of their own.
- **Fallback dates.** If the source has no issue date, the FRBR date is 1 January of the SFS year, and entry into
  force falls back to the record date and then the issue date (as in the Time layer). Every act in force in this
  source has an issue date.
- **Punkt numbers.** 71 punkter repeat a number inside one stycke (a list inside a list, or two lists). The later
  ones get eIds ending in `-2`, `-3`. The parser keeps punkter flat; nesting them needs it to tell a sub-list from a
  second list, which is not done here.
- **Uncertain scope.** The 47,007 `uncertain-scope` references are linked within the citing act, as the rules read
  them, and marked with that class. The rules cannot tell whether a paragraph of this act or of another act named
  nearby is meant; they are not in `SweLaw/R`. Better rules, not a better export, would settle them.

## Credit

The kernel (`SweLaw/Kernel`), the layer design and the method are adapted from Lexifina's
[lean-romania-law](https://github.com/lexifina/lean-romania-law) and [lean-us-law](https://github.com/lexifina/lean-us-law),
both released under CC0. The Swedish text is Lexifina's [sweden-law](https://github.com/lexifina/sweden-law), built from
Riksdagen open data (Källa: Sveriges riksdag). This port is independent, and Lexifina has not reviewed it.

## Next steps

1. Read the "old cases" transitional rules ("äldre bestämmelser gäller fortfarande för ..."), so that legacy
   references can be told from defects by rule.
2. Check the 112 candidates against the official text, and promote the confirmed ones.
3. Audit the 244 multi-statute defined terms (`results/defined_terms.csv`) for conflicting definitions across acts.
4. Report the clearest defects (examples 1–6) to the responsible ministries.
5. Offer the port to Lexifina's global-law effort.
