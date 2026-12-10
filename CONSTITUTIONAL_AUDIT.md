# Complementary constitutional audits of förordningar

A set of four fixed-rule checks (no language model) extending [`BEMYNDIGANDE.md`](BEMYNDIGANDE.md) across all 2,611
*förordningar* and *kungörelser* formally in force in the source snapshot (commit `773972bb09`, excluding expired acts
and *grundlagar*).

Whereas `tools/bemyndigande.py` checks only the cited authority paragraphs inside the 469 *förordningar* that include a
`"meddelad med stöd av"` clause, `tools/constitutional_audit.py` checks four structural questions that `bemyndigande.py`
cannot see:

| Check | Question | Flagged |
|---|---|---|
| `rf87Leakage` | Split-basis *förordningar* (`"8 kap. 7 § regeringsformen i fråga om övriga bestämmelser"`) where an `"övriga"` paragraph prescribes criminal penalties, a *sanktionsavgift*, a fee, or *vite* | **4 paragraphs, 1 act** |
| `forordningPrison` | *Förordningar*/*kungörelser* formally in force that directly prescribe *fängelse* (prison) | **3 paragraphs, 2 acts** |
| `orphanedForordning` | *Förordningar*/*kungörelser* **without** `"meddelad med stöd av"` (2,141 acts) whose parent act named in the title or opening paragraph is repealed (excluding 21 past-year/transitional acts) | **21 acts** (28 links) |
| `subdelegMissing` | `RF 8 kap. 10 §` *vidaredelegation*: *förordningar* with a stated statutory basis that sub-delegate substantive (non-*verkställighet*) rulemaking where no cited parent *lag* contains sub-delegation words | **0** |
| `forordningFine` | Inventory of *förordningar*/*kungörelser* in force directly prescribing *böter* or *penningböter* | **35 acts** |

All rows are in [`results/constitutional_audit.csv`](results/constitutional_audit.csv) and counts in
[`results/constitutional_audit_summary.json`](results/constitutional_audit_summary.json). Only act/paragraph repeal
status (`status == "repealed"`) is structural; the textual pattern matches are deterministic candidates, not Lean
proofs of unconstitutionality. No lawyer has reviewed them, and none of them shows that a rule is void.

## Key findings

### 1. Criminal penalties left under `RF 8 kap. 7 §` (`rf87Leakage`)

Of the 188 *förordningar* in force that split their stated legal basis between specific statutory delegations and
`"8 kap. 7 § regeringsformen i fråga om övriga bestämmelser"`, exactly one leaves criminal penalty provisions in
`"övriga"`:

- **Förordning (2019:383) om fordons registrering och användning, `1 kap. 2 §` vs. `12 kap. 1–4 §§`.**
  `1 kap. 2 §` lists specific chapters and paragraphs resting on `31 § 1–3` *lagen (2019:370) om fordons registrering och
  användning*, and states `"8 kap. 7 § regeringsformen i fråga om övriga bestämmelser"`. None of the four criminal
  penalty paragraphs in `12 kap. 1–4 §§` (*penningböter* in `12:1–2` and *böter* in `12:3–4`) appears in the statutory
  list. Under `RF 8 kap. 2 § första stycket 2` and `8 kap. 3 §`, criminal sanctions cannot rest on `RF 8 kap. 7 §`
  (*restkompetens*). As with the findings in [`BEMYNDIGANDE.md`](BEMYNDIGANDE.md), this is a stated-basis error rather
  than proof that the penalties lack a legal basis — `RF 8 kap. 3 §` allows *böter* under a statutory delegation (e.g.
  `31 §` `2019:370` or `1 § första stycket 8` `1975:88`) even when the *förordning* fails to cite it for `12 kap.`.

### 2. Prison sentences (`fängelse`) directly in *förordningar* in force (`forordningPrison`)

Under `RF 8 kap. 3 §`, a government *förordning* cannot introduce prison penalties (*annan rättsverkan av brott än böter*
requires Riksdag consent by statute, and in modern Swedish legislative practice prison sentences are placed in *lag*).
Two pre-1974 *förordningar* formally in force in 2026 still prescribe up to six months' imprisonment. This is not a
constitutional defect: provisions issued before the 1974 Instrument of Government stay valid under its transitional
rules (see Limits). They are listed because a reader would not expect prison penalties in a *förordning*:

1. **Förordning (1956:413) om klassificering av kött, `12` and `13 §§`** — *"döms till böter eller fängelse i högst sex
   månader"*. Enacted under the 1809 Instrument of Government (where joint King-and-Riksdag *förordningar* had the
   status of statute); `12` and `13 §§` were last amended by `Lag (1991:274)`. Notably, `1 §` still cites the repealed
   *kungörelsen (1974:270) om kontroll vid införsel av livsmedel*.
2. **Förordning (1958:272) om tjänstekort, `12 §`** — *"döms till böter eller fängelse i högst sex månader"*. Also a
   pre-1974 *förordning*; `12 §` carries the amendment note `Förordning (2014:1111)` (amending the second *stycke*,
   which prescribes *böter* for failure to return a service ID card).

An additional **35 *förordningar* and *kungörelser*** in force directly prescribe *böter* or *penningböter*, spanning
from *Kungörelse (1885:56 s.1)* on submarine telegraph cables to *Förordning (2019:383)*.

### 3. Orphaned *förordningar* without `"meddelad med stöd av"` (`orphanedForordning`)

`tools/bemyndigande.py` skips the 2,141 *förordningar*/*kungörelser* in force that do not carry a `"meddelad med stöd
av"` clause. Matching parent statutes explicitly cited in the title or opening paragraph (`ansluter till`,
`tillämpningsföreskrifter till`, `kompletterar`) finds **21 non-past-year *förordningar*/*kungörelser*** formally in
force whose parent act is repealed (after excluding 21 annual/periodical acts such as *medelvärde för år 19XX*).

Notable examples include:

- **Förordning (1999:1155) om Polisens utlandsstyrka** (21 paragraphs): `1 §` states *"Förordningen ansluter till vad
  som föreskrivs i lagen (1999:568) om utlandsstyrkan inom Försvarsmakten"*, which was repealed in 2010.
- **Förordningar (2007:703), (2011:66), (2012:113), and (2014:1447)** (Iran, North Korea, Libya, Russia), applying the
  repealed *lagen (1996:95) om vissa internationella sanktioner*.
- **Kungörelse (1971:1065)** and **Förordning (1992:360)**, both implementing *lagen (1939:608) om enskilda vägar*
  (repealed).
- **Förordning (1993:1637)**, applying Annex 1 to the repealed *EES-lagen (1992:1317)*.

### 4. `RF 8 kap. 10 §` *vidaredelegation* (`subdelegMissing`)

Across all *förordningar* with a stated statutory basis, checking substantive agency/municipal sub-delegations
(`får meddela ... föreskrifter om ...`, excluding *verkställighetsföreskrifter* and provisions explicitly resting on
`RF 8 kap. 7` or `11 §`) against whether any cited parent *lag* authorizes sub-delegation yields **0 candidates**.

## Limits

- `rf87Leakage` checks only explicit split-basis clauses (`"8 kap. 7 § regeringsformen i fråga om övriga bestämmelser"`)
  and matches a fixed set of burdensome phrases (penalties, *sanktionsavgift*, fees, *vite*). Other obligations
  (`RF 8 kap. 2 §`) are not tested.
- `orphanedForordning` relies on explicit SFS numbers in the title or opening paragraph; *förordningar* that refer to a
  repealed parent act only by name without an SFS number are not counted here (though they appear in
  [`results/faults.csv`](results/faults.csv)).
- `forordningPrison` and `forordningFine` are descriptive inventories: pre-1974 *förordningar* enacted jointly by King
  and Riksdag remain constitutionally valid under the transitional rules of the 1974 Instrument of Government until
  amended or repealed by *lag*.

## Reproduce

```sh
tools/run_all.sh ../sweden-law     # or, after sfs_parse.py and sfs_refs.py:
python3 tools/constitutional_audit.py
```
