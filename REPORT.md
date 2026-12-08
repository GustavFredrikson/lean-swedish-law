# Report: a first formal audit of the Swedish statute book (pilot)

8 December 2026. Source: `lexifina/sweden-law` at commit `773972bb09`. It holds the SFS acts in force on 28 October
2026, as consolidated by Regeringskansliet (SFST) and published as Riksdagen open data.

## Coverage

| | Count |
|---|---:|
| SFS acts in the catalogue (in force or not) | 11,437 |
| Acts in force | 5,303 |
| Paragraphs in acts in force, including those that "har upphävts" | 106,829 |
| Stycken and punkter | 295,610 |
| Cross-references read by the fixed rules | 156,173 |
| References proved to resolve (`SweLaw/R`) | 98,600 |
| Faults proved (`SweLaw/F`) | 2,720 |
| Unproved candidates | 136 |

A reference is left out of `SweLaw/R` when the rules cannot tell for certain which act it means. Examples: "i den
lagen", "lagen om ..." with no number, EU acts, and paragraphs that list another act's provisions. It is also left out
when it lands on an act whose source text may be missing paragraphs (acts with dated or undated versions). None of
these are counted as faults.

## Faults proved

All 2,720 are **references to law that is no longer in force**:

| Kind | Count | Proof |
|---|---:|---|
| Cites a repealed act ("lagen (1962:381) om allmän försäkring") | 2,609 | the cited act's catalogue entry has status `repealed` (`Evidence.actInactive`) |
| Cites a paragraph that "har upphävts", or a chapter repealed as a whole | 111 | the cited paragraph's status is `repealed` (`Evidence.inactive`) |

These come from 849 acts in force, citing 647 different acts. The repealed acts cited most often are kommunalskattelagen
(1928:370, 112 references), lagen (1962:381) om allmän försäkring (95), konkurrenslagen (1993:20, 87) and lagen
(1947:576) om statlig inkomstskatt (78).

Some examples:

- **Tullagen (2016:253) 4 kap.** was repealed as a whole when the customs powers moved to tullbefogenhetslagen
  (2024:710). Lagen (1994:1547) 8 and 9 §§ still apply "4 kap. 5, 16, 17 och 24–43 §§ tullagen".
- **Skollagen (2010:800) 9 kap.** (förskoleklassen) is repealed as a whole. Skolförordningen (2011:185) 14 kap. 1, 4
  and 8 §§, and several other förordningar, still cite 9 kap. 15–21 §§ skollagen.
- **Skollagen 6 a kap. 8 §** cites vapenlagen (1996:67), which has been replaced by vapenlagen (2026:408).
- **Offentlighets- och sekretesslagen (2009:400) 18 kap. 4 §** cites personalkontrollkungörelsen (1969:446).
- **Ställföreträdarförordningen (2026:667) 7 kap. 2 §**, adopted this year, cites föräldrabalken 19 kap. 3 §, which
  har upphävts.
- **Lagen (2019:168) 4 §** cites socialförsäkringsbalken 5 kap. 17 a och 18 a §§ and 67 kap. 16 a och 17 a §§, which
  have all been repealed.

### How reliable they are

The theorem proves the fault given the reading. Whether the reading is right was checked by hand on a random
sample of 25 (15 act references, 10 paragraph references). The check was done by an AI assistant reading the quoted
context, not by a lawyer.

- In 14 of 15 act references, the reading was right: the provision in force does cite the repealed act. The one
  wrong case was a repealing clause ("Genom denna lag upphävs ..."). Repealing clauses are now excluded.
- In 9 of 10 paragraph references, the reading was right. The one wrong case was a punkt number read as a paragraph.

A right reading does not always mean a legal problem. Several citing provisions are spent: a rate for 1999, a
transit rule for the 1994 Lillehammer Olympics. Many others are in tax treaties that cite the tax laws of their day.
What the list does show is where the statute book points at law that is gone, either because the citing provision is
itself obsolete or because a reference was not updated.

## Not proved: candidates

`results/candidates.jsonl` lists 136 references to a paragraph (21) or a stycke or punkt (115) that is not in the
text. A hand-read sample found that most of them are misreadings, not faults. Typical causes:

- a list of another act's paragraphs, introduced in an earlier sentence;
- a chain the rules cut in the wrong place ("4 a kap. 21 § första stycket 3 och 4 b kap. 19 §");
- a numbered list that the source prints across several blocks.

They are published so that a reader can check them. They are not counted as faults.

An earlier run also tested broken punkt numbering (a skipped or doubled number). Every hit in the sample was a
misreading, mostly treaty text with its own numbering, so that check was dropped from this release.

## Limits

- **The source.** The structure is that of `lexifina/sweden-law`. That source leaves out paragraphs with dated or
  undated versions, and some acts are missing whole chapters. For example, privatuthyrningslagen (2026:772) has no
  2 kap. A reference that lands on such an act is never counted as a fault. The authoritative text is the one printed
  in SFS.
- **Repealed paragraphs that were deleted.** When the consolidated text drops a repealed paragraph without a
  "har upphävts" line, a reference to it shows up as a dangling candidate, not as a proved fault.
- **No reading of meaning.** There is no rule layer (obligations, permissions, definitions) yet, and no search for
  contradictions. Both would need either hand formalisation or a language model. Any LLM-read finding will be kept in
  a separate file and never marked proved.

## Next steps

1. Check the candidates against the official text, and promote the confirmed ones to proved faults.
2. Resolve more acts cited by name without a number. Today only the balkar and the fundamental laws are resolved;
   "inkomstskattelagen" and "skatteförfarandelagen" are not yet.
3. Add a definitions layer: "Med X avses i denna lag ..." can be read by fixed rules.
4. Offer the port to Lexifina's global-law effort.
