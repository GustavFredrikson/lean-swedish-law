# Akoma Ntoso sample: 5 acts

Five acts in force, exported by `tools/export_akn.py` from source commit `773972bb09` (text as on 28 October 2026).
The full export (every act in force) is not committed: CI builds it and keeps it as the workflow artifact
`akn-sfs-<source commit>`.

| File | Act | Why it is here |
|---|---|---|
| `sfs-1936-88.xml` | Lag (1936:88) om pantsättning av lös egendom som innehaves av tredje man | an act without § (its stycken sit in the body) |
| `sfs-1974-152.xml` | Kungörelse (1974:152) om beslutad ny regeringsform | chapters, many references |
| `sfs-1977-480.xml` | Semesterlag (1977:480) | no chapters; also in `SweLaw/Rules` |
| `sfs-2015-1016.xml` | Lag (2015:1016) om resolution | the README example: cites aktiebolagslagen 8 kap. 6 §, which is repealed |
| `sfs-2020-208.xml` | Förordning (2020:208) om stöd vid korttidsarbete | a förordning with punkter and proved faults |

`export_summary.json` has the counts for these five acts. `work_uris.csv` lists every work URI the five files name
(the five acts, and the acts they link to). The identifiers are local and unofficial (scheme `lsl-local-1`); see
[REPORT.md](../../REPORT.md#identifiers) for the scheme and how to re-map it.

Rebuild and check (CI does the same, and fails if the files differ):

```sh
python3 -I tools/export_akn.py ../sweden-law data/akn-sample --only 1977:480,1974:152,2015:1016,2020:208,1936:88
python3 -I tools/validate_akn.py data/akn-sample
```
