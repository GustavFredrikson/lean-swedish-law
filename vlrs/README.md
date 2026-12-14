# Reference faults as VLRS rows

`results/faults.jsonl` gives the rows of `../results/faults.jsonl` at `35a4cef` one row each, with the columns of [VLRS 0.1.0-beta.1](https://github.com/checkablelaw/vlrs), core section 10.2. Each row keeps the list's `id` and names its line there (`lean_swedish_law_line`). It adds what the list doesn't state: the day the citing text took its words (S, `source_in_force_from`), the day the cited act or unit ended (`target_ended_on`) and how the two compare (`resolution_case`).

| Their result | Rows | Ended after S | Ended before S | Ended on S | Undetermined |
|---|---:|---:|---:|---:|---:|
| `actInactive` (a whole act is cited) | 835 | 474 | 119 | 51 | 191 |
| `inactive` (a chapter or paragraph) | 84 | 59 | 11 | 2 | 12 |
| All | 919 | 533 | 130 | 53 | 203 |

Of the 53 that ended on S, 30 are cited by the act that repealed them, on the day it took effect. 2 of the list's 921 rows aren't here: the register shows no end for their target, so under VLRS they're no fault. They're in `results/not-faults.csv`.

## What the rows rest on

- Every date comes from the register, read at rkrattsbaser.gov.se on 11 and 12 December 2026. S is the date in force ('Ikraft') in SFSR of the amendment named by the last marker in the citing paragraph, such as 'Lag (2000:79).', or the act's own date in force where the paragraph has no marker. The end is the act's 'Upphävd'. For a chapter or paragraph, it's the date in force of the amendment that repealed it, named in SFST's repeal note or in SFSR's scope ('upph.').
- No text as it stood on S or on the end was read: the register serves the text as in force when read, and no older text. So no row names a version or its sha256, and every row carries the caveat `windows_as_stated_now`. `register_reads` lists the pages read, each with its sha256.
- Each row's `as_known_on` is the last day its own pages were read: 475 rows say 11 December, 444 say 12 December. `formalisation.json` gives the latest of them and says so in `as_known_on_note`.
- In 8 rows SFSR gives the citing act a date in force before its issue date ('Utfärdad'). S stays that date, because SFSR itself states it as the day in force. Each of the 8 carries `retroactive_commencement` with both dates, `words_in_source_from` as the issue date, and `resolution_case_at_words` as the case on that day, which is the same as the case on S in all 8. VLRS 0.1.0-beta.1 has no caveat kind for this, so the object stands beside `caveats` and not in it.
- The marker gives the last change to the whole paragraph, not to the cited stycke, so S can be later than the day the cited words were written. That can move a row from 'ended after' towards 'ended before', never the other way.
- Every result is mechanical. The undetermined rows have no `resolution`; `se_undetermined` says why. VLRS has no reason code for these yet:
  - `source_in_force_not_in_register`: SFSR gives the citing act no date in force, so only its issue date is known, and the end falls on or after it.
  - `source_date_not_in_register`: SFSR gives the amendment the marker names no date in force, or lists a different number for it.
  - `target_end_not_in_register`: SFSR names the repealing act but gives that repeal no date in force. The explanation names the repealer's year, but a year bounds the end without dating it.
  - `source_changed_after_d`: the citing words in force today took effect after the list's date (D), so the words the list read are older, and the register doesn't date them.
- `end_from` says where the end came from. It's left out of the 22 rows that read no end: 17 `source_date_not_in_register`, 4 `target_end_not_in_register` and 1 `source_changed_after_d`.
- `controls/seeded.jsonl` and `results/references.jsonl` are empty: `check law` reads both and fails when one is missing, and these rows have no seeded controls.

Nobody has reviewed these rows, so they make no precision claim. `formalisation.json` claims no conformance level: VLRS has no annex for Sweden yet.

## Check it

```
check law vlrs
```

[Checkable CLI](https://github.com/checkablelaw/checkable-cli) 0.1.0 checks every row against the standard's schemas and exits 0 when all pass. The standard's own checker, `checker/run vlrs` in the VLRS repository, prints the same lines.
