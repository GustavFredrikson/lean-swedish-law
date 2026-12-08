# Report: a formal audit of references in the Swedish statute book (pilot)

8 December 2026. Source: `lexifina/sweden-law` at commit `773972bb09`. It holds the SFS acts in force on 28 October
2026, as consolidated by Regeringskansliet (SFST) and published as Riksdagen open data.

## Result

**1,986 references in Swedish acts in force point at law that is no longer in force.** The Lean 4 kernel proves each
one from the structure of the statute book: the cited act is repealed, or the cited paragraph "har upphävts", or the
cited chapter was repealed as a whole.

**788 of them are in provisions that still read as live law,** spread over 417 acts in force. The other 1,198 are
in provisions that are spent or obsolete by their nature. Those are kept, but counted apart:

| Where the citing provision sits | Faults | Cited act repealed | Cited § or chapter repealed |
|---|---:|---:|---:|
| **Live law** (none of the rules below apply) | **788** | 699 | 89 |
| Past period: names a year or period that is over ("för år 1999", "vid 1990 års taxering", "omställningsstöd för maj–juli 2020") | 482 | 476 | 6 |
| Temporary or transitional act (ikraftträdande, införande, försöksverksamhet, provisoriska, tillfälliga) | 553 | 537 | 16 |
| Treaty (dubbelbeskattningsavtal and other agreements, which cite the laws of their day) | 163 | 163 | 0 |
| **All** | **1,986** | 1,875 | 111 |

The split is made by fixed rules on the citing act's title and the citing stycke (`tools/classify.py`). Lean does not
prove it. The live list is in [`results/faults_live.csv`](results/faults_live.csv), and the full list with a `context`
column is in [`results/faults.csv`](results/faults.csv).

### Examples in live law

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
- **Lagen (2015:1016) om resolution** 18 kap. 20 § and 19 kap. 16 § cite aktiebolagslagen 8 kap. 6 §, which har
  upphävts.
- **Utsökningsbalken 5 kap. 6 §** still cites lagen (1962:381) om allmän försäkring, which was replaced by
  socialförsäkringsbalken in 2011.

In live law, the repealed acts cited most often are konkurrenslagen (1993:20, 47 references, mostly from the 1993
block-exemption förordningar, which are formally still in force), lagen (1962:381) om allmän försäkring (19),
lagen (1939:608) om enskilda vägar (16), verksförordningen (1995:1322, 16) and förvaltningslagen (1986:223, 14).

## How the faults are found and what is proved

1. **Structure.** Every act in force is read into acts, chapters, paragraphs, stycken and punkter, each with its status.
   That gives 5,303 acts, 106,829 paragraphs, and 295,610 stycken and punkter. Lean checks that each catalogue bucket
   lists exactly the acts declared in it.
2. **References.** Fixed rules (regular expressions, no language model) read 142,029 references out of the words. For
   example: "3 kap. 5 § andra stycket", "1–5 §§", "lagen (2011:1244)", "brottsbalken". A reference is used only when the
   rules can tell for certain which act it means. That leaves out "i den lagen", "lagen om ..." with no number, EU acts,
   lists of another act's paragraphs, and any reference in a stycke that speaks of an earlier wording ("i dess lydelse
   före", repealing clauses).
3. **Proof.** For the 85,306 references that resolve, `decide +kernel` proves that the cited act, paragraph, stycke or
   punkt exists and is in force. For the 1,986 faults, `decide +kernel` proves from the structure that the cited thing
   is not in force.

A theorem proves the fault **given the reading**. It does not prove that the rules read the reference right, or that
the source text is right.

### How reliable the reading is

An AI assistant hand-checked a random sample of 25 faults by reading the quoted context. No lawyer reviewed it.

- **Cited act repealed:** the reading was right in 14 of 15. The one miss was a repealing clause ("Genom denna lag
  upphävs ..."). Repealing clauses are now excluded.
- **Cited paragraph or chapter repealed:** the reading was right in 9 of 10. The one miss was a punkt number read as a
  paragraph.

A right reading does not always mean a legal problem. That is why the past-period, temporary and treaty groups are
counted apart. Even in the live group, some citing provisions are formally in force but used by nobody, like the
1993 block-exemption förordningar.

### Kept apart: not proved

- **Unproved candidates** (`results/candidates.jsonl`, 136). These are references to a paragraph (21) or a stycke or
  punkt (115) that is not in the text. A hand-read sample found that most were misreadings. Typical causes are a list
  of another act's paragraphs, a chain cut in the wrong place, or a list printed across several blocks. They are not
  faults until someone checks them.
- **Broken punkt numbering** (a skipped or doubled number) was tested and dropped. Every hit in the sample was a
  misreading, mostly treaty text with its own numbering.
- **AI-flagged contradictions: none.** The pipeline makes no LLM calls. Any future AI-read finding will go in its own
  file and will never be marked proved.

## Limits

- **The source.** The structure is that of `lexifina/sweden-law`. That source leaves out paragraphs with dated or
  undated versions, and some acts are missing whole chapters (privatuthyrningslagen (2026:772) has no 2 kap.). A
  reference to such an act is never counted as a fault. The authoritative text is the one printed in SFS.
- **Repealed paragraphs that were deleted.** When the consolidated text drops a repealed paragraph without a
  "har upphävts" line, a reference to it shows up as an unproved candidate, not as a proved fault.
- **Status as of 28 October 2026.** Acts adopted but not yet in force are not treated as faults when cited.
- **No reading of meaning.** There is no layer of rules (obligations, permissions, definitions) and no search for
  contradictions yet.

## Credit

The kernel (`SweLaw/Kernel`), the layer design and the method are adapted from Lexifina's
[lean-romania-law](https://github.com/lexifina/lean-romania-law) and [lean-us-law](https://github.com/lexifina/lean-us-law),
both released under CC0. The Swedish text is Lexifina's [sweden-law](https://github.com/lexifina/sweden-law), built from
Riksdagen open data (Källa: Sveriges riksdag). This port is independent, and Lexifina has not reviewed it.

## Next steps

1. Check the 136 candidates against the official text, and promote the confirmed ones.
2. Resolve more acts cited by name without a number ("inkomstskattelagen", "skatteförfarandelagen").
3. Add a definitions layer: "Med X avses i denna lag ..." can be read by fixed rules.
4. Offer the port to Lexifina's global-law effort.
