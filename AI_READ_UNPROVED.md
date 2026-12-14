# AI reading of 921 of the 924 reference faults (unproved)

10 December 2026. **This is an AI-read layer. Nothing in it is proved.** Every row carries `status = ai-read, not proved`. The Lean 4 kernel proves that each of the
924 references in `results/faults.csv` points at an act, chapter or paragraph that is no longer in force. It does not
say whether that matters. This layer asks that second question for 921 of them (see Coverage below), using Claude
Haiku agents that read the source text, followed by a spot check by a stronger model (Claude Opus). The pipeline
itself stays free of language models; nothing here feeds back into it. These are **reference anomalies, not legal
contradictions**, and no lawyer has reviewed them.

**Coverage.** The AI read covered the 921 faults of the earlier run; the 3 faults found since are not yet read and
have no verdict: 2 live (`2aaea621a35c` in 1979:38 8 §, `3c651745437f` in 2018:759 2 kap. 5 §) and 1 temporary
(`29c970a328b9` in 1998:68 ingress). All counts below are over the 921 rows read (303 of today's 305 live faults),
not over all 924. Every one of the 921 is still a fault in `results/faults.csv`.

Files:
- [`results/ai_read/verdicts_ai_read_unproved.csv`](results/ai_read/verdicts_ai_read_unproved.csv): one row per fault, with the Haiku
  verdict, a quoted Swedish evidence snippet, what the register says about the cited target, the reviewer's verdict
  where reviewed, and `final_verdict`.
- [`results/ai_read/summary.json`](results/ai_read/summary.json): the counts below.
- [`tools/ai_read/`](tools/ai_read/): the exact instructions each agent got and the scripts that built
  its evidence batches.

## Result

| Final verdict | Faults read (921 of 924) | In live provisions (303 of 305) |
|---|---:|---:|
| **Real defect**: the citing provision reads as law in force, the target is gone, and no redirect rule or saving clause makes the reference workable | **202** | **177** |
| Redirected: a general redirect rule sends the reference to the successor provision | 186 | 6 |
| Legacy but harmless: old on purpose, or only for old cases (treaties, past years, spent schemes, "med stöd av", "som beviljats enligt") | 523 | 112 |
| Parser false positive: the pipeline misread the text | 6 | 4 |
| Unverifiable from the offline sources | 4 | 4 |
| **Total** | **921** | **303** |

The 202 real defects sit in 151 citing acts. "Live" is the pipeline's own context label (`results/faults_live.csv`).

Two things change the picture compared with the pipeline alone:
- **Many treaty and past-period faults are covered by redirect rules** (150 of them), mostly 1999:1230 1 kap. 5 §
  for kommunalskattelagen and lagen om statlig inkomstskatt, and 2010:111 1 kap. 7 § for the social insurance acts.
  The agents applied those rules as written but did not check paragraph by paragraph that a successor provision exists.
- **About 112 "live" faults are legacy references** that the pipeline's fixed rules do not catch, for example tax
  reductions for years that are over, or a definition that names an old pension law for pensions already granted.

"Real defect" is an upper bound. It means the provision is formally in force and nothing in the sources read makes the
reference work. Some are in schemes that are spent in practice but never repealed (for example the 2004–2006 tax
reductions in 2003:1204 and 2004:752). 146 of the 202 carry medium confidence, mostly because the repealing act has no
text in the source snapshot, so a redirect rule in it could not be ruled out.

## Method

1. The 921 faults were grouped by citing act into 57 batches of up to 16 faults, so each agent saw whole acts.
2. Each batch carried, per fault: the citing paragraph's text, the cited act's line from the official SFS register (status,
   repeal date, repealing act; from `laws.csv` and `data/amendments.csv` in the source), repeal entries for cited chapters
   and paragraphs, matching rows of `results/redirects.csv`, and the passages of the repealing act that mention the old act.
3. 57 Claude Haiku agents (20 at a time) classified each fault into one of five verdicts, with a quote and a reason. They
   could grep the local source clone for more. A first attempt that fetched riksdagen.se and rkrattsbaser.gov.se live ran
   into rate limits and was discarded; every verdict here comes from the offline run.
4. Claude Opus reviewed a random sample and all 20 parser-false-positive verdicts (62 faults in all, `reviewed = yes`).

## Spot check

A stratified random sample of 50 Haiku verdicts (seed 7) was checked by reading the same evidence:

| Haiku verdict | Sampled | Reviewer agrees |
|---|---:|---:|
| real_defect | 20 | 20 |
| redirected | 10 | 10 |
| legacy_harmless | 12 | 10 |
| parser_false_positive | 8 | 2 |
| **Total** | **50** | **42 (84%)** |

On the question that matters most, defect or not, the reviewer agreed on 49 of 50. Weighted by how often each verdict
occurs, that is about 95%. The sample is small, so treat these as rough rates.

Haiku's one systematic error was in **parser false positives**. It called a reference a parser error whenever the
register still lists the cited act as in force, but those acts are time-limited and have lapsed (Riksdagen marks them
"tidsbestämd"; `data/time_limits.csv`). The reviewer went through all 20 such verdicts. 8 lapsed-act cases and 5
vattenlagen cases saved by 1998:811 16 § became legacy, one range reference became a real defect, and 6 are confirmed
parser errors:

- "(1987:667)" and "(1994:1117)" read inside the titles of other acts (2018:673 20 §, 2010:111 2 kap. 5 §)
- "den upphävda lagen (1944:133)" (2022:913), a known pattern
- "5 kap. 8 § och 17 §" (1987:672), a known pattern
- a citing paragraph that is itself repealed but spelled "Har upphävst" (1996:810 16 §)
- "narkotikastrafflagen (1968:649)" in 1990:561 1 §: the law is 1968:64, so the number in the text is wrong. This is a
  real anomaly, but a typo, not a dead reference.

The reviewer also found that `results/redirects.csv` misses the general redirect rule in utlänningslagen (2005:716),
övergångsbestämmelser punkt 2.

## Limits

- Repealed acts have no text in the source snapshot, so a redirect rule in a repealing act that has since been repealed
  could not be read. Those verdicts rest on the register alone.
- The agents read Swedish legal text well but not perfectly. Use `final_verdict` as a triage label, and read the quoted
  evidence before acting on a single fault.
