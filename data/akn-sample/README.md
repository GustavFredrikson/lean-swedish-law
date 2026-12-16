# Akoma Ntoso sample: 6 acts

Six acts in force, exported by `tools/export_akn.py` from source commit `773972bb09` (text as on 28 October 2026).
The full export (every act in force) is not committed: CI builds it and keeps it as the workflow artifact
`akn-sfs-<source commit>`.

| File | Act | Why it is here |
|---|---|---|
| `sfs-1936-88.xml` | Lag (1936:88) om pantsättning av lös egendom som innehaves av tredje man | an act without § (its stycken sit in the body) |
| `sfs-1974-152.xml` | Kungörelse (1974:152) om beslutad ny regeringsform | chapters, many references |
| `sfs-1977-480.xml` | Semesterlag (1977:480) | no chapters; also in `SweLaw/Rules` |
| `sfs-2010-1745.xml` | Förordning (2010:1745) om bilstöd till personer med funktionshinder | an annex (`<attachments>`) |
| `sfs-2015-1016.xml` | Lag (2015:1016) om resolution | the README example: cites aktiebolagslagen 8 kap. 6 §, which is repealed |
| `sfs-2020-208.xml` | Förordning (2020:208) om stöd vid korttidsarbete | a förordning with punkter and proved faults |

Each file also has the act's headings, its transitional provisions (`<hcontainer name="transitionalProvisions">`)
and its history (`<lifecycle>`, from the amendment register).

`export_summary.json` has the counts for these six acts. `work_uris.csv` lists every work URI the six files name
(the six acts, the acts they link to, and the amending acts in `<lifecycle>`). The identifiers are local and unofficial
(scheme `lsl-local-1`); see [REPORT.md](../../REPORT.md#identifiers) for the scheme and how to re-map it.

Rebuild and check (CI does the same, and fails if the files differ):

```sh
python3 -I tools/export_akn.py ../sweden-law data/akn-sample --only 1977:480,1974:152,2015:1016,2020:208,1936:88,2010:1745
python3 -I tools/validate_akn.py data/akn-sample
```
