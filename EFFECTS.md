# Faults with effects: references that were not updated when the law they cite changed

9 December 2026. Source: `lexifina/sweden-law` at `773972bb09` (SFS in force on 28 October 2026). The candidates
come from fixed rules (no language model). The three findings below were checked by hand against the consolidated
text on riksdagen.se and the amendment register on rkrattsbaser.gov.se (SFSR) on 9 December 2026. No lawyer has
reviewed them.

## Why these are different from the 921 reference faults

Most reference faults in [REPORT.md](REPORT.md) are cosmetic: an "om ... finns bestämmelser i ..." sentence points
at a repealed act, and the rule still works. A reference matters when the rule's scope *is* the reference: a
straffbud, a vite or sanction rule, a list of crimes that opens a coercive measure, an appeal rule. There the words
of the reference decide what the rule covers. Criminal law may not be applied by analogy (BrB 1 kap. 1 §, RF 2 kap.
10 §), and public power that intrudes on the individual needs a basis in law (RF 2 kap. 6 och 20 §§). When the cited
provision has moved, the rule may no longer cover what the legislator meant it to cover.

Two new checks look for this:

- [`tools/stale_after_change.py`](tools/stale_after_change.py) reads the amendment register for changes that entered
  into force from 1 January 2023 to 28 October 2026. It flags a reference in law in force that cites a designation
  the register says was **renumbered** ("nuvarande 4 a § betecknas 4 b §"), or an act or paragraph that was
  **repealed** in that window, when the citing paragraph got its wording before the change. A renumbering is the
  quiet case: a new paragraph takes the old number, so the reference still resolves, to other words, and the
  existing fault check cannot see it. 169 rows: [`results/stale_after_change.csv`](results/stale_after_change.csv).
- [`tools/sanctions.py`](tools/sanctions.py) lists every unresolved reference (repealed, or not in the text at all) that
  sits in a stycke with penalty, sanction or appeal words. After fixing a greedy `"och"` match in `tools/sfs_refs.py`
  (`TAIL_NAMED` previously swallowed `"jordabalken och <next word>"`), this dropped from 193 to 151 rows:
  [`results/sanction_candidates.csv`](results/sanction_candidates.csv).

Both lists are candidates. The window is chosen because a fresh change is where an unrepaired reference is most likely
to still matter, and least likely to have been fixed.

## Verified findings

### 1. Lagen (1966:314) om kontinentalsockeln, 11 § and 12 §: the straffbud and the vite rule lost the conditions set afterwards

- **What the text says.** 11 § andra stycket 1: "Till samma straff döms den som bryter mot ett villkor som har
  meddelats med stöd av 4 eller 4 a §". 12 § gives the supervisory authority vite and a stop power for the same
  conditions, in the same words.
- **What changed.** SFS 2026:401 (prop. 2025/26:118, in force 1 July 2026) renumbered the old 4 a §, the power to add
  or change conditions afterwards when an unforeseen nuisance arises or an environmental quality standard is not met,
  as **4 b §**, and put a new 4 a § in its place (conditions despite 3 b §). 11 § and 12 § were not amended; their
  wording is from 1998 and 2014.
- **Effect.** By its words, the straffbud now covers conditions under 4 § and the new 4 a §, but not a condition added
  or changed under 4 b §. Before 1 July 2026 it did. On the wording, a breach of a condition set under 4 b § after that
  day does not appear to be covered, and analogy is not allowed in criminal law. Whether a court would read it so is
  for a court to decide. The same gap applies to vite and the stop power in 12 §.
  The transitional rule (older rules for matters begun before 1 July 2026) does not cover conditions set later.
- **Checked.** riksdagen.se SFS 1966:314 ("Ändrad: t.o.m. SFS 2026:401"): 11 § and 12 § both read "4 eller 4 a §".
  SFSR: no amendment after 2026:401.
- **How much it matters.** The act governs exploration and extraction on the continental shelf, so few permits are
  affected, and only once a supervisory authority has used 4 b §. But it is a real gap in a criminal provision,
  created by a change five months ago.

### 2. Lagen (2007:979) om åtgärder för att förhindra vissa särskilt allvarliga brott, 1 c, 1 e and 1 g §§: preventive coercive measures cite the repealed weapons act

- **What the text says.** These paragraphs list the crimes for which a court may grant *preventive* secret coercive
  measures: hemlig rumsavlyssning (1 c §), measures against a child under 15 (1 e §), and rumsavlyssning against a
  child under 15 (1 g §). Each lists "grovt vapenbrott eller synnerligen grovt vapenbrott enligt 9 kap. 1 a § ...
  vapenlagen (1996:67)".
- **What changed.** Vapenlagen (1996:67) was repealed on 1 June 2026 by vapenlagen (2026:408). The new act's
  transitional rules carry over permits, but contain **no rule that references to the old act shall mean the new
  one**. The same reform amended 1 a § of 2007:979 (SFS 2026:418, prop. 2025/26:141) to read "enligt 18 kap. 2 §
  vapenlagen (2026:408)". 1 c, 1 e and 1 g §§ were left out. 1 e § even says that the rules for a 1 a § permit apply.
- **Effect.** For weapons crime planned after 1 June 2026, the basis for preventive rumsavlyssning and for preventive
  measures against children under 15 points at an offence in a repealed act. Secret coercive measures need a clear
  basis in law. A court may read the reference as meaning the corresponding new offence, but it may also hold that the
  ground is gone. Either way, the scope of an intrusive power now turns on interpretation that the legislator plainly
  did not intend: it fixed the sister paragraph.
- **Checked.** riksdagen.se SFS 2007:979 ("Ändrad: t.o.m. SFS 2026:1558"): 1 a § c cites 18 kap. 2 § vapenlagen
  (2026:408); 1 c §, 1 e § and 1 g § c cite vapenlagen (1996:67). SFSR: no amendment to these paragraphs after 2025:863.
  All three paragraphs are time-limited and lapse on 1 October 2028.
- **Found because of a parser bug.** The dated-version marker "/Upphör att gälla U:2028-10-01 genom lag (2024:562)./"
  was not stripped, so the words "upphör att gälla" made the stycke look historical and its references were never
  counted. Fixed in `tools/sfs_parse.py` (159 paragraphs carried that form). This adds 3 live faults (922 / 303 at the time; 921 / 303 now).

### 3. Skollagen (2010:800) 6 a kap. 8 § andra stycket: the school's power to hold a weapon cites the repealed weapons act

- **What the text says.** If an item taken from a pupil "kan antas bli förverkat enligt 36 kap. 9, 10 eller 12 §
  brottsbalken, 6 § narkotikastrafflagen (1968:64) eller 9 kap. 5 § vapenlagen (1996:67)", the head teacher must report
  it to the police, and the item may then be held beyond the usual limit (the fourth day) until a seizure decision.
- **What changed.** The paragraph is from 1 July 2025 (SFS 2025:625). Eleven months later vapenlagen (1996:67) was
  repealed. Forfeiture of weapons is now in 18 kap. 12 and 13 §§ vapenlagen (2026:408). No redirect rule.
- **Effect.** For an item whose forfeiture rests only on the weapons act (for example ammunition or a firearm held
  without a permit), both the duty to report and the power to keep the item past the fourth day now point at a repealed
  provision. Brottsbalken 36 kap. may cover many such cases, so the gap is narrower than in finding 2.
- **Checked.** SFSR for SFS 2010:800: no amendment to 6 a kap. 8 § after 2025:625. The consolidated text on riksdagen.se
  is too long for the fetch used here, so the wording is from the source as of 28 October 2026.

### 4. Försäkringsrörelselagen (2010:2043) 12 kap. 91 §: criminal penalty and vite incorporation cites a deleted `punkt` and `stycke`

- **What the text says.** 12 kap. 91 § (*Lag (2018:731)*): *"Bestämmelserna i 22 kap. 1 § första stycket 2 och 3 och
  andra och tredje styckena samt 2 och 3 §§ lagen (2018:672) om ekonomiska föreningar om straff och vite gäller för
  ömsesidiga försäkringsbolag."*
- **What changed.** SFS 2024:1118 (in force 1 January 2025) restructured 22 kap. 1 § of *lagen (2018:672)* to raise the
  penalty for *målvaktsbrott* to two years' imprisonment. `första stycket` now has only **punkterna 1 och 2** (no
  `punkt 3`), and the paragraph has only **första och andra styckena** (no `tredje stycket`). 12 kap. 91 §
  *försäkringsrörelselagen* was not updated.
- **Effect.** The incorporation clause for mutual insurance companies cites a non-existent `punkt 3` and a non-existent
  `tredje stycket` in a criminal penalty provision (`noSub` in `results/sanction_candidates.csv`).
- **Checked.** Source text as of 28 October 2026 and SFSR amendment register (`data/amendments.csv`: `2018:672` amended
  by `2024:1118` in force `2025-01-01`; no subsequent amendment to `2010:2043 12 kap. 91 §`).

### 5. Lagen (1998:293) om utländska försäkringsgivares och tjänstepensionsinstituts verksamhet i Sverige 6 kap. 13 § 2: concession forfeiture omits `åtgärdsplan`

- **What the text says.** 6 kap. 13 § 2 (*Lag (2013:454)*): *"En koncession för en försäkringsgivare från tredje land
  kan förklaras förverkad om försäkringsgivaren ... 2. inte inom angiven tid har fullföljt en plan som har godkänts
  enligt 9 § första stycket 2 eller 3"*.
- **What changed.** `Lag (2015:714)` (Solvens II) rewrote 6 kap. 9 § första stycket from three points to two: **1.**
  *åtgärdsplan* and **2.** *finansiell saneringsplan*. There is no longer a `punkt 3`, and 6 kap. 13 § 2 was never
  updated.
- **Effect.** On the text, failure to complete an *åtgärdsplan* (`9 § första stycket 1`) is omitted from the specific
  forfeiture ground in 6 kap. 13 § 2, which instead points at `2` and non-existent `3` (though the general ground in
  6 kap. 13 § 3 remains).
- **Checked.** Source text as of 28 October 2026 and SFSR amendment register.

### 6. Lagen (2004:487) om sjöfartsskydd 24 § 5: criminal fine cites a non-existent delegation `punkt`

- **What the text says.** 24 § 5: *"Till böter döms ... 5. redare och befälhavare som uppsåtligen inte medför en
  handling som skall finnas ombord på ett fartyg ... eller enligt föreskrifter meddelade med stöd av 21 § andra
  stycket 5"*.
- **What changed.** 21 § andra stycket (amended by `2005:854` and `2008:1379`) has only **punkterna 1–4**; there is no
  `punkt 5`.
- **Checked.** Source text as of 28 October 2026 and SFSR amendment register.

## Flagged, not verified

From `results/stale_after_change.csv`, read but not taken further:

- Förordningen (2012:259) om miljösanktionsavgifter 11 kap. 21 §: the sanction for late reporting cites 11 kap. 1 eller
  2 § förordningen (2022:1274); 11 kap. 2 § was repealed on 12 August 2026 (SFS 2026:1462) and 11 kap. 1 § rewritten.
  The sanction still attaches to 1 §; whether a duty moved somewhere it no longer reaches needs the reform text.
- Radio- och tv-lagen (2010:696) 17 kap. 5 § 1: the särskild avgift for licence conditions cites 4 kap. 18 § and 11 kap.
  6 §, both repealed on 2 December 2025 (SFS 2025:990). Probably spent, unless old licence conditions live on.
- Lagen (2000:562) om internationell rättslig hjälp i brottmål 4 kap. 26 a §: cites "27 kap. 18-20, 21 och 22 §§
  rättegångsbalken"; 27 kap. 20 § was renumbered 21 b § on 1 October 2023 (SFS 2023:534).
- Förordningen (2015:284) med instruktion för Socialstyrelsen 18 §: gives a body the task of deciding on marriage permits
  under 15 kap. 1 § äktenskapsbalken, repealed on 1 July 2026 (SFS 2026:947). A spent task, not a gap.

## What was ruled out

- Utlänningslagen 8 a kap. 8 § and 7 kap. 3 d §, and förordningen (2023:179): the renumbering was handled in the same
  or a coordinated amendment, or the source holds the act as first printed. The checker now reads the last amendment
  note anywhere in the paragraph, skips acts held "as printed", and skips renumberings the source text does not show.
- Most of the 193 penalty/sanction candidates: parser attribution misses, "om straff finns bestämmelser i ..." notes, or
  appeal exclusions for decisions that can no longer be made.

## Limits

- Transitional provisions are read by hand only for the three findings.
- The window starts in 2023. Older renumberings are not checked; their unrepaired references are also less likely to
  still matter.
- Whether a court would in fact refuse to apply findings 1 to 3 is a legal judgement. The text supports the reading
  above, and Högsta domstolen holds penal provisions to their words (for example NJA 2019 s. 577, where a laser
  pointer conviction failed because the standard defining the crime was not available in Swedish), but no case on
  these provisions exists.
